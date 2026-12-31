require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, words, expected)
      got = find_max(words)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, ["name", "of", "string"], "string")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, ["name", "enam", "game"], "enam")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, ["aaaaaaa", "bb", "cc"], "aaaaaaa")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, ["abc", "cba"], "abc")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, ["play", "this", "game", "of", "footbott"], "footbott")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, ["we", "are", "gonna", "rock"], "gonna")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, ["we", "are", "a", "mad", "nation"], "nation")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, ["this", "is", "a", "prrk"], "this")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, ["b"], "b")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, ["play", "play", "play"], "play")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, ["abcdefg", "hijklmnop", "qrstuvwxyz"], "qrstuvwxyz")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, ["abacbdce", "edcbacba", "dbcaebda"], "abacbdce")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, ["aabbcc", "dddeee", "fff"], "aabbcc")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, ["abc", "bcd", "def", "efg"], "abc")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, ["abcd", "bcde", "cdef", "defg"], "abcd")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, ["aaaa", "bbbb", "cccc"], "aaaa")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, ["hello"], "hello")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, ["xyz", "pqr"], "pqr")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, ["abc", "defg"], "defg")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, ["aaa", "bbb", "ccc", "aaa"], "aaa")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, ["hellfffo"], "hellfffo")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, ["aabbcc", "aabbdbabcdcaebdacc", "dddeee", "fff"], "aabbdbabcdcaebdacc")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, ["aabbdbabcdcaebdacc", "dddeee", "fff"], "aabbdbabcdcaebdacc")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, ["helloyxyz", "helloxyz"], "helloxyz")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, ["pqr", "pqr", "pqr"], "pqr")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, ["abcdefg", "qrstuvwxyz", "qrstuvwxyz"], "qrstuvwxyz")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, ["xyyyz", "xyyz", "pqr"], "pqr")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, ["rpqr", "xyz", "pqr"], "pqr")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, ["hello", "hello"], "hello")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, ["abc", "aabbcc", "defg"], "defg")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, ["helloxyz"], "helloxyz")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, ["helloxyz", "aaaa", "helloxyz"], "helloxyz")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, ["helloyxyz", "aaaa", "helloxyz"], "helloxyz")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ["hellfff", "hellfffo", "hellffbbbfo"], "hellffbbbfo")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, ["llo"], "llo")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, ["abc", "aaaaa", "aaaa"], "abc")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, ["helloxyabcdefgz", "helloxyz"], "helloxyabcdefgz")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, ["abc", "bcd", "def", "bbcd", "efg"], "abc")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, ["rpqr", "xyz", "pqr", "pqr"], "pqr")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, ["abc", "bcd", "bbcd", "efg"], "abc")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, ["helloyxyz", "haaaaaello", "helloxyz", "helloyxyz"], "helloxyz")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, ["abc", "aabbcc", "bcd", "def", "xyyyzbcd", "bbcd", "efg"], "xyyyzbcd")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, ["abcdefg", "qrstuvwxyz", "qrstuedcbacbavwxyz"], "qrstuedcbacbavwxyz")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, ["abc", "baabbcccd", "def", "efg"], "baabbcccd")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, ["aaa", "haaaaaello", "bbb", "ccc", "aaa"], "haaaaaello")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, ["abcdefg", "qrstuvwxbbbyz", "qrstuvwxyz"], "qrstuvwxbbbyz")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, ["xyyyz", "abcdefg", "qrstuyz", "qrstuvwxyz"], "qrstuvwxyz")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, ["xyyyzbchelloyxyzd", "abc", "aabbcc", "bcd", "def", "xyyyzbcd", "bbcd", "efqrstuvwxbbbyzg"], "efqrstuvwxbbbyzg")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, ["abacdbdce", "edcbacba", "dbcaebda"], "abacdbdce")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, ["helloxyabcdefgz", "helaabbccloxyabcdefgz", "helloxyz"], "helaabbccloxyabcdefgz")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, ["xyyyz", "xyyz", "efgxyyz", "pqr"], "efgxyyz")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, ["zxyz", "xyz", "pqr"], "pqr")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, ["aabbcc", "aabbdbabcdcaebdacc", "dddeee", "fff", "fff", "dddeee", "aabbdbabcdcaebdacc"], "aabbdbabcdcaebdacc")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, ["abcrpqrdefg", "qrstuvwxyz"], "abcrpqrdefg")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ["helloyxyz", "hellffbbbfohelloxyz", "aaaa", "helloxyz"], "hellffbbbfohelloxyz")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, ["xyz", "pqr", "pqr"], "pqr")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, ["qpqr", "pqr", "pqr", "pqr"], "pqr")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, ["abc", "bcd", "bbcd", ""], "abc")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ["aabbdbabcdcaebdacc", "abc", "fff"], "aabbdbabcdcaebdacc")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, ["pqr", "pqr", "qr", "pqr"], "pqr")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, ["helloyxyz", "haaaaaello", "helloxyz", "helloyxyz", "haaaaaello"], "helloxyz")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, ["aaaa", "bbbb", "cc"], "aaaa")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, ["aaa", "haaaaaello", "bbb", "aa", "aaa"], "haaaaaello")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, ["aabbcc", "aabbdbabcdcaebdacc", "dddeee", "fff", "fff", "dddeee", "aabbdbabcdcaebdaccabcdefg", "dddeee"], "aabbdbabcdcaebdaccabcdefg")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, ["helloxyabcdefgz", "abacdbdce", "helloxyz"], "helloxyabcdefgz")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, ["aabbdbabcdcaebdacc", "abc", "ff", "fff"], "aabbdbabcdcaebdacc")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, ["bbbb", "cc"], "bbbb")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, ["aaaa", "bbbb", "cc", "bbbb"], "aaaa")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, ["aaaa", "ccccc", "cccc"], "aaaa")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, ["abacdbdce", "edcbeacba"], "abacdbdce")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, ["aabbcc", "aabbdbabcdcaebdacc", "dddeee", "aabbdbabcdcaebdaccdabcdefg", "fff", "fff", "dddeee", "aabbdbabcdcaebdaccabcdefg", "dddeee"], "aabbdbabcdcaebdaccabcdefg")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, ["zhelloxyz", "helloxyabcdefgz", "helaabbccloxyabcdefgz", "helloxyz"], "helaabbccloxyabcdefgz")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, ["abcc", "abc", "fff"], "abc")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, ["xyxz", "pqr", "pqr"], "pqr")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, ["abcd", "bcde", "cdef", "defg", "abcd"], "abcd")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, ["abc", "bcd", "dbcaebda", "bbcd", "efg", "bbcd"], "dbcaebda")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, ["aaaa", "cccc", "cccc"], "aaaa")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, ["bcde", "cdef", "defg"], "bcde")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ["zhelloxyz", "helloxyz", "aaaa", "helloxyz"], "helloxyz")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, ["zhelloxyz", "helloxyz", "aaaa", "helloxyz", "helloxyz"], "helloxyz")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, ["helloyxyz", "haaaaaello", "aa", "helloxyz", "helloyxyz"], "helloxyz")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, ["abc", "baabbcccd", "def"], "baabbcccd")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, ["qpqr", "pqr", "pqqr", "pqr"], "pqqr")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, ["dddeee", "aacdcaebdacc", "fff"], "aacdcaebdacc")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, ["abcdefg", "qrstuvwxyz", "abcdefg"], "qrstuvwxyz")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, ["pqr", "qr", "pqr"], "pqr")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, ["defg"], "defg")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, ["zxyz", "xyz", "pqr", "pqr"], "pqr")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, ["abcc", "qrstuedcbacbavwxyz", "abc", "fff"], "qrstuedcbacbavwxyz")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, ["hijklmnop", "qrstuvwxyz", "hijklmnop"], "qrstuvwxyz")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, ["aabbdbabcdcaebdacc", "ff", "fff"], "aabbdbabcdcaebdacc")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, ["ef", "abc", "abc", "baabbcccd", "def", "efg"], "baabbcccd")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, ["aaa", "helaabbccloxyabcdefgz", "bbbb", "ccc", "aaa", "aaa"], "helaabbccloxyabcdefgz")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, ["helloyxyz", "haaaaaello", "helloxyz", "helloyxyz", "bbcd", "bbcd"], "helloxyz")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, ["abbbcdc", "aabbcbbbbc", "defdg"], "abbbcdc")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, ["abcd", "cdef"], "abcd")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, ["aabbcbbbbc", "defdg"], "defdg")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, ["aabbdbabcdcaeb", "dddeee", "fff"], "aabbdbabcdcaeb")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, ["helloxyz", "aaaa", "helloxydbcaebdaz", "helloxyz", "helloxyz"], "helloxydbcaebdaz")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, ["abc", "abbbcdc", "ff", "fff"], "abbbcdc")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, ["dddeee", "aacdcaebdac", "fff"], "aacdcaebdac")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, ["abc", "aaaaa"], "abc")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, ["zxyz", "xyz", "pqr", "pqr", "pqr"], "pqr")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ["qr", "pqr"], "pqr")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, ["ac", "abc", "bcd", "def", "efg", "abc"], "abc")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbsh"], "75XPBFq19")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ["aaddzz", "qrstuv", "ijklmn", "efghip", "cba"], "efghip")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ["xy", "yx", "wyx", "zyx"], "wyx")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "a")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ["apple", "orange", "grape", "banana", "kiwi", "pear"], "orange")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, ["cat", "tac", "act"], "act")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, ["Eagle", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ["xy", "xyx", "wyx", "zyx"], "wyx")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "date"], "elderberry")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z"], "cabcdefg")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, ["wwyx", "xy", "yx", "wyx", "zyx"], "wwyx")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, ["wwyx", "xy", "yx", "wyx", "zyx", "yx"], "wwyx")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ["o", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, ["xky", "xyx", "wyx", "xky"], "wyx")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, ["abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "wxyz"], "abckiwidefg")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ["Eagle", "iHaTethis", "eAgLe"], "iHaTethis")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, ["xy", "xyx", "zyx"], "zyx")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, ["wwyx", "m", "yx", "wyx", "zyx"], "wwyx")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, ["abcdefg", "grape", "hwmnop", "qrstuv"], "abcdefg")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, ["apple", "orange", "abanana", "grape", "ana", "banana", "kiwi", "pear"], "orange")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "ape", "xylophone"], "supersonic")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz"], "hijklmnop")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, ["r", "tac", "act"], "act")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, ["xyx", "wyx", "zyx", "zyx"], "wyx")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "j", "v"], "cabcdefg")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, ["xy", "xyx", "wyx", "zyx", "xyx"], "wyx")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, ["wwyx", "m", "wyx", "zyx"], "wwyx")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, ["xky", "xyx", "wyx", "xky", "xky"], "wyx")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, ["xy", "grape", "xyx"], "grape")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"], "cabcdefg")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, ["wwyx", "m", "wyx"], "wwyx")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, ["supersonic", "apple", "orange", "banana", "kiwi", "pear", "ape", "xylophone"], "supersonic")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, ["abcdefg", "yx", "hijklmnop", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, ["xy", "xyx", "wyx"], "wyx")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, ["r", "tac", "act", "r", "tac"], "act")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, ["hxy", "xyx", "zyx", "xyx"], "hxy")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, ["xnyx", "hxy", "xyx", "zyx", "xyx"], "hxy")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, ["abcdefg", "hijklmnop", "qrsturv", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, ["b", "cabcdefg", "d", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "lsupersonic")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, ["b", "cabcdefg", "iHaTethis", "aaappleddzz", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "mhwmnop", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "lsupersonic")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, ["b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "j", "zyxk", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"], "cabcdefg")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, ["a", "b", "c", "d", "e", "f", "g", "h", "haaappleddzz", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "u", "z"], "haaappleddzz")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, ["abcdefg", "cat", "qrstuv", "wxyz"], "abcdefg")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, ["orange", "grape", "banana", "", "pear"], "orange")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"], "cabcdefg")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, ["Eagle", "eAgLe", "tit"], "Eagle")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, ["xy", "xyx", "zyx", "xyx"], "zyx")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, ["wwyx", "yx", "wyx", "zyx", "yx"], "wwyx")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, ["Eagle", "j", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, ["abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"], "abckiwidefg")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, ["apple", "orange", "abanana", "grape", "ana", "banana", "riwi", "pear", "ana"], "orange")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, ["xnyx", "hxfigy", "xyx", "zyx"], "hxfigy")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, ["hiijklmnop", "abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz"], "hiijklmnop")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, ["hiijklmnop", "abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], "hiijklmnop")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, ["yx", "xy", "yx", "wyx", "zyx"], "wyx")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, ["Eaglce", "eAgLe", "iHaTethis", "Eagle"], "iHaTethis")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, ["b", "cabcdefg", "", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, ["xnyx", "hxfigy", "xyx", "zyx", "zyx"], "hxfigy")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, ["eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "supersonic"], "supersonic")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, ["apple", "banana", "cherry", "elderberry", "fig", "o", "date"], "elderberry")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, ["apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "riwi", "pear", "ana"], "HhRQ35")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "v", "w", "x", "y", "ana", "cabcdefg"], "cabcdefg")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, ["apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "pear", "ana"], "HhRQ35")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, ["abcdefg", "cat", "qrstuv", "wxyz", "abcdefg"], "abcdefg")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, ["xy", "yx", "actyx", "zyx"], "actyx")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, ["wxyz", "iHaTethis", "eAgLe"], "iHaTethis")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, ["xy", "yx", "zyx"], "zyx")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "v", "w", "x", "y", "ana", "cabcdeapefg"], "cabcdeapefg")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, ["b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "lsupersonic")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, ["Eagle", "j", "eAgLe", "iHaTethis", "Eagle"], "iHaTethis")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, ["xy", "xiHaTethisyx", "wyx"], "xiHaTethisyx")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, ["Eagle", "iHaTethiss", "eAgLe"], "iHaTethiss")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, ["xyx", "xy", "xyx", "wyx", "xyx"], "wyx")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, ["Eagle", "iHaTethi", "eAgLe"], "iHaTethi")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, ["wwyx", "tac", "wyx", "zyx", "yx"], "tac")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, ["wwyx", "xy", "yx", "wyx", "yx"], "wwyx")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, ["Eagle", "iHaTethis"], "iHaTethis")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, ["apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "date", "pear", "ana"], "HhRQ35")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, ["abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "abcxkydefg", "wxyz", "abcdefg", "abcdefg"], "abckiwidefg")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, ["supersonic", "apple", "orange", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone"], "supersonic")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, ["tac", "wyx", "zyx", "yx"], "tac")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, ["xyx", "wyx"], "wyx")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, ["apple", "orange", "abanabna", "grape", "ana", "banana", "kiwi", "pear"], "orange")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, ["apple", "banana", "", "cherry", "elderberry", "fig", "o", "date"], "elderberry")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, ["b", "cabcdHXs9s1Qg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg", "i"], "cabcdHXs9s1Qg")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "qcabcdHXs9s1Qg")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, ["xy", "xyx", "zyx", "xy", "xy"], "zyx")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, ["ta", "wyx", "yzyx", "yxiHaTethisyxx"], "yxiHaTethisyxx")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, ["xy", "grape", "xyxx"], "grape")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, ["apple", "banana", "cherry", "date", "datze", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, ["xy", "xyx", "wyx", "zyx", "xy"], "wyx")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, ["abcdefg", "yx", "hijklmnop", "qrstuv", "abcgdefg", "wxyz"], "hijklmnop")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, ["apple", "orange", "abanabna", "grape", "ana", "banana", "bb", "pear"], "orange")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, ["eAgLe", "iHaTethis", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, ["titd", "yx", "wyx", "zyx", "yx"], "titd")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, ["abckiwidefg", "hijklmnop", "qrstuv", "wxyz"], "abckiwidefg")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, ["Eagle", "iHaTethi", "eAgLee"], "iHaTethi")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z"], "cabcdefg")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, ["d", "wxy75XPBFq19", "iHaTethis", "eAgLe"], "wxy75XPBFq19")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, ["apple", "orange", "abanabna", "grape", "aana", "banana", "kiwi", "pear"], "orange")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, ["cat", "act"], "act")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, ["Eadategle", "iHaTethis", "iHaTethis"], "iHaTethis")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, ["abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxyz"], "hijklmnop")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, ["apple", "orange", "abanabna", "abcgdefg", "ana", "banana", "pear"], "abcgdefg")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, ["xy", "supersonic", "xyx"], "supersonic")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, ["yx", "yxhwmnop", "xy", "yx", "wyx", "yx"], "yxhwmnop")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, ["Eadategle", "xy", "supersonic", "xyx"], "supersonic")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, ["abcdefg", "hijklmnop", "qrsturv", "quv", "wxyz"], "hijklmnop")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, ["Eadategle", "iHaTethis"], "iHaTethis")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"], "supersonic")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, ["abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxxyz"], "hijklmnop")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, ["supersonic", "apple", "orange", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone", "ape"], "supersonic")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, ["ha", "b", "c", "d", "e", "f", "g", "h", "haaappleddzz", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "u", "z"], "haaappleddzz")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, ["Eadategle", "wxxyz", "iHaTethis", "iHaTethis", "iHaTethis"], "iHaTethis")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, ["mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "b"], "hijklmnop")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, ["cat"], "cat")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "ha"], "hijklmnop")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, ["wwyx", "wy75XPBFq19", "txy", "wyx", "zyx", "yx"], "wy75XPBFq19")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, ["apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "riwi", "pear", "ana", "orange"], "HhRQ35")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, ["eAgLe", "iHaTethis", "pear", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, ["b", "cabcdefg", "d", "e", "f", "gefghip", "h", "i", "j", "k", "l", "m", "n", "o", "p", "xx", "q", "r", "aaappleddzz", "s", "u", "v", "w", "x", "y", "z", "cabcdefg"], "cabcdefg")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, ["mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "b", "wxyz"], "hijklmnop")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "actyxv", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, ["Eadategle", "iHaTethiselderberry", "iHaTethis"], "iHaTethiselderberry")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, ["xnyx", "hxfigy", "zyx", "xyx", "zyx"], "hxfigy")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, ["xnyx", "hxfigy", "xyx", "zyx", "xnyx", "xnyx"], "hxfigy")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, ["o", "xyx"], "xyx")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, ["orange", "grape", "banana", "", "pear", "pear", "pear"], "orange")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, ["", "apple", "orange", "abanana", "grape", "ana", "banana", "kiwi", "pear"], "orange")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, ["hijklmnop", "qrsturv", "wxyz", "b"], "hijklmnop")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "wu", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, ["Eagle", "eAgLe", "tit", "eAgLe"], "Eagle")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, ["b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "x"], "lsupersonic")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, ["yx", "yxhwmnop", "xy", "yx", "wyx", "yx", "yx"], "yxhwmnop")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, ["wwyx", "s", "wy75XPBFq19", "txy", "wyx", "zyx", "yx"], "wy75XPBFq19")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, ["arbcdefg", "qrstuv", "wxyz", "wxyz", "arbcdefg"], "arbcdefg")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, ["cba"], "cba")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, ["kiwi", "tac", "act", "r", "tac"], "act")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "b"], "cabcdefg")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, ["xy", "wyx", "zyx", "xyx", "xyx", "zyx"], "wyx")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, ["Eadategle", "xy", "abcxkydefg", "xyx"], "abcxkydefg")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, ["a", "b", "c", "d", "e", "f", "gg", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "qcabcdHXs9s1Qg")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, ["o", "eAgLe", "iHaTethis", "o"], "iHaTethis")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, ["apple", "Eadategle", "iHaTethis", "iHaTethis"], "iHaTethis")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "z"], "a")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, ["Eagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee"], "eAgLcbadee")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, ["r", "tac", "act", "tac"], "act")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, ["eAgLe", "xy", "sutpersonic", "xyx"], "sutpersonic")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, ["b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "x", "z"], "lsupersonic")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, ["b", "cabcdefg", "d", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "wu", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, ["abcdefg", "qrstuv", "wxyz"], "abcdefg")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, ["hiijklmnop", "supersonic", "apple", "orange", "grape", "kiwi", "pear", "xylophone"], "hiijklmnop")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, ["Eagle", "Egle", "iHaTeth", "eAgLe", "eAgLe"], "iHaTeth")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, ["apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "supersonic"], "supersonic")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, ["abcdefg", "cat", "qrstuv", "abcdef", "wxyz", "abcdefg"], "abcdefg")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, ["b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "", "v", "w", "x", "y", "z", "x", "z"], "lsupersonic")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, ["xky", "xyx", "xky"], "xky")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, ["lmcnop", "abcdefg", "lmnop", "qrstuv", "wxyz"], "abcdefg")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, ["hxy", "xyx", "xyx"], "hxy")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, ["b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "zyxkz", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "k", "k"], "lsupersonic")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "ee", "v", "w", "x", "y", "ana", "cabcdeapefg"], "cabcdeapefg")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, ["a", "b", "c", "abcxkydefg", "e", "f", "g", "h", "i", "j", "k", "l", "m", "o", "p", "q", "r", "s", "t", "tit", "v", "w", "x", "z"], "abcxkydefg")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, ["Eadategle", "xy", "xy", "supersonic", "xyx"], "supersonic")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, ["apple", "orange", "grape", "bbanana", "kiwi", "pear"], "orange")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, ["supersonic", "appe", "orange", "banana", "kiwi", "pear", "ape", "xylophone", "banana"], "supersonic")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, ["eAgLe", "iHaTethis", "eAgLe", "iqHaTethis"], "iqHaTethis")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, ["Eaglexyx", "iHaTethiss", "eAgLe"], "iHaTethiss")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, ["apple", "orange", "abanana", "grape", "banana", "riwi", "pear", "ana", "riwi"], "orange")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, ["xyx", "xy", "xyx", "wyx", "xyx", "wyx"], "wyx")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, ["o", "eAgLe", "iHaTethis", "y", "o"], "iHaTethis")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, ["abcdefg", "grape", "hwmnop", "qcabcdHXs9s1Qg", "qrstuv"], "qcabcdHXs9s1Qg")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, ["osupersonic", "o", "yzyxo", "eAgLe", "iHaTethis", "y", "o"], "osupersonic")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, ["a", "b", "c", "titd", "d", "e", "f", "g", "h", "haaappleddzz", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "u", "z"], "haaappleddzz")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "ape", "xylophone", "grape"], "supersonic")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, ["xy", "xyx", "x", "wyx", "zyx", "xyx", "zyx"], "wyx")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, ["Eagle", "eAgLe", "Eagle"], "Eagle")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, ["xky", "xcbaky", "xyx", "wyx", "xky", "xky"], "xcbaky")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, ["Eadategle", "actyxv", "xy", "abcxkydefg", "xyx"], "abcxkydefg")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, ["abcdefg", "qrstuv", "wxyz", "abcdefg"], "abcdefg")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, ["supersonic", "appe", "orange", "banana", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "kiwi"], "supersonic")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, ["supersonic", "apple", "orange", "xyx", "grape", "banana", "kiwi", "rpear", "xylophone", "datze", "supersonic"], "supersonic")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, ["b", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "lsupersonic")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, ["supersonic", "appe", "orange", "banana", "xylophoneiHaTethi", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "kiwi"], "xylophoneiHaTethi")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, ["xky", "wy75XPBFq19", "xky"], "wy75XPBFq19")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, ["supersonic", "appe", "orange", "banana", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "supersoniec", "kiwi"], "supersonic")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, ["a", "b", "c", "d", "e", "actyxf", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "qcabcdHXs9s1Qg")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, ["apple", "orange", "ee", "banana", "kiwi", "pear", "xylophone", "supersonic"], "supersonic")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, ["xy", "yx", "e"], "xy")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz", "wxyz"], "hijklmnop")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, ["abcdefg", "wxyz", "abckiwidefg", "hijklmnop", "qrstuactyxfv", "wxyz", "abcdefg"], "qrstuactyxfv")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, ["apple", "orange", "abanabna", "abcgdefg", "ana", "banana", "pear", "abcgdefg"], "abcgdefg")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, ["supersonic"], "supersonic")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, ["a", "b", "c", "d", "e", "actyxf", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "w", "x", "y", "z"], "qcabcdHXs9s1Qg")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, ["xky", "xcbaky", "xyx", "xky", "xky"], "xcbaky")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, ["orange", "grape", "banana", "date", "pear"], "orange")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, ["yx", "wyx", "zyx", "yx"], "wyx")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, ["o", "iHaTaethis", "eAgLe", "o", "o"], "iHaTaethis")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, ["grape", "xyxx"], "grape")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, ["b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "j", "zyxk", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg", "w"], "cabcdefg")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, ["apple", "orange", "abanana", "grape", "banana", "it", "riwi", "pear", "ana", "riwi"], "orange")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, ["appe", "orange", "banana", "kiwi", "pear", "ape", "xylophone", "banana", "appe"], "xylophone")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, ["osupersonic", "o", "quv", "eAgLe", "iHaTethis", "y", "o"], "osupersonic")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, ["Eaglce", "eAgLe", "abanana", "Eagle", "eAgLe"], "Eaglce")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, ["abcdefg", "date", "qrstuv", "abcgdefg", "wxxyz", "date"], "abcdefg")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, ["supersonic", "appe", "orange", "banana", "xiHaTethisyx", "kiwi", "pear", "ape", "xylophone", "banana", "kiwi", "kiwi"], "xiHaTethisyx")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, ["eAgLLe", "iHaTethis", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, ["apple", "orange", "abanabna", "grape", "ana", "banana", "bb", "pear", "bb", "banana"], "orange")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, ["xnyx", "hxfigy", "zyx", "xyx", "xyx", "zyx"], "hxfigy")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, ["yx", "yxhwmnop", "xy", "yx", "wyfwyxx", "yx"], "yxhwmnop")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, ["abcdefg", "wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "qrstuactyxfv", "wxz", "abcdefg"], "qrstuactyxfv")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, ["iHaTethiss", "eAgLe"], "iHaTethiss")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, ["b", "cabcdefg", "d", "f", "g", "h", "i", "ana", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "wu", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, ["babckiwidefg", "abckiwidefg", "qrstuv", "wxyz"], "abckiwidefg")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, ["abcdefg", "grape"], "abcdefg")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, ["a", "b", "c", "d", "e", "actyxf", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z", "i"], "qcabcdHXs9s1Qg")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "rr", "k", "l", "m", "actyxv", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "v"], "cabcdefg")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, ["xky", "cbadana", "xyx", "xky", "ana", "xky"], "cbadana")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, ["apple", "orange", "abanabna", "HhRQ35", "h", "banana", "riwi", "pear", "ana"], "HhRQ35")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, ["Eaglexyx", "hwmnop", "iHaTethiss", "eAgLe"], "iHaTethiss")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, ["supersonic", "apple", "orange", "grape", "banana", "cabcdefg", "peiHaTethissar", "ape"], "peiHaTethissar")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, ["o", "eAgLe", "iHaTethis", "eAgLe"], "iHaTethis")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, ["mhwmnop", "hijklmnop", "quv", "wxyz", "b"], "hijklmnop")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, ["apple", "orange", "abanabna", "abcgdefg", "ana", "Eagle", "banana", "pear", "abcgdefg", "Eagle"], "abcgdefg")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, ["apple", "orange", "grape", "banana", "kiwi", "pear", "supersonic"], "supersonic")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, ["hxy", "xyx", "xyx", "xyx"], "hxy")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, ["Eadategle", "iHaTethis", "Eaadategle", "iHaTethis"], "iHaTethis")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, ["wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "qrstuactyxfv", "wxz", "abcdefg"], "qrstuactyxfv")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, ["eAgLe", "TiHaTethis"], "TiHaTethis")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, ["wy75XPBFq19", "abckiwidefg", "qrstuv", "abcgdefg", "qrstuuv", "wxyz"], "wy75XPBFq19")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, ["a", "b", "c", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "z", "b"], "a")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, ["abcdefg", "grape", "abcdefg", "abcdefg"], "abcdefg")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, ["Eadategle", "iHaiTethis", "iHaTethiselderberry", "iHaTethis"], "iHaTethiselderberry")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, ["abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxyz", "wxyz"], "hijklmnop")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, ["eAgLe", "xy", "sutpersonicyxgrape", "xyx", "xyx"], "sutpersonicyxgrape")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, ["supersonic", "ale", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "xylophone"], "supersonic")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, ["Eagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee"], "eAgLcbadee")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, ["yx", "wyx", "zyx", "yzyx", "yx"], "wyx")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, ["abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "abcxkydefg", "wxyz", "abcdefg", "qrstuv"], "abckiwidefg")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "o"], "cabcdefg")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, ["iHaTethiss", "eAgLe", "eAgLe"], "iHaTethiss")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, ["apple", "zyx", "z", "orange", "grape", "banana", "kiwi", "pear"], "orange")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, ["b", "cabcdHXs9s1Qg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "efghip", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg", "i"], "cabcdHXs9s1Qg")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, ["apple", "orange", "abanana", "grape", "banana", "pear", "ana", "riwi"], "orange")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, ["yx", "wyx", "zyx", "yzyx"], "wyx")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, ["dabcxkydefg", "Eadategle", "actyxv", "abcxkydefg", "xyx", "dabcxkydefg"], "abcxkydefg")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, ["Eacabcdefggle", "Eagle", "eAgLe", "tit", "eAgLe"], "Eacabcdefggle")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, ["Eagle", "grape", "banana", "", "pear", "pear", "pear"], "Eagle")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, ["supersonic", "appe", "orange", "banana", "ale", "iHaTeth", "kiwi", "pear", "apee", "xylophone", "supersoniec", "kiwi"], "supersonic")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, ["supersonic", "apple", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone", "ape"], "supersonic")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, ["xy", "xyx", "wyx", "zyx", "xyx", "xy"], "wyx")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, ["arbcdefg", "qrstuv", "iHaiTethis", "wxyz", "wyfwyxx", "arbcdefg"], "arbcdefg")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, ["datze", "xky", "xcbaky", "xyx", "xky", "xky"], "xcbaky")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, ["Eaglce", "eAgLe", "Eagle"], "Eaglce")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, ["xnyx", "hxfigy", "xyx", "zyx", "zyx", "xnyx"], "hxfigy")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, ["abcdefg", "qqrstuv", "wxyz"], "abcdefg")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, ["Eaagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee"], "eAgLcbadee")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, ["b", "yx", "cabcdefg", "d", "e", "f", "gefghip", "h", "i", "j", "k", "l", "m", "n", "o", "p", "xx", "q", "r", "aaappleddzz", "s", "u", "v", "w", "x", "y", "z", "cabcdefg"], "cabcdefg")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, ["b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "j", "zyxk", "l", "m", "n", "ziHaTethis", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"], "ziHaTethis")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, ["hijklmnactyxvp", "abcdefg", "hijklmnop", "qrstuv", "wxyz"], "hijklmnactyxvp")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, ["Eadategle", "x", "actyxv", "xy", "abcxkydefg", "xyx"], "abcxkydefg")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, ["Eaagle", "ixteAgLee", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee", "eAgLee"], "eAgLcbadee")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, ["apple", "orange", "abanabna", "HhRQ35", "ana", "peaac", "banana", "riwi", "pear", "ana", "orange"], "HhRQ35")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, ["hxEacabcdefggley", "xyx", "zyx", "xyx"], "hxEacabcdefggley")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, ["apple", "Eadategle", "iHaTethis", "iHaTethis", "apple"], "iHaTethis")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, ["supersonic", "apple", "orange", "xyx", "grape", "banana", "kiwi", "rpear", "supersconic", "xylophone", "datze", "supersonic"], "supersconic")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, ["supersonic", "apple", "orange", "banana", "pear", "ape", "xylophone"], "supersonic")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, ["abckiwidefg", "hijklmnop", "qrstuv"], "abckiwidefg")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, ["mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "bhijklmnop", "wxyz", "wxyz"], "bhijklmnop")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, ["applEaglexyxe", "banana", "cherry", "ee", "datze", "elderberry", "fig", "grape"], "applEaglexyxe")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, ["supersonic", "abanabna", "orange", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"], "supersonic")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, ["Eagle", "eAgLe"], "Eagle")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, ["wwyx", "x", "wyx", "yxwy75XPBFq19", "zyx", "yx", "x"], "yxwy75XPBFq19")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, ["abcdefg", "grape", "hwmnop", "qrstuv", "abcdefg"], "abcdefg")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, ["abcdefg", "abcdefgcba", "abckiwidefg", "hijklmnop", "qrstuv", "wxyz"], "abckiwidefg")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, ["Eagle", "peiHaTethissariHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee"], "peiHaTethissariHaTethi")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, ["e", "yx", "xy", "sutpersonic", "wyx", "zyx"], "sutpersonic")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, ["r", "tac", "act", "tac", "tac"], "act")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, ["Eaagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee", "eAgLee"], "eAgLcbadee")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, ["eAgLLe", "iHaTethis", "eAgLe"], "iHaTethis")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, ["superbanana", "ale", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "xylophone"], "superbanana")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, ["f", "xyx", "zx", "xyx"], "xyx")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, ["supersonic", "apple", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone"], "supersonic")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, ["abckiwidefg", "hijklmno", "qrstuv", "wxyz"], "abckiwidefg")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, ["wwyx", "s", "wy75XPBFq19", "txy", "yabcdef", "wyx", "zyx", "yx"], "wy75XPBFq19")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, ["wwyx", "xy", "yxx", "wyx", "yx"], "wwyx")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, ["apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "pear", "ana", "ana", "orange"], "HhRQ35")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, ["eAgLcbadee", "Eagle", "eAgLe"], "eAgLcbadee")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, ["abcdefg", "grape", "iHaTeth", "abcdefg", "abcdefg"], "abcdefg")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, ["yx", "wyx", "zyx", "yx", "wyx"], "wyx")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, ["Eagle", "peiHaTethissariHaTethi", "eAgLcbadee", "geAggrapeLee", "eAgLee", "eAgLee"], "peiHaTethissariHaTethi")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, ["wwyx", "yx", "wyx", "zyx", "yx", "yxx", "wyx", "yx"], "wwyx")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, ["b", "cabcdefg", "d", "e", "f", "g", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "b"], "cabcdefg")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, ["abcdefg", "cat", "qrstuv", "wxyz", "cat"], "abcdefg")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, ["supersonic", "ale", "orange", "h", "banana", "kiwi", "pear", "xylophone", "xylophone"], "supersonic")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, ["b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "zyxk", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"], "cabcdefg")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, ["yx", "wyx", "zyx", "yx", "wyx", "yx"], "wyx")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, ["Eagle", "Eagl", "eAgLe"], "Eagle")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, ["abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxyz", "wxyz", "abcgdefg"], "hijklmnop")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, ["q", "iHaTethiselderberry", "iHaTethis"], "iHaTethiselderberry")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, ["dabcxkydefg", "Eadagle", "actyxv", "xyx", "dabcxkydefg"], "dabcxkydefg")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, ["cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "cabcdefg")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, ["hxEacabcdefggleyzx", "f", "zx", "xyx"], "hxEacabcdefggleyzx")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, ["ixteAgLee", "fig", "hxfigy", "xyx", "zyx", "zyx"], "ixteAgLee")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, ["iHasTethiss", "eAgLeqrstuuv", "eAgLe"], "eAgLeqrstuuv")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, ["apple", "orange", "grape", "a", "ana", "banana", "kiwi", "pear", "ana"], "orange")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, ["yx", "yxhwmnop", "xy", "yx", "wyx"], "yxhwmnop")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, ["rr", "tac", "act", "r", "iHaiTethis"], "iHaiTethis")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, ["apple", "grape", "bbanana", "kiwi", "pear", "bbanana"], "grape")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, ["d", "wxy75XPBFq19", "iHaTethis", "iHaTethiis", "eAgLe"], "wxy75XPBFq19")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, ["xky", "wy75XPBFq19", "xEaglexyx", "wy75XPBFq19"], "wy75XPBFq19")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, ["wyx", "zyx", "zyx"], "wyx")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, ["supersonic", "appe", "orange", "banana", "xylophoneiHaTethi", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "p", "kiwi"], "xylophoneiHaTethi")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, ["Eeagle", "Eagle", "Eagl", "eAgLe"], "Eagle")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, ["Eagle", "eAgLe", "titv", "eAgLe"], "Eagle")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, ["wwyx", "hxy", "wyx", "yxwy75XPBFq19", "zyx", "yx", "x", "x"], "yxwy75XPBFq19")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, ["eAgLLe", "eAgLe"], "eAgLLe")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, ["tac", "act"], "act")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, ["xy", "cabcdefg", "zyx"], "cabcdefg")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, ["d", "wxy75XPBFq19", "iHaTethis", "iHaTethiis", "eAgLe", "iHaTethis"], "wxy75XPBFq19")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, ["xnyx", "hxfigy", "xyx", "xyx", "zyx"], "hxfigy")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, ["titv", "actyxv", "xy", "abcxkydefg", "xyx", "titv"], "abcxkydefg")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, ["eAgLe", "iHaTethis", "eAgLe", "iqHaTethis", "eAgLe"], "iqHaTethis")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, ["apple", "orange", "abanana", "grape", "ana", "banana", "riwi", "pear", "ana", "pear"], "orange")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, ["Eagle", "iHaTethi", "eAgLee", "iHaTethi"], "iHaTethi")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, ["xyx", "xy", "xyx", "wyx", "xyx", "wyx", "xyx"], "wyx")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, ["oarbcdefg", "o", "eAgLe", "iHaTethis", "o", "eAgLe", "o"], "oarbcdefg")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, ["abckiwidefg", "hijklmnop", "qrstuv", "hijklmnop"], "abckiwidefg")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, ["hijklmnactyxvp", "abcdefg", "hijklEaaglemnop", "qrstuv", "wxyz"], "hijklmnactyxvp")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, ["appe", "orange", "nana", "kiwi", "pear", "ape", "xylophone", "banana", "appe"], "xylophone")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, ["aana", "cat"], "cat")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, ["yx", "xy", "ywyx", "wyx", "zyx"], "wyx")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, ["applEaglexyxe", "banana", "fig", "cherry", "ee", "datze", "elderberry", "t", "grape"], "applEaglexyxe")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, ["yx", "wyx", "xzyx", "yzyx", "yzyx"], "wyx")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, ["wwyx", "xy", "yxx", "wyx", "yx", "wyx"], "wwyx")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, ["supersonic", "appe", "orange", "banana", "iHaTeth", "kiwi", "pear", "appe", "xylophone", "kiwi"], "supersonic")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, ["apple", "orange", "abanabna", "abcgdefg", "ana", "wxy75XPBFq19", "banana", "pear"], "wxy75XPBFq19")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, ["applEaglexyxe", "ac", "banana", "fig", "a", "cherry", "ee", "datze", "elderberry", "t", "grape"], "applEaglexyxe")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, ["hxy", "xyx", "xyx", "abcgdefg", "xyx"], "abcgdefg")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, ["", "mEagle", "apple", "orange", "abanana", "grape", "ana", "banana", "kiwi", "pear"], "mEagle")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, ["abcdefg", "cat", "qrstuv", "abcdef", "wxyz"], "abcdefg")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, ["apple", "orange", "abanabna", "grape", "ana", "banana", "bb", "iHaTethis"], "iHaTethis")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, ["xy", "xyx", "x", "Eeagle", "wyx", "zyx", "xyx", "zyx"], "Eeagle")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, ["eLAgLe", "TiHaTethis"], "TiHaTethis")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, ["r", "tac", "acefghipt", "tac", "tac"], "acefghipt")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, ["rsonic", "abanabna", "orange", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"], "xylophone")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, ["apple", "cherry", "elderberry", "fig", "o", "date"], "elderberry")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, ["b", "cabcdefg", "d", "e", "f", "g", "i", "j", "k", "l", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "b"], "cabcdefg")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, ["apple", "gdrape", "bbanana", "kiwi", "pear", "hxfigytt", "bbanana"], "hxfigytt")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, ["hxfigy", "zyx", "xyx", "xyx", "zyx"], "hxfigy")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, ["abcdefg", "wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "qrstuactyxfv", "wxz", "abcdefg", "abcdefg"], "qrstuactyxfv")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, ["abcdefg", "qrstuv", "abcgdefg", "wxyz"], "abcdefg")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, ["Eadategle", "ta", "supersonic", "xyx"], "supersonic")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, ["mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "qrsturv"], "hijklmnop")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, ["titd", "yx", "wyx", "zyx", "yx", "yx"], "titd")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, ["abcdefg", "cat", "qrstuv", "wxyz", "abcdefg", "cat"], "abcdefg")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, ["abcdefg", "hxy", "xyx", "xyx", "abcgdefg", "xyx", "abcdefg"], "abcdefg")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, ["supersonic", "apple", "grapeapplEaglexyxe", "apear", "banana", "cabcdefg", "pear", "ape", "xylophone"], "grapeapplEaglexyxe")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, ["supersonic", "apple", "grapeapplEaglexyxe", "apear", "banana", "cabcdefg", "per", "ape", "xylophone", "supersonic"], "grapeapplEaglexyxe")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, ["yx", "wyx", "yzyx"], "wyx")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, ["b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "l", "m", "n", "e", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "o"], "cabcdefg")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, ["abmEaecdefg", "hijklmnop", "abcgdefg", "wxxyz"], "abmEaecdefg")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, ["wy75XPBFq19", "xEaglexyx", "wy75XPBFq19"], "wy75XPBFq19")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, ["osupersonic", "o", "yzyxo", "eAgLe", "iHaTethis", "y", "o", "o"], "osupersonic")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, ["bqrstuvb", "xyx", "wyx", "zyx", "xyx"], "bqrstuvb")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, ["apple", "orange", "ee", "banana", "kiwi", "pear", "xylophone", "supersonic", "ear"], "supersonic")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, ["titd", "yx", "wyx", "zyx", "yx", "ititd", "wyefghipx", "zyx"], "wyefghipx")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, ["xy", "yx", "hxyyxhwmnop", "actyx", "zyx"], "hxyyxhwmnop")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, ["Eagle", "epeiHaTethissariHaTethi", "eAgLcbadee", "geAggrapeLee", "eAgLee", "eAgLee", "eAgLee"], "epeiHaTethissariHaTethi")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, ["supersonic", "appe", "orange", "banana", "xiHaTethisyx", "kiwi", "pear", "ape", "xylophone", "haaaappleddzzeaappleddezz", "banana", "kiwi", "kiwi"], "xiHaTethisyx")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, ["abcdefg", "abEadaglecdefg", "grape"], "abEadaglecdefg")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, ["apple", "orange", "abanabna", "abcgdefg", "ana", "banana", "pear", "abanabna"], "abcgdefg")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, ["yxiHaTethisyx", "wyx", "zyx", "yx", "wyx"], "yxiHaTethisyx")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, ["xnyx", "hxy", "xyx", "zyx", "xpxyx", "xpyx"], "hxy")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, ["xnyx", "zyxx", "hxy", "xyx", "zyx", "xyx", "xeefghiitnyx", "xyx"], "xeefghiitnyx")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, ["apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "supersonic", "grape"], "supersonic")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, ["apple", "orange", "abanana", "grape", "it", "riwi", "pear", "ana", "riwi"], "orange")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, ["xy", "xcbakyxyx", "xyx", "zyx", "xyx"], "xcbakyxyx")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, ["Eagle", "eAgLe", "iHaTethis", "iHaTethis"], "iHaTethis")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, ["abcdefg", "wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "wxz", "abcdefg", "abcdefg", "abcdefg"], "abckiwigdefg")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, ["apple", "banana", "", "cherry", "elderberry", "fig", "wxxyz", "date"], "elderberry")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, ["abcdefg", "cat", "qrstuv", "wxyz", "gdrape", "cat"], "abcdefg")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, ["apple", "orange", "grawxyzpe", "bbanana", "kiwi", "pear"], "grawxyzpe")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, ["eAgLe", "xy", "sutpersonicyxgrape", "xyx", "xyx", "eAgLe"], "sutpersonicyxgrape")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, ["bbanaa", "apple", "orange", "grpape", "bbanana", "kiwi", "pear"], "orange")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, ["abcdefg", "qrstuv", "wxyz", "abcdefg", "qrstuv"], "abcdefg")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, ["yEaaglex", "wwyx", "xy", "yxx", "wyx", "yx"], "yEaaglex")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, ["Eadategle", "xy", "supersonic", "xyx", "xyx"], "supersonic")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, ["Eaglexyx", "iHaTethiss", "eAgLe", "eAgLe"], "iHaTethiss")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, ["yx", "wyx", "zyx", "yzyx", "yx", "zyx"], "wyx")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, ["wwyx", "tac", "aana", "zyx", "yx"], "tac")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, ["xnyx", "hxfigy", "zyx", "xyx", "xyx", "yxyx", "zyx"], "hxfigy")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, ["tacc", "r", "o", "act", "tac", "tac", "tac"], "act")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, ["xy", "xyx", "appe", "zyx", "xyx"], "appe")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, ["yxyzyx", "tialetd", "yx", "wyx", "zyx", "yx", "hxyyxhwmnop", "ititd", "wyefghipx", "zyx"], "wyefghipx")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "ha", "abcdefg"], "hijklmnop")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, ["Eagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "Eagle"], "eAgLcbadee")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "xylophone", "wxyz", "wxyz"], "hijklmnop")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, ["abmEaecdefg", "abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz"], "abmEaecdefg")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, ["lmcnop", "abcdefg", "bbanaa", "wxyz"], "abcdefg")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, ["cat", "acat"], "acat")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, ["qvuv", "mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "qrsturv"], "hijklmnop")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, ["yx", "wxz", "wyx", "zyx", "yzyx", "yx"], "wxz")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, ["aana", "ccat", "aana", "aana"], "ccat")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, ["b", "cabcdefg", "d", "cacdefg", "e", "f", "g", "h", "i", "j", "l", "m", "n", "e", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "o"], "cabcdefg")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, ["eAgLe", "iqHaititTethis", "iHaTethis", "eAgLe", "iqHaTethis"], "iqHaTethis")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, ["ppear", "wwyx", "xy", "yx", "wyx", "zyx"], "ppear")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, ["xy", "xyx", "x", "Eeagle", "wyx", "zyx", "zyx"], "Eeagle")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, ["xy", "xxxyxiHaTethisyx", "wyx"], "xxxyxiHaTethisyx")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, ["titv", "actyxv", "xy", "abcxkydefg", "xyx", "titv", "titv"], "abcxkydefg")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, ["supersonic", "abanabna", "orange", "kiqHaititTethisiwi", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"], "kiqHaititTethisiwi")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, ["xky", "cbabana", "xyx", "xky", "ana", "xky"], "cbabana")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, ["yxiHaTethisyx", "wyx", "yx", "wyx"], "yxiHaTethisyx")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, ["apple", "orange", "abanabna", "abcgdefg", "ana", "wxy75XPBFq19", "baxyxnana", "pear"], "wxy75XPBFq19")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, ["wwyx", "xwyx", "wyx"], "wwyx")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, ["xy", "cabcdefg", "zyx", "zyx"], "cabcdefg")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, ["apple", "oarange", "abanabna", "ana", "banana", "bb", "pear"], "oarange")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, ["xyx", "xy", "xyx", "wyx", "xyx", "wyx", "wyx"], "wyx")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, ["a", "b", "c", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "abcdef", "s", "t", "u", "v", "w", "x", "y", "z", "z", "b"], "abcdef")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, ["yx", "zyx", "yzyx", "yx"], "yzyx")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, ["xnyx", "xyx", "xyx", "zyx"], "xnyx")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, ["xy", "xyx", "wyx", "xyx"], "wyx")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, ["supersonic", "appe", "orange", "banana", "xiHaTethisyx", "kiwi", "pear", "rr", "ape", "xylophone", "haaaappleddzzeaappleddezz", "banana", "kiwi", "kiwi"], "xiHaTethisyx")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, ["ppear", "wwyx", "xy", "yx", "eAgLee", "wjyx", "zyx"], "eAgLee")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, ["hiijklm", "apee", "apple", "orange", "grape", "kiwi", "pear", "xylophone"], "xylophone")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, ["lmcnpop", "abcdefg", "qrmeAgLLeuv", "lmnop", "qrstuv"], "qrmeAgLLeuv")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, ["abcdef", "ghijkl", "mnopqr", "stuvwx"], "abcdef")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, ["aaa", "bbb", "ccc", "ddd"], "aaa")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, ["a", "b", "c", "d"], "a")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, ["aaaa", "aaaaaa", "aaaaaaaa", "aaaaaaaaaa"], "aaaa")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, ["apple", "banana", "cherry", "dates"], "cherry")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, ["abcdefghijklmnopqrstuvwxyz", "a"], "abcdefghijklmnopqrstuvwxyz")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, ["word", "word", "word"], "word")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, ["cat", "dog", "pig"], "cat")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, ["a", "b", "c"], "a")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, ["supersonic", "apple", "orange", "grape", "kiwi", "pear", "xylophone", "grape"], "supersonic")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, ["aaddzz", "f", "ijklmn", "efghip", "cba"], "efghip")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, ["f", "ijklmn"], "ijklmn")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, ["apple", "banana", "cherry", "l", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [""], "")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, ["saaddzzupersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone"], "saaddzzupersonic")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, ["aaddzz", "f", "d", "efghip", "cba"], "efghip")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, ["ijklmn", "efghwxyzip", "cbca"], "efghwxyzip")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone"], "supersonic")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, ["iHaTethis", "apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "dwate", "iHaTethis"], "iHaTethis")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, ["HhRQ35", "gBFWztts67", "75X1PBFq19", "75XPBFq19", "HXs9s1Q", "HSSbsh", "HSSbsh"], "75X1PBFq19")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, ["applle", "banana", "cherry", "l", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear"], "supersonic")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, ["dwate", "saaddzzupersonic", "xylopthone", "m", "kiwi", "pear", "xylophone"], "saaddzzupersonic")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, ["f", "ff", ""], "f")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, ["aaddzz", "qrstuv", "ijklmn", "cb", "efghip", "cba"], "efghip")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, ["saaaddzzupersonic", "xylophonee", "apple", "xylopthone", "m", "pear", "xylophone", "saaaddzzupersonic"], "saaaddzzupersonic")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi"], "supersonic")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, ["abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg"], "qrstuvwxyz")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, ["applle", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"], "banaapplena")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, ["aaddzz", "qrstuv", "ijklmn", "efghip", "cba", "qrstuv"], "efghip")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "a")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, ["supersonic", "kiw", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q"], "75XPBFq19")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, ["abcdefg", "hijklmnop", "qrstuv", "wcbcaxyz"], "hijklmnop")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, ["applle", "banana", "cherry", "l", "banaapplena", "yelderberry", "fig", "grape"], "banaapplena")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67", "HXs9s1Q"], "75XPBFq19")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, ["applle", "banana", "cherry", "l", "elderberry", "fig", "grape", "cherry"], "elderberry")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, ["ijklmn"], "ijklmn")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, ["EEaglcbe", "EE", "EEagle", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, ["applle", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"], "banaapplena")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, ["Eagle", "eAgLe", "iHaTethis", "Eagle"], "iHaTethis")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, ["ff", ""], "ff")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, ["supersonic", "ae", "orange", "grape", "banana", "kiwi", "pear"], "supersonic")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, ["Eagle", "eAgLe", "u", "iHaTethis", "Eagle"], "iHaTethis")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, ["appHSSbzyxshle", "banana", "cherry", "l", "elderberry", "fig", "grape"], "appHSSbzyxshle")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, ["apple", "xylopthone", "m", "kiwi", "pear", "xylophone"], "xylopthone")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, ["supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "pear", "grape"], "supersonic")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, ["aaddzz", "", "HXs9s1Q", "efghip", "cba", "aaddzz"], "HXs9s1Q")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, ["cat", "act", "tac", "cat"], "act")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, ["ijklmn", "efghwxyzip"], "efghwxyzip")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, ["ijklmn", "efghwxyezip", "efghwxyzip"], "efghwxyezip")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, ["hijklmnop", "wcbcaxyz", "wcbcaxyz"], "hijklmnop")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, ["cat", "act", "tac", "cat", "cat"], "act")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, ["f"], "f")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, ["v", "hijklmnop", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, ["apple", "orange", "grape", "banana", "kiwi", "pear", "banana"], "orange")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, ["banana", "l", "elderberry", "fig", "grape", "cherry"], "elderberry")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, ["ijklnmn", "efghwxyzip", "cbca"], "efghwxyzip")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, ["kiw", "abcdefg", "wcbcawxyz", "hijklmnop", "qrstuv", "wcbcaxyz"], "hijklmnop")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, ["kiw"], "kiw")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, ["HXs9s1", "HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbsh"], "75XPBFq19")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, ["dwate", "saaddzzupersonic", "xylopthone", "m", "kiwi", "perar", "ae"], "saaddzzupersonic")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, ["applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, ["supersonic", "apple", "orange", "grape", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, ["aaddzz", "qrstuv", "ijklmn", "efghip", "qrstuv"], "efghip")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, ["icbajklmn", "efghwzip"], "icbajklmn")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, ["b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"], "b")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, ["EwEaglcbe", "EE", "EEagle", "eAgLe", "iHaTethis"], "EwEaglcbe")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, ["", "ijklmn", "ikjklmn", "efghwxyzip"], "efghwxyzip")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, ["EEaglcbe", "EE", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, ["wcbcaxyz", "banana", "cherry", "l", "elderberry", "fig", "fg", "grape"], "wcbcaxyz")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, ["abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg", "hijklmnop"], "qrstuvwxyz")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, ["apple", "banana", "cherry", "date", "elderberry", "fig"], "elderberry")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "z", "xylophone", "supersonic"], "supersonic")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, ["Eagle", "eAgLe", "iHaTethis", "Eagle", "Eagle"], "iHaTethis")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, ["apple", "banana", "cherry", "date", "elderberry", "chery", "efghwxyezip", "grape", "apple"], "efghwxyezip")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, ["applle", "y", "banana", "cherry", "l", "banaapplena", "fig", "grape"], "banaapplena")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, ["xy", "ijklmn", "ikjklmn", "efghwxyzip", "ijklmn"], "efghwxyzip")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, ["abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg", "abcdefg"], "qrstuvwxyz")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, ["supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, ["supersonic", "kiw", "apple", "orange", "grape", "banana", "pear", "xylophone"], "supersonic")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, ["supersonic", "apple", "grape", "banana", "kiwi", "pear"], "supersonic")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, ["HhRQ35", "gBFWztts67", "75XPBFq19", "tac", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9s1Q"], "75XPBFq19")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, ["c", ""], "c")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "z", "xylophone", "supersonic"], "supersonic")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, ["abcdgefg", "x", "hijklmnop", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, ["apple", "banana", "cherry", "l", "elderberry", "fig", "grape", "cherry"], "elderberry")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, ["xy", "yx", "wyx", "zyx", "yx"], "wyx")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, ["dwate", "saaddzzupersonic", "m", "kiwi", "t", "xylophone"], "saaddzzupersonic")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, ["aaddzz", "qrstuv", "ijklmn", "cb", "efgphip", "cba"], "efgphip")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, ["banana", "elderberry", "fig", "grape", "chehrry"], "elderberry")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "dwate", "pear", "xylophone", "kiwi"], "supersonic")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, ["saaddzzupersonic", "apple", "xylopthone", "m", "kiwi", "pear"], "saaddzzupersonic")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, ["ijklmn", "ijklmn"], "ijklmn")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, ["qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn"], "efghip")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, ["qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn", "ijklmn"], "efghip")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, ["applle", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape", "cherry", "banana"], "banaapplena")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, ["hijklmnop", "qrstuv", "wxyzs", "wxyz"], "hijklmnop")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, ["banana", "l", "elderberry", "fig", "grape", "cherry", "cherry", "banana"], "elderberry")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, ["abcdefg", "hijklmnop", "abcdefg", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, ["EEaglcbe", "EE", "eAgLe", "EEaglcbe"], "EEaglcbe")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, ["aaddzz", "ijklmn", "qrstuv"], "ijklmn")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi", "supersonic"], "supersonic")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, ["datev", "v", "hijklmnop", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, ["apple", "orange", "grape", "banana", "kiwi", "pear", "banana", "banana"], "orange")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, ["jijklmn", "ijklmn"], "ijklmn")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, ["ijklnmn", "efghwxyzip", "cbbcca", "cbcca"], "efghwxyzip")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, ["EEaglcbe", "EE", "EEagle", "eAgLe"], "EEaglcbe")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, ["Eagle", "eAgL", "iHaaTethis"], "iHaaTethis")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, ["cc", "c", ""], "c")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, ["qrsutuv", "aaddzz", "qrstuv", "ijklmn", "efghip", "cba", "qrstuv"], "efghip")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, ["applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grape", "elderberry"], "elderberry")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, ["HhRQ35", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67", "HhRQ35"], "75XPBFq19")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, ["supersonic", "apple", "gerape", "xylopthone", "epear", "grape", "m", "kiwi", "pear", "grape"], "supersonic")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "pear"], "supersonic")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, ["HhRQ35", "gBFWztts67", "75X1PBFq19", "75XPBFq19", "HXs9s1Q", "gBFWzFtts67", "HSSbsh", "HSSbsh"], "75X1PBFq19")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, ["xy", "yx", "zyx", "xy"], "zyx")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, ["abcdefg", "hijklmnop", "qrtuv"], "hijklmnop")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, ["aaddzz", "", "HXs9s1Q", "efghip", "f", "cba", "aaddzz"], "HXs9s1Q")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, ["jijlklmn"], "jijlklmn")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, ["abcdefg", "hijklmnop", "wcbz", "qrstuv", "wcbcaxyz"], "hijklmnop")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, ["hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "wcbcaxyz", "hijklmnop"], "hijklmnop")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, ["supersonic", "orange", "grape", "banana", "kiwi", "apear"], "supersonic")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, ["supersonic", "apple", "gerape", "xylopthone", "epear", "grape", "dwate", "m", "kiwi", "pear", "grape"], "supersonic")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, ["abcdefg", "hijklmnop", "hijklkmnop", "wxyzz", "qrstuvwxyz", "wxyz", "abcdefg"], "qrstuvwxyz")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, ["applle", "y", "banana", "cherry", "l", "banaapplena", "fig", "rgrape"], "banaapplena")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, ["supersonic", "kiw", "apple", "orange", "grape", "banana", "peqrstuvar", "xylophone"], "peqrstuvar")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, ["ijklmmn", "efghwxyezip", "efghwxyzip"], "efghwxyezip")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, ["supersonic", "kiw", "apple", "orange", "banana", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, ["supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "Eagle", "xylophone"], "supersonic")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, ["efghwezip"], "efghwezip")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, ["applle"], "applle")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, ["HXs9s1", "HhRQ35", "HhRQ35h", "gcbbccaBFWztts67", "75XPBFq19", "HSSbsh"], "gcbbccaBFWztts67")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, ["supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "pear", "gxylophoneerape"], "gxylophoneerape")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, ["cat", "act", "tac", "catcb", "cat"], "catcb")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, ["chery", "efghwxyzip", "cbca"], "efghwxyzip")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, ["ijklnmn", "efghwxyzip", "cbca", "efghwxyzip"], "efghwxyzip")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, ["l", "elderberry", "fig", "grape", "cherry", "cherry", "banana"], "elderberry")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, ["xy", "ikjklmn", "efghwxyzip", "ijklmn"], "efghwxyzip")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, ["jimjlk", "jimjlklmn"], "jimjlklmn")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, ["fg", "ikjklmn", "efghwxyzip", "ijklmn"], "efghwxyzip")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, ["banana", "l", "elderberry", "fig", "grape", "cherry", "elderberry"], "elderberry")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, ["HXs9s1", "HhRQ35", "gcbbccaBFWztts67", "75XPBFq19", "HSSbsh"], "gcbbccaBFWztts67")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, ["applle", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "pgrape"], "banaapplena")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, ["supefgphipersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi"], "supefgphipersonic")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, ["elderberryEEaglcbe", "Echehrry", "EEagle", "eAgLe", "elderberryEEaglcbe"], "elderberryEEaglcbe")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "z", "xylophone", "ccff"], "supersonic")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, ["supersonic", "apple", "xylopthone", "grape", "peear", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "grape"], "supersonic")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, ["supersonic", "ae", "orange", "grape", "kiwi", "orangchehrrye", "pear"], "orangchehrrye")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, ["apple", "banana", "cherry", "l", "fig", "grape", "cherry"], "cherry")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, ["hijklmnop", "wcbca", "wcbcaxyz", "wcbcaxyz", "wcbca"], "hijklmnop")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, ["apple", "banana", "cherry", "l", "elderberry", "fifg", "grape", "l"], "elderberry")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, ["ff", "", ""], "ff")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, ["dwate", "saaddzzupersonic", "mm", "kiwi", "t", "xylophone"], "saaddzzupersonic")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, ["supersonic", "apple", "xylopthone", "grape", "peHXs9s1ear", "kiwi", "pear", "xylophone", "grape", "xylopthone", "xylophone", "qrsutuv"], "peHXs9s1ear")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, ["applle", "banana", "cherry", "l", "elderberry", "l", "grape", "cherry"], "elderberry")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "apple", "xylophone"], "supersonic")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, ["supersonic", "apple", "orange", "qrsutuv", "ap", "banana", "kiwi", "pear", "orange"], "supersonic")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, ["supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "wyx", "pear", "grape"], "supersonic")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, ["appllle", "y", "banana", "cherry", "l", "elderberry", "fig", "elderberry"], "elderberry")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, ["iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "dwate", "iHaTethis"], "iHaTethis")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, ["datev", "v", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], "hijklmnop")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi", "supersonic", "kiwi"], "supersonic")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, ["abcdgefg", "x", "", "hijklmnop", "qrstuv", "wxyz"], "hijklmnop")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, ["l", "elderberry", "fig", "grape", "nbanana", "cherry", "cherry", "banana"], "elderberry")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, ["abcdefg", "banaapplena", "qrstuv", "wcbcaxyz"], "abcdefg")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, ["elderberryfigEEaglcbe", "Echehrry", "EEagle", "eAgLe", "elderberryEEaglcbe"], "elderberryfigEEaglcbe")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, ["EEaglcbe", "ueAgL", "EE", "EEagle", "eAgLe"], "EEaglcbe")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, ["hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "hijklmjnop", "wcbcaxyz", "hijklmnop"], "hijklmjnop")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, ["appllle", "y", "banana", "cherry", "l", "elderberry", "fig", "elderberry", "banana"], "elderberry")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, ["EEaglcbe", "EE", "eAgLe"], "EEaglcbe")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, ["appll", "banana", "cherry", "l", "banaapplena", "yelderberry", "fig", "grape"], "banaapplena")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, ["supersonic", "apple", "gerape", "xylopthone", "grape", "rgrape", "kiwi", "grape"], "supersonic")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, ["EEaglcbe", "EE", "eAgLe", "iHaTethis", "EEaglcbe"], "iHaTethis")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, ["HhRQ35", "gBFWztts67", "75XPBFq19", "cherry", "HSSbsh", "cherry"], "75XPBFq19")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, ["applle", "banana", "cherry", "l", "elderberry", "fig", "grrape", "cherry", "b"], "elderberry")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, ["qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn", "HXs9s1", "ijklmn"], "efghip")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, ["datev", "v", "hijklmnop", "qrstuv", "gBFWztts67wxyz"], "gBFWztts67wxyz")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, ["dwate", "saaddzzupersonic", "mm", "kiwi", "t", "h"], "saaddzzupersonic")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, ["Eagle", "eAgLe", "Eagele", "iHaTethis"], "iHaTethis")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, ["v", "hijklmnop", "qrstuv", "hijklmnnop", "wxyz"], "hijklmnnop")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, ["dwate", "saaddzzupersonic", "xylopthone", "m", "pear", "xylophone"], "saaddzzupersonic")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, ["EEaglcbe", "EE", "grape", "iHaTethis", "EEaglcbe"], "iHaTethis")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, ["f", "ff"], "f")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, ["abcdefg", "wcbcaxyz", "qrtuv"], "abcdefg")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, ["chehrry"], "chehrry")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, ["qrstuv", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, ["q"], "q")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, ["aaddzz", "injklmn", "qrstuv"], "injklmn")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, ["cc", "c", "", "", ""], "c")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, ["iHaTethis", "apple", "banana", "cherry", "date", "ae", "fig", "grape", "dwate", "iHaTethis", "grape"], "iHaTethis")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, ["applle", "y", "banana", "chey", "l", "elderberry", "fig", "grape", "elderberry"], "elderberry")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, ["abcdefg", "hijklmnop", "ijklmn", "wcbcaxyz"], "hijklmnop")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, ["l", "grape", "cherry", "cherry", "banana"], "cherry")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, ["elderberryEEaglcbe", "Echehrry", "EEagle", "eAgLe"], "elderberryEEaglcbe")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, ["EE", "eAgLee", "EEaglcbe"], "EEaglcbe")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, ["applle", "", "banana", "cherry", "l", "banaapplena", "fig", "grape", "banaapplena", "grape"], "banaapplena")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, ["qrstuvwxyz", ""], "qrstuvwxyz")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, ["dwate", "cc", "c", ""], "dwate")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, ["supersonic", "apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi", "supersonic", "kiwi", "pear"], "supersonic")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, ["supersonic", "apple", "orange", "grape", "a", "banana", "kiwi", "dwate", "ange", "pear", "xylophone", "kiwi"], "supersonic")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, ["ijklmn", "ijklmn", "ijklmn"], "ijklmn")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, ["dwate", "saaddzzupersonic", "xylopthone", "m", "pear"], "saaddzzupersonic")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, ["hijklmnop", "wcbca", "i", "wcbcaxyz"], "hijklmnop")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, ["supersonic", "apple", "orange", "grape", "banana", "kiwi", "r", "xylophone", "kiwi", "supersonic", "supersonic"], "supersonic")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, ["gcbbccaBFWztts67", "act", "tac", "catcb", "cat", "act", "tac"], "gcbbccaBFWztts67")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, ["q", "q"], "q")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, ["apple", "xylopthone", "m", "gBFWztts67", "xylophone"], "gBFWztts67")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, ["gBFWztts67wxyz", "saaddzzupersonic", "xylopthone", "m", "pear"], "gBFWztts67wxyz")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, ["abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg", "jimjllklmn"], "qrstuvwxyz")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "zz", "xylophone", "supersonic"], "supersonic")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, ["y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"], "banaapplena")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, ["supersonic", "ae", "orange", "grape", "kiwi", "pear"], "supersonic")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, ["hijklmnop", "wcbcaxyz", "hijklmjnop", "wcbcaxyz", "hijklmnop"], "hijklmjnop")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9s1Q", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, ["appllle", "banana", "cherry", "l", "elderberry", "elderberry", "banana"], "elderberry")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, ["qrstuv", "ijkl", "efghip", "ijklmn"], "efghip")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, ["hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "hijklmjnop", "wcbcaxyz", "hijklmnop", "hijklmjnop"], "hijklmjnop")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, ["dwate", "saaddzzupersonic", "mmjijlklmn", "kiwi", "t", "h"], "saaddzzupersonic")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, ["jijlklmln", "jijlklmn"], "jijlklmln")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, ["cat", "act", "tac", "catcb", "cat", "cat"], "catcb")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, ["HhRQ35", "gBFWztts67", "75XPBFq19", "tac", "HXs9s1Q", "qrtuv", "HXs9s1Q", "gBFWztts67", "HXs9s1Q"], "75XPBFq19")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "grape"], "supersonic")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, ["supersonic", "EEaglcbee", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "z", "xylophone", "supersonic"], "supersonic")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, ["EEaglcbe", "hijklkmnop", "grape", "iHaTethis", "EEaglcherrycbe"], "EEaglcherrycbe")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, ["wcbcaxyz", "banana", "HhRQ35fg", "cherry", "l", "elderberry", "kiwefghipifig", "fg", "grape"], "HhRQ35fg")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, ["dasaaddzzupersonictev", "v", "hijklmnop", "qrstuv", "HSSbzyxsh", "wxyz"], "dasaaddzzupersonictev")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, ["jimjlk", "elderberryEEaglcbe"], "elderberryEEaglcbe")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, ["appllle", "y", "banana", "rry", "l", "elderberry", "fig", "elderberry", "banana"], "elderberry")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, ["ff", "y", "", "", ""], "ff")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, ["ijklmmn", "efghwxyezip", "immn", "efghwxyzip"], "efghwxyezip")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, ["applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grape", "elderberry", "elderberry"], "elderberry")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, ["EEaglcbe", "EE", "EEagl", "eAgLe", "iHaTethis"], "iHaTethis")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, ["xy", "icbajklmn", "yx", "zyx", "xy"], "icbajklmn")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, ["applle", "y", "qrstuvl", "banana", "cherry", "l", "banaapplena", "fig", "rgrape"], "qrstuvl")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, ["supersonic", "apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "pear", "kiwi", "supersonic", "kiwi", "pear"], "supersonic")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, ["chery", "efghwxyzip", "cherhy", "cbca"], "efghwxyzip")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, ["HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "elderberry"], "elderberry")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, ["grrape", "xylopthone", "m", "pear", "xylophone", "m"], "xylopthone")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, ["supersonic", "apple", "grhijklmjnope", "orange", "grape", "kiwi", "pear", "xylophone", "grape"], "grhijklmjnope")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, ["ijklnmn", "cbca"], "ijklnmn")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, ["hchehr"], "hchehr")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, ["EEaglcbe", "EErgrape", "EE", "eAgLe"], "EEaglcbe")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, ["hijklmnop", "qrstuvwxyz", "wxyz", "nbanana", "hiEEagljklmnop", "hijklmnop"], "hiEEagljklmnop")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, ["lijklmn", "abcdefg", "hijklmnop", "ijklmn", "wcbcaxyz"], "hijklmnop")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, ["appllgcbbccaBFWztts67e", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"], "appllgcbbccaBFWztts67e")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, ["gcbbccaBFWztts67", "tac", "catcb", "cat", "act", "tac"], "gcbbccaBFWztts67")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, ["grrape", "xylopthone", "m", "pear", "xylophone", "m", "m"], "xylopthone")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, ["hijklmnop", "qrstuvwxyz", "wxyz", "ywxyz", "nbanana", "hiEEagljklmnop", "hijklmnop"], "hiEEagljklmnop")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, ["supersonic", "apple", "gerape", "xylopthone", "grape", "rgrape", "kiwi", "mm", "grape"], "supersonic")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, ["supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone", "m"], "supersonic")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, ["dwate", "saaddzzupersonic", "xylopthone", "pea", "m", "pear", "m"], "saaddzzupersonic")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, ["supersonic", "apple", "gerape", "xylopthone", "epear", "m", "kiwi", "pear", "grape"], "supersonic")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, ["ff", "y", "", "banana", ""], "banana")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, ["dwate", "ccc", "c", ""], "dwate")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, ["supersonic", "apple", "gerape", "xylopthone", "grape", "rgrape", "kiwi", "grape", "grape", "supersonic"], "supersonic")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, ["iHaTethis", "iHaTethiis", "apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "dwate", "iHaTethis"], "iHaTethiis")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, ["ijklmmn", "efghwxyezip", "immn", "efghwxyzip", "ijklmmn"], "efghwxyezip")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, ["dwaxylophoneete", "saaddzzupersonic", "xylopthone", "m", "pear", "xylophone", "xylopthone"], "dwaxylophoneete")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, ["qrsutuv", "aaddzz", "qrstuv", "ijklmn", "efghip", "cba", "qrstuv", "cba"], "efghip")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, ["abcdgefg", "eAgLe", "hijklmnop", "qrstuv", "wxyz", "eAgLe"], "hijklmnop")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, ["supersonic", "apple", "grhijklmjnope", "orange", "grape", "pear", "xylophone", "grape"], "grhijklmjnope")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, ["hchehr", "hchehr"], "hchehr")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, ["qrstuv", "ijklmn", "efghip", "qrstuv", "HXs9s1", "ijklmn"], "efghip")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, ["wcbcaxyz", "banana", "cherry", "grappe", "l", "fig", "fg", "grape", "grappe"], "wcbcaxyz")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, ["abcdefg", "ijklmn", "wcbcaxyz"], "abcdefg")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, ["aaddzz", "qrstuv", "ijklmn", "cb", "efghip", "cba", "cb"], "efghip")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, ["dwaefghwxyezipte", "dwate", "datev", "c", ""], "dwaefghwxyezipte")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, ["apple", "n", "cherry", "date", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, ["abcdefg", "hijklmnop", "qrstuv", "akiwibcdefg", "wcbcaxyz"], "akiwibcdefg")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, ["supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone", "m", "kiwi"], "supersonic")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, ["iHaTethis", "apple", "banana", "cherry", "date", "ae", "fig", "grape", "dwate", "iHaTethefghwxyezipis", "grape"], "iHaTethefghwxyezipis")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, ["abcdefg", "hijklmnop", "abcdem", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, ["supersonic", "apple", "orange", "grape", "a", "banana", "kiwi", "dwate", "ange", "pear", "xylophone"], "supersonic")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, ["hijklmnop", "qrstuvwxyz", "wxyz", "nbanana", "hiEEagljklmnop", "hijklmnop", "wxyz"], "hiEEagljklmnop")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, ["HhRQ35", "75XPBFq19", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9s1Q", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, ["HhRQ35", "gBFWztts67", "75XPBFq19", "wcbcawxyz", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, ["mhijklmnop", "wcbbcaxyz", "jijlklmn", "wcbcaxyz"], "mhijklmnop")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, ["dasaaddzzupersonictev", "v", "hijklmnop", "qrstuv", "HSSbzyxsh"], "dasaaddzzupersonictev")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, ["dwate", "c", "Eagle"], "Eagle")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, ["applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grapse", "elderberry", "elderberry"], "elderberry")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, ["apple", "xylopthone", "m", "gBFgcbbccaBFWztts67Wztts67", "xylophone"], "gBFgcbbccaBFWztts67Wztts67")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, ["cc", "c", "75XPBFq19", ""], "75XPBFq19")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, ["injklmn", "qrstuv", "injklmn"], "injklmn")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, ["supersonic", "apple", "xylopthone", "grape", "peHXs9s1ear", "kiwi", "pear", "bananaar", "xylophone", "grape", "xylopthone", "xylophone", "qrsutuv"], "peHXs9s1ear")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, ["supersonic", "iHaTethiis", "orange", "grape", "banana", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, ["applle", "y", "chey", "l", "elderberry", "fig", "grape", "elderberry"], "elderberry")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, ["applle", "y", "nbanana", "cherry", "l", "elderberry", "fig", "grape", "elderberry", "elderberry"], "elderberry")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, ["HhRQ35", "gBFWztts67", "7P5XPBFq19", "75X1PBFq19", "75XPBFq19", "HXs9s1Q", "HSSbsh", "HSSbsh", "75X1PBFq19"], "75X1PBFq19")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, ["supersonic", "iHaTethiis", "orange", "grape", "banana", "kiwi", "pear", "xlylophone"], "supersonic")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, ["supersonic", "apple", "orange", "qrsutuv", "ap", "banana", "kiwi", "pear", "orange", "qrsutuv"], "supersonic")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, ["", "act", "tac", "cat", "cat"], "act")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, ["iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "dwate", "bananaar"], "iHaTethis")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, ["supersonic", "apple", "gerape", "HhRQ35", "iHaTethis", "m", "kiwi", "pear", "grape"], "supersonic")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, ["aaddzz", "hijklkmnop", "qrstuv", "ijklmn", "cb", "efghip", "cba", "cbakiwibcdefg"], "cbakiwibcdefg")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, ["abcdgefg", "eAgLe", "hijklmnop", "qrstuv", "wcbcaxyzyz", "eAgLe"], "hijklmnop")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, ["iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "dbwate", "dwate", "bananaar"], "iHaTethis")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, ["HhRQ35", "zz", "gBFWztts67", "75XPBFq19", "wcbcawxyz", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, ["aaddzz", "ijklmn"], "ijklmn")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, ["y", "banana", "cherry", "rry", "yelderberry", "banaapplena", "elderberry", "fig", "grjHIjpape", "banaapplena"], "grjHIjpape")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, ["abcdefg", "d", "hijklmnop", "abcdem", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, ["catcb", "supersonic", "apple", "aaddzz", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "apple", "xylophone"], "supersonic")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, ["supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "z", "xylophone"], "supersonic")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, ["abcdefg", "d", "hijklmnop", "abcdem", "wxyz", "qrstuv", "abcdem"], "hijklmnop")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, ["mhijklmnop", "wcbbcaxyz", "jijlklmn", "wcbcaxyz", "jijlklmn"], "mhijklmnop")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, ["supersonic", "orange", "grape", "banana", "kiwi", "pear", "xylophone"], "supersonic")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, ["catcb", "supersonic", "apple", "aaddzz", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "appapearle", "grape", "xylophone", "appple", "xylophone", "appple"], "supersonic")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, ["aaddzz", "f", "d"], "aaddzz")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, ["apear", "c", "75XPBFq19", "", "", ""], "75XPBFq19")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, ["ikjklmn", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"], "banaapplena")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, ["apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "kiwefghipi", "pear", "orcheyange", "kiwi", "supersonic", "kiwi", "pear"], "orcheyange")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, ["c"], "c")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, ["abcdefg", "hijklmnop", "hijklkmnop", "qrstuvwxyz", "wxyz", "abcdefg", "wxyz"], "qrstuvwxyz")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, ["elderberryEEaglcbe", "Echehrry", "EEagle", "eAgLe", "elderberryEEaglcbe", "elderberryEEaglcbe"], "elderberryEEaglcbe")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, ["applle", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape", "l"], "banaapplena")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, ["saaaddzzupersonic", "xylophonee", "apple", "xylopthone", "m", "pear", "saaaddzzupersonic"], "saaaddzzupersonic")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, ["supersonic", "kiw", "apple", "orange", "grape", "peqrstuvar", "banana", "pear", "xylophone"], "peqrstuvar")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, ["hijklmnop", "HhRQ35h", "hijklmjnop", "wcbcaxyz", "hijklmnop", "wcbcaxyz"], "hijklmjnop")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, ["apple", "gerape", "xylopthone", "epear", "grape", "m", "kiwi", "actm", "pear", "grape", "pear"], "xylopthone")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, ["supersonic", "apple", "gerape", "xylopthone", "peacheyrr", "pearr", "grape", "m", "pgrhijklmjnopeear", "kiwi", "pear", "grape"], "pgrhijklmjnopeear")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, ["HhRQ35", "gBFWztts67", "75XPBFq19", "tac", "HXs9s1Q", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, ["dwate", "c", "Egagle", "Eagle"], "Eagle")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, ["applle", "", "banana", "cherry", "l", "banaapplena", "fiig", "grape", "banaapplena", "grape", "banana"], "banaapplena")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, ["iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "w", "iHaTethis"], "iHaTethis")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, ["gcbbccaBFWztts67", "act", "tac", "catcb", "cat", "act", "tac", "gcbbccaBFWztts67"], "gcbbccaBFWztts67")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, ["HhRQ35", "75XPBFq19", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9ss1Q", "HXs9s1Q", "gBFWztts67"], "75XPBFq19")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, ["saaddzzupersonic", "oxylopthone", "m", "kwi", "p", "xylophone"], "saaddzzupersonic")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, ["applle", "y", "banana", "cherry", "l", "dwate", "elderberry", "fig", "grape"], "elderberry")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, ["saaddzzupersonic", "apple", "x", "xylopthone", "m", "kiwi", "pear", "xylophone", "xylophone"], "saaddzzupersonic")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, ["apple", "xylopthone", "m", "xe", "gBFWztts67", "xylophone", "xe", "m", "m"], "gBFWztts67")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, ["supersonic", "apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "pear", "kiwi", "supersonic", "kiwi", "pear", "grape"], "supersonic")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, ["supersonic", "ae", "orange", "grape", "kiwi", "orangchehrrye", "c"], "orangchehrrye")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, ["applle", "y", "chey", "l", "elderberry", "fig", "grape", "elderberry", "l"], "elderberry")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, ["applle", "banana", "cherry", "ll", "fig", "grape"], "cherry")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, ["ijklnmn", "efghwxyzip", "cbbcca", "cbccca"], "efghwxyzip")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, ["gBFkiwtts67", "apple", "m", "gBFWztts67", "appple"], "gBFkiwtts67")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, ["supersonic", "apple", "xylophonechehrry", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone"], "xylophonechehrry")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, ["dwatwe", "ccc", "c", "", "ccc"], "dwatwe")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, ["applleEEagl", "banana", "cherry", "l", "elderberry", "fig", "grrape", "cherry", "b"], "applleEEagl")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, ["ijklnmn", "efghwxyzip", "ijklnmn"], "efghwxyzip")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, ["wcbcaxyzyz", "applle", "chey", "l", "elderberry", "fig", "grape", "elderberry", "l"], "wcbcaxyzyz")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, ["Eagle", "jijlklmlneAgLe", "eAgLe", "u", "iHaTethis", "Eagle"], "jijlklmlneAgLe")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, ["supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "wyx", "pear", "grape", "pear", "supersonic"], "supersonic")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, ["ijklmmn", "ijklmn", "ijklmn"], "ijklmmn")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, ["", "ijklmn"], "ijklmn")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, ["v", "hijklmnop", "qrstuv", "grhijklmjnope"], "grhijklmjnope")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, ["dwatell", "saaddzzupersonic", "mm", "b", "t", "h"], "saaddzzupersonic")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, ["qrtuv", "orange", "grape", "banana", "kiwi", "pear", "xylophone"], "xylophone")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, ["wcbcaxyz", "banana", "mhijklmnop", "cherry", "l", "elderberry", "kiwefghipifig", "fg", "grape", "cherry", "fg"], "mhijklmnop")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, ["catcb", "supersonic", "apple", "xylopthone", "y", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "apple", "xylophone"], "supersonic")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, ["qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn", "eghip", "HXs9s1", "ijklmn"], "efghip")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, ["abcdefg", "abcdem", "hijklmnop", "qrstuv", "wcbcaxyz"], "hijklmnop")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, ["wcbcaxyz", "banana", "cherry", "l", "elderberry", "fg", "grape"], "wcbcaxyz")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, ["abcdefg", "hijklmnop", "abcdefg", "wxangez", "qrstuv", "abcdefg"], "hijklmnop")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, ["supersonic", "apple", "orange", "grape", "kiwi", "r", "kiwi", "supersonic", "supersonic", "supersonic", "supersonic", "apple"], "supersonic")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, ["EE", "eAgLEageleee", "eAgLee", "EEaglcbe"], "EEaglcbe")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, ["EEaglcbe", "ueAgL", "EEagle", "eAgLe"], "EEaglcbe")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, ["hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "wcbcaxyz", "hijklmnop", "hijklmnop"], "hijklmnop")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, ["oxylopthone", "hijklmnop", "abcdem", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, ["apple", "xylopthone", "m", "xe", "gBFWztts67", "xylophone", "xe", "m", "m", "xe"], "gBFWztts67")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, ["ijklmmn", "efghwxyezip", "efghwxzyezip", "efghwxyzip"], "efghwxyezip")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, ["qrstuvwxyz", "yx"], "qrstuvwxyz")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, ["supersonic", "apple", "xylopthone", "grape", "peHXs9s1ear", "kiwi", "pear", "grape", "xylopthone", "xylophone", "qrsutuv"], "peHXs9s1ear")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, ["hijklmnnop"], "hijklmnnop")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, ["oxylopthone", "hijklmnop", "abcdem", "hmijklmnop", "wxyz", "qrstuv"], "hijklmnop")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, ["hijklmnnop", "c", "Egagle", "Eagle"], "hijklmnnop")
    puts "ok 906 HEP_OK_TOKEN"
  end
end
