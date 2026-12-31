require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, string, expected)
    got = prime_length?(string)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "Hello", true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "abcdcba", true)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "kittens", true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "orange", false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "wow", true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "world", true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "MadaM", true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "Wow", true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "", false)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "HI", true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "go", true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "gogo", false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "aaaaaaaaaaaaaaa", false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "Madam", true)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "M", false)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "0", false)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "a", false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "ab", true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "abc", true)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "abcd", false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "abcde", true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "abcdef", false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "abcdefg", true)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "abcdefgh", false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "abcdefghi", false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "zyxwvutsrqponmlkjihgfedcba", false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "abcddefghi", false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "abcdefabcddefghi", false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "abcdeabcabcdefgfabcddefghi", false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "abcdefghiab", true)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "abcdeabcabcdeabc", false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "zyxwvutsrqponmledcba", false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "aabcbcde", false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "abcdefga", false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "abcddefg", false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "abcdeabcddefgfg", false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "abcdabcdefgadefg", false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "aabcbcdeabcdeabcddefgaabcbcdefg", true)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "zyxwvutsrqponwmlkjihgfedcba", false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "phZ", true)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "aabcbcdeabcdeabcddefgaabcbabcdefghiabefg", false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "aabcbcdeabcdeabcddefgaeabcbcdefg", false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "abcdabcdabcdefgadefggade", false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "abcabcdddefghi", false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "abcdeg", false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "ababcdefga", false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "abacdabcdefgadefg", true)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "abacdabcdefgeadefg", false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "ababcdabcdegabcdefgeadefg", false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "Z", false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "abcdefzyxwvutsrqponmledcbaabcddefghi", false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "aabcbcdeabdcdeabcddefgaabcbabcdefghiabefg", true)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "abcddbefg", false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "acde", false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "pZ", true)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "abcdabcdabcdefgadefggabcdefabcddefghiadababcdefgae", false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "pabacdabcdefgadefgZ", true)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "LgdoOsvabcdeabcabcdeabc", true)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "zyxwvupZtsrqponmlkihgfedcba", false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "abcdabcdefgadefga", true)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "abcdeaebcddefgfg", false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "abcdgdefg", false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "abcdefgaabcbcdehiab", true)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "abcdeaebcddefabacdabcdefgeadefggfg", false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "abcdaabcdgdefgbcdefgadefg", false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "abcddbefabcdefghig", false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "azyxwvupZtsrqponmlkihgfedcbadeabcddefgfg", false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "abcdeabcdefgag", false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "pabcdZ", false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "LgdoOsvabcdeaabcdeaebcddefabacdabcdefgeadefggfgbcabcdeabc", false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "aabcbcdeabcabcddbefgdeabcddefgaeabcbcdefg", true)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "dcabcde", true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "abcdeaebcddefabacdabcdefgeadefggfgabcddefg", false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "aabcdefgbcdefga", false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "LfgdoOsvabcdeaabcdeaebcddefabacdabcdefgeadefggfgbcabcdeabc", false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "aa", true)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "zyxwvutsrqpzyxwvutsrqponwmlkjihgfedcbaonmlkjihgfedcba", true)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "aabcbcdeabdcdeabcddefgaabcbabcdefghiabef", false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "zyxwvutskrqponmlkjihgfedcba", false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "azyxwvupZtsrqponmlkihgfedcbadeababcdefcddmefegafg", false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "zyxwvutskraqpognmlkjihgfedcba", true)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "abcdefgaaabcdeaebcddefabacdabcdefgeadefggfgabcddefgbcbcdehiab", true)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "abacd", true)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "abcdabcdefgadefgaZZ", true)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "LfgdoOsvabcdeaabcdeaebcddefzyxwvutskrqponmlkjihgfedcbaabacdabcdefgeadefggfgbcabcdeabc", false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "dcabacdee", false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "aabcbcdeabcdeabcddefgaabcbabcdefghiabeafg", true)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "abacdaadefg", true)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "ababcdeabcddefgfgcdefg", false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "LaabcbcdeabdcdeabcddefgaabcbabcdefghiabefggdoOsvabcdeabcabcdObeabc", false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "aabcbcdeabcdeabcddefgaabcg", false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "aabcd", true)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "abccdeabcdef", false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "apabacdabcdefgadefgZbcdefzyxwvutsrqponmledcbaabcddefgfhi", false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "dcazyxwvupZtsrqponmlkihgfedcbadeababcdefcddmefegafgabcde", false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "aabcbcdeabdcdeabcddefgaabgcbabcdefghiabefg", false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "pabacdabfgZ", true)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "abcdefgaabcbcdehiabb", false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "abZabcdabcdegabcdefgeeadefg", false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "aabcdeabcabcdefgfabcddefghibacd", true)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "LfgdoOsvabcdeaabcdeaebcddefzyxwvutskrqponmlkjiLgdoOsvabcdeabcabcdeabchgfedcbaabacdabcdefgeadefggfgbcabcdeabc", false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "ababcdefa", false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "LfgdoOsvaababcdeabcddefgfgcdefgbcdeaabcdeaebcddefabacdabcdefgeadefggfgbcabcdeabc", false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "abacdpZ", true)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "pabc", false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "LfgdoOsvaababcdeabcdddefgfgcdefgbcdeaabcdeaebcddefabacdabcdefgeadefggfgbcabcdeabc", false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "abZabcdabcdegabcdaefgeeadefg", false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "LfgdoOsvabcdeazyxwvutsrqponmledcbaabcdeaebcddefzyxwvutskrqponmlkjiLgdoOsvabcdeabcabcdeabchgfedcbaabacdabcdefgeadfgbcabeabc", false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "aabcbcdeabcdeLgdoOsvabcdeaabcdeaebcddefabacdabcdefgeadefggfgbcabcdeaefg", true)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "LaabcbcdeabdcadeabcddefgaabcbabcdefghiabefggdoOsvabcdeabcabcdObeabc", true)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "p", false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "abacabLfgdoOsvabcdeazyxwvutsrqponmledcbaabcdeaebcddefzyxwvutskrqponmlkjiLgdoOsvabcdeabcabcdeabchgfedcbaabacdabcdefgeadfgbcabeabccdaabcdgdefgbcdefgadefgd", false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "abcabcdeaebcddefabacdabcdefgeadefggfgabcddefgdeabcdefgag", false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "LaabcbcdeabdcdeabcddefgaabcbabcdefghiabefggdoOsvabcddefgabcdeabcabcdObeabc", false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "abcdefghijklmnopqrstuvwxyz", false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "antidisestablishmentarianism", false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "The quick brown fox jumps over the lazy dog.", false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "This sentence has a length that is not prime.", false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "xylophonist", true)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "Wxjmnz", false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "Pzzzoooooooooooorg", false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "McVjrwEyLtf", true)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIoa", false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "haas", false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "antidisestablishmentarilanism", true)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "antidisestablishmentarilaniism", false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "The quick brown fox jumps over the lahaszy dog.", true)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "The quick brown fox jumps Wxjmnzover the lazy dog.", false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "ThWxjmnzis", false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "antidiThesestablishmentarilanism", false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "ethe", false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "fox", true)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "ThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "antidisestablishmentarilaWxjmnznism", false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "xylophoxnist", false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "Pzzzooooooooooooorg", true)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "dog.", false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIoaethe", false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "The", true)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "antidisestablishmentariWxjmnzanism", false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "antidisesatablishmentarianism", true)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "MsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoa", false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "jumpsThe quick brown fox jumps Wxjmnzover the lazy dog.", false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "ThWxjWxjmnzmnzis", false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBLWjpDfmvNaRlKOiVbnZIoaethe", false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "antidisestablantWxjmnzidisestablishmentarilaWxjmnznismm", false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "The quick brownover fox jumps Wxjmnzover the lazy dog.", false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "Thisthat is not prime.", false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "Thisthat is not priame.", true)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "brown", true)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "abrownntidisestablishmentarianism", false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoa", true)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "ThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpssoverthelazydog", false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "antidiThesestablishmentThisthatarilanism", false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "ThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydog", false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "Wxjmnzover", false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "WxjmnzoveThis", true)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethe", false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "Thisthaat is not priame.", false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "Thisthaat is notThisthat is not prime. priame.", false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "Thisthaaat is notThisthat is not prime. priame.", true)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaethe", true)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "the", true)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "xyloophonist", false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "jumps", true)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "over", false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "aMcVjrwEyLtf", false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "antidisestsablishmentariWxjmnzanism", false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "TMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoahe", true)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "x", false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "The quick brown fox jumps Wxjmnzover the lazy dog.WxjmnzoveThis", false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "WxjmnWz", true)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "lahaszy", true)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "brownover", false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "Pzzzooooooorg", true)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "Tnhisthat is not prime.", true)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "xylnist", true)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "dD", true)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "TThe", false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "brownovelengthr", false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "ThWxjmnzThe quickp brownover fox judog.is", true)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "ThWxjmnzThe quickp brownover fox judogis", false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "xyloophonixst", true)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "prime.", false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "The quick brown fox jumps Wxjmnzover the lazy dog.the", true)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "MsYJFEtsgcehuqTkrPdog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa", false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "Tnhisthat is inot prime.", false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "ThWThisthaaatxjmnzThe qulengthickp brownover fox judog.is", false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "This sentence has a length thatWxjmnzover is not prime.", false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "dog.the", true)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "eth", true)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "The quick bruown fox jumps Wxjmnzovthe lazy dog.the", false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "McVjrwEyLttf", false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "Thisthaaat xylophoxnistriame.", true)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydMcVjrwEyLtfogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "ss", true)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "inot", false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "notThisthat", true)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "Wxjjmnzover", true)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "antidisestablishmentariWMsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexjmnzanism", false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "Thisthaaat MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaetheis notThisthat is not prime. priamet.", false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "judogis", true)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "ThWThisthaaatxjmnzThe", false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "he", true)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.", true)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "PzzzoooooooThistohat", false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "The quick brown fox jumpsb over the lahaszy dog.", false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "antaidisestablishmexylnistlanism", false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "Wzxjmnz", true)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "antidisesatablishmentarianissm", false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "antidMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIoaetheisestablishmentarilanism", false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "dlahaszyog.", true)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "Wxjmnzovthe", true)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "WdzxdDjmnz", false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "C", false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "ThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "This sentence has a length tnhat is not prime.", false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "antiedisesatablishmentasrianism", true)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "laha", false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "xylnisnt", false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "The quick brownover fox jumps Wxjmnzoquickver the lazy dog.", true)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "broWdzxdDjmnznover", false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "ThequickbrownfoxjumpsoantidisesatablishmentarianismverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "Thiqulengthickpsthaat is notThisthat is not prime. priame.", false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "antidisexstablishmentarilaWxjmnznism", false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.", false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "TheantidisestablishmentariWxjmnzanism quick brownover fox jumps Wxjmnzoquickver the lazy dog.", false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "ThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogTxylophoxnisthequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "Thisthaaat MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy amet.", false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "dog.theThisthaat is notThisthat is not prime. priame.", true)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "WxjjmnzoveThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.r", false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "qulengthickp", false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "Thisthat", false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "ThWxjmnzThe quickp brownoTnhisthat is inot prime.gis", false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "MsYJFEtsgcehuqTkrPThe", false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "xytlophonist", false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "dog.xBLWjpDfmvNaRlKOiVbnZIoaethe", false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "The quick brown fox jumps Wxjmnzover the lazxylophonist dog.WxjmnzoveThis", true)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzThe quickp brownoTnhisthat is inot prime.gPzzzooooooorgisfmvNhaRlKOiVbnZIoa.", false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "TMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoahedog.", true)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "WiuR", false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "The quick brown fox jumps Wxjmnzover the lazxylophonist dog.WxjxmnzoveThis", false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "Wzzxjmnz", false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "shThisthaat is not priame.as", false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "oinotPzzzoooooooooooorg", true)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "Thiqulengthickpsthaat is notThistlahaszyhat is not prime. priame.", false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "dog.thenotThisthat", false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBLWjpDfmvNaRlKOiVbnZIoaethThisthat is not prime.e", false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "antidiseantidisestablishmentarilaWxjmnznismstablishmentarilaWxjmnznism", false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "TheThiss", false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "The quick brown fox jumps Wxjmnzover the lazxylophonisct dog.WxjmnzoveThis", false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "sentence", false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnoaethe", false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "Thisthaaat", false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "WzxjThWThisthaaatxjmnzThe qulengthickp brownover fox judog.ismnz", false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "antiedisesatabalishmentasrianism", false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "cqO", true)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "WdzxdmDjmnz", true)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "sis", true)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "antidisesatablishimentarianism", false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "xyloophTnhisthatonist", false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "The qMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetheuick brownover fox jumps Wxjmnzoquickver the lazy dog.", false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "etheThWxjmnzThe", false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "ThWxjmnzThe", true)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "Wxjmnzoquickver", false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "xyloophTnhisthatoantidisestablishmentariWMsYJFEtsgcehuqTkrPThenist", false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "antiedisesatablishmentbasrianism", false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "Thisthaat is not pridog.e.", false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "The quick brown fox jumps Wxjmnzover the lazxylophfoxonisct dog.WxjmnzoveThis", false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "antidisexssm", false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthejlazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "abcdefghijklmnopqrsvwxyz", false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "ThWThThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThmequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogisthaaatxjmnzThe", false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "brownoTnhisthat", false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmbnZIoa.", false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "Pzzzooodlahaszyog.ooooooooorg", true)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "afMcVjrwEyLtf", true)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaxylophoexnistriame.RlKOiVbnZIoa", true)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "antiedisesatablishmentism", false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "shThisthaat is notMsYJFEtsgcehuqTkrPThehatriame.as", false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "antidisestablantWxjmnzidisestablishmentarilaWxjmnzmm", false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "antidisestablishmentariWMsYJFEtsgcehuqTkrPThe", false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "aMc", true)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "ThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaat", false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "abruownoc", false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "bThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogTxylophoxnisthequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogrown", false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "dog.WxjxmnzoveThis", false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "MsYJFEtsgcehueqTjpDfmvNaRlsKOThisiVbnZIoa", true)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "priamet.", false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "that", false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "antiedisesatablishmenxtbasrianism", false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "do.g.tTnhisthathe", true)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "TMsYJFEtsgcehuqTjpDfmvprime.gisNaRlVbnZIoahe", false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "The qu ick brownover fox jeumps Wxjmnzover the lazy dog.", false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "lengtThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzThe quickp brownjumpsThe quick brown fox jumps Wxjmnzover the lazy dog.KOiVbnZIoa.h", false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "antidMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIlishmentarilanism", false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "MsYJFEtsgbrownovercehuqTkrPxBLWjpDfmvNaRlKOiVbnoaethe", true)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "ethemnzThe", false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "notThistlahaszyhat", false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "oinotPzzzooooooooooooorg", false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "antiedisesatablishmentasriantism", false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "MethemnzThesYJFEtsgcehueqTjpDfmvNaRlsKOThisiVbnZIoa", false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "WzxjThWThisthaaatxjmnzThe qulengthickp brownover fox judMsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoaog.ismnz", true)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "ThWThisthaaatxjmnzThe qulengantidMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIlishmentarilanismbrownover mfox judog.is", true)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "ThWxjWxjmnzmnzi", false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "ThequickbrownfoxjumpsoantidisesatablishmentarianmverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjyumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "The quick bruown fox jCumps Wxjmnzovthe lazy dog.the", false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "ThiMsYJFEtsgcehuqTkrPdoprime.g.xBantidisestablishmentsarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.", false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "lahaszhy", false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "xophoxnist", false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "TheThiThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaatss", false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "ThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydthelazydog", true)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "shThisthaat is notMsYJFEtsgcehuqTkrPThehatame.as", false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "WddzxdmDjmnz", false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "bMethemnzThesYJFEtsgcehueqTjpDfmvNaRlsKOThisiVbnZIoarownover", false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "The quick zbrown fox jumps over the lazy dog.", false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "eMsYJFEtsgcehuqsTkrPThe", true)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "inont", true)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "MethemnzTheWiuRsYJFEtsgcehueqITjpDfmvNaRlsKOThisiVbnZIoa", false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "antidiThesestabhlishmentarilanism", false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "MsYJFEtsgbrownoverKcehuqTkrPxBLWjpDfmvNaRlKOiVbnoaethe", false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "shThisthaat is notMsYJFEtsgcatriame.as", false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "The quick brown fox jumps Wxjmnzover the lazxylophfoxonisct dog.WxjmonzoveThis", false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "jumpsThe", false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "antidiasexstablishmentarilaWxjmnznism", true)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "TMsYJFEtsgcehuqTjpDfmvprime.gisNaRlhVbnZIoahe", false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "anstablishmentarilaWxjmnznism", true)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "Thisthat is not priThe quick brown fox jumps Wxjmnzover the lazy dog..", false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "WzxjThWThisthaaatxjmnzThe qulengthickp brownor fox judog.ismnz", false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "doge.xBLWjpDfmvNaRlKOiVbnZIoaethe", false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "tnhat", true)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "haasqulengantidMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIlishmentarilanismbrownover", false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "lengtThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzmpsThe quick brown fox jumps Wxjmnzover the lazy dog.KOiVbnZIoa.h", false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexjmnzanism", false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "ethem", true)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoWa.", false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "judog.ijsMcVjrwEyLttf", false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "ThequickbrownfoxjumpsoantidisesatablishmentarianmverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjyumpsovogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "W", false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "dog.KOiVbnZIoa.h", false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "MsYpriamet.JFEtsgbrownovercehuqTkrPxBLWjpDfmvNaRliVbnoaethe", true)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "MsYaethe", false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "The quick brown fox jumps over the lazy dog.judog.is", false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "ThWThisthaaatxjmnzThe qulengantidMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOmiVbnZIlishmentarilanismbrownover mfox judog.is", false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "afMcVjrwMEyLtThisf", false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "This senantiedisesatablishmentasriantismtence has a length thatWjudMsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoaog.ismnzxjmnzover is not prime.", false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "Tnhisthat is anot prime.", false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "hahs", false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthejlazyduogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "dog.WxjmonzoveThis", false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "MsYJFEtsgcehuqTkrlPxBLWjpDfmvNaxylophoexnistriame.RlKOiVbnZIoa", false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "TTThe", true)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "Thiqulengthickpsthaat", false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "anstablishmentarizlaWxjmnznism", false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "Thisthaaat xylophoThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydMcVjrwEyLtfogThequickbrownfoxjumpsoverthelazydogxnistriame.", false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "quick", true)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "antsexssm", false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "ThWThistghaaatxjmnzThe qulengthickp brownover fox judog.is", false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "qulengthicThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogkp", false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "antidisesatatblishmentarianism", false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "lahayszy", false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "MsYJFExtsgcehuqTkrlPxBLWjpDfmvNaxylophoexnistriame.RlKOiVbnZIoa", false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "mfox", false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "The qu ick brown fox jumpsb over the lahaszy dog.", false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "iiV", true)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "McVjrwfEyWzxjThWThisthaaatxjmnzThe qulengthickp brownover fox judMsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoaog.ismnzLtf", false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "The quick brown fThis sentence has a length that is not prime.ox jumpsb over the lahaszy dog.", false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "priame.", true)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "PzzzoTheooorg", true)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "sjumpmjs", false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "ZqZEoJNg", false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "shThisthaat is noriame.as", false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "ThequickbrownfoxjumpsoantidisesatablishmentarianmverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjyumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzTheog", false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "antidisestablishmentariWMsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmrnzover the lazy dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexjmnzanism", false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "oover", true)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "ThWxjTWzmnzi", false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "aMclaha", true)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "etheThWxThequickbrownfoxjumpsoantidisesatablishmentarianismverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogjmnzThe", false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "anot", false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "fThis", true)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "The qu ick brown fox jumpsb over the lahaszyThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpssoverthelazydogog.", false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "antidisestablishmentariWMsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiqMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetheuickVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexjmnzanism", false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "jumpsbjThe", false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBLWjpDfmvNaRlafMcVjrwMEyLtThisfKOiVbnZIoaethThisthat is not prime.e", false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "shThisthaat is not priamep.as", true)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "shThiMsYJFEtsgcehuqTkrPThehhatriame.as", false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "WjumpsiuR", false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "haass", true)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "oinotThe quick brown fox jumps over the lazy dog.Pzzzooooooooooooorg", false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "TMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoahedoxyloophTnhisthatonistg.", false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.WxjmnWz", false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "antiedisesatablishmThiMsYJFThWxjmnzThesarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.sm", true)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "shThisthaat is not priamep.ais", false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "DfmvNaRlKOiVbnoaethe", false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "WWxjmnz", true)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "qMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetheuick", false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "Wzzxxjmndog.thez", false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "jumpss", false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "is", true)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "The quick brown fox jumps over thThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydthelazydoge lahaszy dog.", false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "qu", true)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "Thisthat is not priThe quick brown fox jumps WxcqOjmnzover the lazy dog..", true)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "abcdefghijklmnopqrThe quick bruown fox jumps Wxjmnzovthe lazy dog.thestuvwxyz", false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "quThe quick bruown fox jCumps Wxjmnzovthe lazy dog.the", false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "xyabruownoclnist", false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "judog.ijsMcVjrwEyLThWThistghaaatxjmnzThe qulengthickp brownover fox judog.isttf", true)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "MsYJFEtsgcehuqfmvNhaRlKiVbnZIoa", true)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "rWxjmnzoquickver", false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "afMcdog.xBLWjpDfmvNaRlKOiVbnZIoaethThisthatVjrwMEyLtThisf", false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "antiedisesatablishmenxtbasriantidisesatatblishmentaribMethemnzThesYJFEtsgcehueqTjpDfmvNaRlsKOThisiVbnZIoarownoveranismanism", false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "xylophoxnistriame.", false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmhaassentsarRlKOiVgbnZIoaethexBLThWxjmnzThe quickp brownoTnhisthat is inot prime.gPzzzooooooorgisfmvNhaRlKOiVbnZIoa.", false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "tnhatnsis", false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "iYQt", false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "antidisesatablishmentsarianissm", true)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "ThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxTnhisthat is anot prime.jumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaat", false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "McVjrwfEyWzxjThWThisthaaatxjmnzThe qulengthickp brownover fox judMsYJFEptsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoaog.ismnzLtf", false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "TheantidisestablishmentariWxjmnzanism", true)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "not", true)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "xyliophoxnist", true)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "dog.xBLWjpDfmvNaRlafMcVjrwMEyLtThisfKOiVbnZIoaethThisthat", false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "wVzoldzAUk", false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "ThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogTyhequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaat", false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "The quick brown fox jumps Wxjmnzover the lazxylolazxylophonistxonisct dog.WxjmonzoveThis", false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "WjumpsiulazxylolazxylophonistxonisctR", true)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoasethexjmnzanism", false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "Thisthaaat MsYJlahaszyFEtsgcehuqTkrPThe quick brown fox jumps WxjmnzovePzzzooooooorgy amet.", false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "ThWThisthaaatxjmnzTnhe qulengthickp brownover fox judog.is", false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "prdog.e.", false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "Thiqulengthickpsthaat is notprime. priame.", false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "prime.gis", false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "MsYJFEtsgbrPzzzoooooooThistohatownoverKcehuqTkrPxBLWjpDfmvNaRlKOiVbnoaethe", false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "antaidisestablishmsexylnistlanism", false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "hahasiedisesatabalisnhmentasrianism", false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "cMdrLDSD", false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "ethee", true)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "thThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydthelazydoge", false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "antidiThesestablishThWxjWxjmnzmnzimentarilanism", true)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "lengtThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzThe", false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "notMsYJFEtsgcehuqTkrPThehatame.as", false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "iiThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxTnhisthatV", false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "WzxjThWThisthaaatxjmnzThe qulengthickp JFEtsgcehuqTkrPxBLjumpsThemnz", false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "McVjrwEyLtLtf", true)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "TheThiThiThequickbrownfoxjumpsovnerthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaatss", false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmhaassentsarRlKOiVgbnZIoaethexBLThWxjmnzThe quickp brownoTnhisthat isz inot prime.gPzzzooooooorgisfmvNhaRlKOiVbnZIoa.", false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "judMsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoaog.ismnz", false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "eMsYJFEtsgcehuqsTkrPrThe", false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "ZqZEJoJNg", false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "cO", true)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "b", false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "antidisexessm", true)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "ThWThisxyliophoxnistthaaatxjmnzTnhe qulengthickp brownover fox judog.is", true)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "WxjmnzovePzzzooooooorgy", true)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "antiedisesataxylnisntblishmentasrianism", false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "lengtThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzThe quickp brownjumpsThe quick brown fox jumps Wxjmnzover the lazy dog.KOiVbThe quick brown fox jumps Wxjmnzover the lazy dog.WxjmnzoveThisnZIoa.h", true)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "ThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmhaassentsarRlKOiVgbnZIoaethexBLThWxjmnzThe", false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "MsYJFEoa", false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "PzzzoooooouThWxjmnzThe quickp brownoTnhisthat is inot prime.gisooooooorg", false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "priame.as", false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "The qMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetheuick brownover fox jumps Wxjmnzoquiczkver the lazy dog.", true)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "antheYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIlishmentarilanism", false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "WzxjThWThisthaaatxjmnzThe qulengthickp brhownover fox judog.ismnz", false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "qulengthicThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxZqZEJoJNgjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogkp", false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "fThislahaszhy", true)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "prpiamet.", false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "The quick brown fox jumps over thThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazMsYJFEtsgbrownoverKcehuqTzkrPxBLWjpDfmvNaRlKOiVbnoaetheydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydthelazydoge lahaszy dog.", false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "qulengthicThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazyydogThequickbrownfoxZqZEJoJNgjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogkp", false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "The quick brown fox jumps overg.", false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "ThWxjmnzThe quickp boverver fox judog.is", false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "bruown", false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "ThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxTnhisthath is anot prime.jumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaat", true)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "This sentence has a length tnhaantidiseantidisestablishmentarilaWxjmnznismstablishmentarilaWxjmnznismt is not prime.", false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "Thiqulengthickpsthaat is notThistlahaszyhat s not prime. priame.", false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "pinotriame.", true)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "iiThiThequickbrownfoxjumpsoverthelazydogThequtheickbroiwnfoxjumpsoverthelazydogThequickbrownfoxTnhisthatV", false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "Thisthati is not priThe quick brown fox jumps Wxjmnzover the lazy dog..", true)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "The quick brownover fox jumps Wxjmnzoquickver prime.gPzzzooooooorgisfmvNhaRlKOiVbnZIoa.the lazy dog.", false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "bruowwn", true)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "The quick brown fox jumps over thThequickbrownfoxjumpickbrownfoxjumpsoverthelazydthelazydoge lahaszy dog.", false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "lengtThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzmpsThe", true)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "lahaantidisesatablishmentarianismszy", false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "nohtThistWxjmnzoquiczkverat", false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "WzxjThWThisthaaatxjmnzhThe", false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "qMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbantiedisesatablishmentismnnZIoaThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxTnhisthathetheuick", true)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "judog.ijsMcVjrwEyLzThe qulengthickp brownover fox judog.isttf", true)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "lengtThiMsYJFEtsgcehuqTdog.thenotThisthatkrPdog.xBantidisestablishmentsarRlKOiVgbnZIoaethexBLThWxjmnzmpsThe", true)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "notThistat", false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "pjumpsThe", false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "ThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxTnhisthat", true)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "antsexantidisestablishmentariWMsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiqMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetheuickVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexjmnzanismssm", false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "ThWThThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThmequickbrownfoxjumpsoverthelaxylophoxnistzydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogisthaaatxjmnzThe", false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "MetheCmnzTheWiuRsYJFEtsgcehueqITjpDfmvNaRlsKOThisiVbnZIoa", false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "antsexantidisestablishmentariWMsYJFEtsgcehuqTkrPThe", false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "antiedisesataxylnisntblishnmentasrianism", false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "ThWThThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThmequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogisthaaantidMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIlishmentarilanismatxjmnzThe", false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "antidiseantidisestablThiMsYJFEtsgcehuqTkrPdog.xBantidisestablishmhaassentsarRlKOiVgbnZIoaethexBLThWxjmnzThe quickp brownoTnhisthat isz inot prime.gPzzzooooooorgisfmvNhaRlKOiVbnZIoa.znismstablishmentarilaWxjmnznism", false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "shThiMsYtriame.as", true)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "Wjudog.isttfddjzxdmDjmnz", false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "eD", true)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "judog.ismnThisthatiz", false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthejlazydthelazydog", true)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "oinotPzzzoooooooooooooorg", false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "xyloophonixtst", false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "brownov", true)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "shThisthaat is nThisthatot priame.as", false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "xylWoophTnuhisthatoantidisestablishmentariWMsYJFEtsgcehuqTkrPThenist", false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "eethee", false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "antidisestablishmentarThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogianism", false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "prime.gisooooooorg", false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "lahaszyThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpssthelazydogog.", false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "broWdzxdDojmnznover", true)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "Tnhisthat", false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "hahhs", true)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "The quick brown fox jumps Wxjmnzovevr the lazxylolazxylophonistxonisct dog.WxjmonzoveThis", true)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "WzzThe quick brown fox jumps WxjmnzPzzzoTheooorgovevr the lazxylolazxylophonistxonisct dog.WxjmonzoveThisxjmnz", false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "ehaasstPzzzooooooorghe", false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "shThisthaat is notMrsYJFEtsgcatriame.as", false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "stnhatnsis", false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "overg.", false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "The quick brown fox jumpsb over the lahaszThe quick brown fox jumps over the lahaszy dog.y dog.", false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "dog.xBLWWWxjmnzjpDfmvNaRlafMcVjrwMEyLtThisfKOiVbnZIoaethThisthat", false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "qMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetiszick", false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover MsYJFEtsgcehueqTjpDfmvNaRlsKOThisiVbnZIoathe lazy dog.xBLWjpDfmvNaRlKOinotMsYJFEtsgcehuqTkrPThehatriame.asVbnZIoaethe", false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "notMsYJFEtsgcehuqTkrPThehatriame.ars", false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "antiantidisestablantWxjmnzidisestablishmentarilaWxjmnzmmlishmentasrianism", true)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "notprime.", false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "antidMsYJThe qu ick brown fox jumpsb over the lahaszyThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpssoverthelazydogog.FEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIoaetheisestablishmentaarilanism", true)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "WxjjmnzoveThiMsYJFEtsgcehuqTkrPdog.xBantidisestablrishmentsarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa.r", false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "iQt", true)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "zbrown", false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "ThistThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthejlazydthelazydoghaat", false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "Them quick brown fox jumps Wxjmnzover the lazxylophfoxonisct dog.WxjmnzoveThis", false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "bThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogTxylophoxnisthequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovertlazydogrown", true)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "WjumshThisthaat is notMsYJFEtsgcehuqTkrPThehatame.asuR", false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "antidiarilaWxjmnznism", false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "ThequickbrownfoxjumpsoverthelazydogThequickberownfoxjuMsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoampsoverthelazydogThequickbrownfoxjumpsovertuhelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "rWxjmWnzoquickveabcdefghijklmnopqrTher", false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "ThequickbrownfoxjumpsoverthelazydogThequickberownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbqrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "antidisestiablishmentarianism", true)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "bbruow", false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "Pzzzoooooooozooooorg", false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "Wxjmrnzover", true)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "antidisestablishmentarilaniiThiqulengthickpsthaatsm", false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "antidiThesestablishThhWxjWxjmnzmnzimentarilanism", false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "oinotPzzzoooThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaatooooooooorg", false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "jeumps", false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "xophobxruowwnxnist", false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "ThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoThequickbrownfoxjumpsoverthelazydogThequickberownfoxjuMsYJFEtsgcehuqTkrPxBLWjpDfmvNhaRlKOiVbnZIoampsoverthelazydogThequickbrownfoxjumpsovertuhelazydogThequickbrownfoxjumpsoverthelazydogThWxjmnzisThequickbrownfoxjumpsoverthelazydogxjumpsoverthelazydogTyhequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaat", false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "dog.xBantidisTMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiqMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnnZIoaetheuickVbnZIoaheestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexjmnzanismssm", false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "TheMsYJFEtsgcehuqTkrPdog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethexBLWjpDfmvNhaRlKOiVbnZIoa", false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "JFEtsgcehueqTkrPxBLjumpsThemnz", false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "ThWThistnotMsYJFEtsgcehuqTkrPThehatriame.arshaaatxjmnzThe", false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "dogcqO...", false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "qMsYJFEtsgcehuqTkrPxdBLWjpDfmvNaRlKOiVbantiedisesatablishmentismnnZIoaThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxThiThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxumpsoverthelazydogsthaatoverthelazydogThequickbrownfoxTnhisthathetheuick", false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "hahdlahaszyog.s", false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "pridoPzzzooooooorgg.e.", false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "tethee", false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "ThWThistguhaaatxjmnzThe qulengthickp brownover fox judog.is", true)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "TMsYJFEtsgcehuqTjpDfmvNaRlsKOTMsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBLWjpDfmvNaRlKOiVbnZIoaethThisthat is not prime.ehisiVbnZIoahedog.", false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "ThiMsYJFEtsgcehuqTkrPdbbruowog.xBantidisestablishmhaassentsarRlKOiVgbnZIoaethexBLThWxjmnzThe", false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "sjumpmujs", false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "MsshThisthaat is notMsYJFEtsgcatriame.asYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaethe", false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "ThWxmjmnzThe", false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "quickp", false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "senantiedisesatablishmentasriantismtence", false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "sjuThis sentence has a length thatWxjmnzover is not prime.mpmjs", false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "shThisthaat is notMsYJFEtsgcatriamdDe.as", false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "priThe quick brown fox jumpsb over the lahaszThe quick brown fox jumps over the lahaszy dog.yg.ame.as", true)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "ethemnzThee", true)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "MethemnzThesYJFEtsgcehueqTjpiYQtDfmvNaRlsKOThisiVbnZIoa", false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "The quick brown fox jumpsb over the lahaszThe quick brown foax jumps over the lahaszy dog.y dog.", false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "antMsYJFEtsgcehuqTjpDfmvNaRlsKOThisiVbnZIoalaWxjmnznism", false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "ThWThisthaaatxjquickpmnzThe", false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "Thisthaatbbruow", false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "MethemnzThesYJFEtsgcehueqTjpiYQtThisthaaat MsYJFEtsgcehuqTkrPThe quick brown fox jumps Wxjmnzover the lazy dog.xBantidisestablishmentarilaniismLWjpDfmvNaRlKOiVbnZIoaetheis notThisthat is not prime. priamet.isiVbnZIoa", false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "prpiamet.bbru", true)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "TnhistThis sentence has a length tnhaantidiseantidisestablishmentarilaWxjmnznismstablishmentarilaWxjmnznismt is not prime.hat is not prime.", true)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "ethehe", false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "TMsYJFEtsgcehuqTjpDfmvprime.gisooooooorgNaRlsKOThisiVbnZIoahe", true)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "ZYVgqdEwhw", false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "WMetheCmnzTheWiuRsYJFEtsgcehueqKITjpDfmvNaRlsKOThisiVbnZIoadzxdmDjmnz", false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "judog.ismnz", true)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "bThequickbrownfoxjumpsoverthelazydogThequtheickbrownfoxjumpsoverthelazynotThisthatdogThequickbrownfoxjumpsoverthelazydogTxylophoxnisthequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovertlazydogrown", false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "lazxylolazxylophonistxonisct", false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "Wjudog.isttfddjzxdmDjnz", true)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "zbn", true)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, " ", false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "A", false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "abccba", false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "abb", true)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "aaaa", false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "g", false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "y", false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "ma", true)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "hii", true)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZItheoa", false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "has", true)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", true)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "abcdefghijklmnoThis sentence has a length that is not prime.pqrstuvwxyz", true)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "This ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.", false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "lazy", false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "Wxjthatmnz", false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "ThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "MsYbnZItheoa", false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "abcdefghijklmnoThis", true)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "This secntence has a length that is not prime.", false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "xyloph", false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "xylopist", false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "length", false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKbOiVbnZIoa", true)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "i", false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "thaat", true)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "hiiMcVjrwEyLtf", false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "primxylophe.", false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "brownThe quick brown foxc jumps over the lazy dog.", false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "prime.pqrstuvwxyz", true)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "Wxjthatmnfoxcz", false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "abcidefghijklmnoThis", false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "This secntence brownThe quick brown foxc jumps over the lazy dog.has a length that  is not prime.", true)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "MsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZItheoa", false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "Pzzzooooorg", true)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "primxylophe.hii", false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "Wxjtz", true)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "thaaMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKbOiVbnZIoa", true)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "xyloppist", false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "prime.pqrstusvwxyz", false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "lenegth", true)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "prime.pxqrstusvwxyz", true)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "jumpms", false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence", false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "Pzzzgooooaorg", true)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "antidisestablibrownshmentariansm", false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "PzzzooThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentenceooorg", false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "hiMiMcVjrwEyLtf", false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "hiMiMcVjfrwEyLtf", false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "ii", true)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "prime.pxqristusvwxxyz", false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "EDSdy", true)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "akbcdefghijklmnoThis", false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydog", false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "senteThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentencence", true)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "htiMiMcVjfrwEyLtf", true)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "sentetntce", false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "The quick brown fox jumps over the lazy doglenegth.", false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZWItheoa", false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "MsYJFEtsgocehuqTkrPxBLWjpDfmvNaRlKOiVbnZItheoa", false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "MsYJFEtsgMsYibnZItheoacehuqTkrPxBLWjpDfmvNaRlKOiVbnZIoa", false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "prime.pxsentenceqrsrtusvwxyz", false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "prime.pqrstusvwxxyloppistyz", false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "dog.has", true)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "xylopiPzzzooooorgst", true)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "aATAWpJ", true)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "antidisestablishmentariani", false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "primxyleneglthlophe.hii", true)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "McVjrwEyLtrxiiylopiPzzzooooorgstf", false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "antidisestablishmeintariani", false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "xylopistTAWpJ", true)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "ThequicknbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "Wxjthatmn", false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "uAyC", false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "doglenegth.", true)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "The quickantidisestablishmeintariani brown fo x jumps over the lazy dog.", false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "ThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtf", false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "MsYJFEtcsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZWItheoa", true)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "laz", true)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "iii", true)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "thaaMsYJFEtsgcehuqTkrPxBLWprime.pxqrstusvwxyzjpDfmvNaRlKbOiVbnZIoa", false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "The quickantidisThe quickantidisestablishmeintariani brown fo x jumps over the lazy dog.establishmeintariani brown fo x jumps over the lazy xyloppistdog.", false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "iiPzzzooooorg", true)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "prime.pqrstusvwxxyloppis.tyz", false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "sWxjtzentence", true)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "akbcddog.establishmeintarianiefghijklmnoThis", false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "MsYJFEtsgMsYibnZItheoacehuqTkrPxBLWjpDfmvNaRldog.hasKOiVbnZIoa", false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "MsYJFErtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZItheoa", false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "lenegabcdefghijklmnoThisth", false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "lenegabcdefghhijklmnoThisth", false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "MsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZIktheoa", false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "primxyleneglthlophe.hiiThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "MtsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZIktheoa", false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "dogg.has", false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "adog.has", false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "oTHZAfye", false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "thaaMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKbOiVbnZIdog.establishmeintarianioa", true)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "Wxjthatmnfoxcoz", false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "MsYJFEtcsgcehuqTkrPhiiMcVjrwEyLtfItheoa", false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "prime.pqyrstusvwxxyloppistyz", false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVebnZIoa", true)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "primxylopyhe.hii", false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "lenegabcdefghhiprime.pqyrstusvwxxyloppistyzjklmnoThisth", false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "thaaMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKbOiVbnZIdog.establishmeintarianioaWxjthatmn", false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "abcides", true)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "This sentence has a th that is not prime.", true)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "pprime.", true)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "hiMiMcVjfrwEyLhtf", true)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "quickantidisestablishmeintariani", false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "pprimep.", false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "ThequicknmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "MsYJFEtsgMsYibnZItheoaceThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydoghuqTkrPxBLWjpDfmvNaRldoeg.hasKOiVbnZIoa", false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "iiPzzxylopistTAWpJzooooorg", false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "Wxz", true)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "brownTWxjthatmnfoxcozhquickantidisThee quick brown foxc jumps over the lazy dog.", false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "brownTWxjthatmnfox lazy dog.", false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "ThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogerthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelhazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtf", false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "xyloppit", false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "htiMiMcVjfrwEyLtMsYJFEtsgMsYibnZItheoacehuqTkrPxBLWjpDfmvNaRldog.hasKOiVbnZIoaf", true)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "hthat", true)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "WlenegabcdefghhiphiMiMcVjrwEyLtfrime.pqyrstusvwxxyloppistyzjklmnoThisthxjthatmn", true)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "This secntence brownThe quick brown foxc jumps over the lazy dog.has a ilength that  is not prime.", false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "iimimpms", false)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "pre.", false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "hiiMiMcxjrwEyLtf", false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "WxjhiMiMcVjrwEyLtfthatmnfoxcz", true)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "This secThe quick brown fox jumps over the lazy dog.ntence has a length that is  not prime.", false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "primeprime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtf", true)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "McVjMcVjrwEyLtrxiiylopiPzzzooooorgstfyLtf", true)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "MsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlantidiserstablibrownshmentariansmhnZItheoa", false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "MsYJFEtsgcehuqTkrP", false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "ThequicknbrownfoxjumpsovquickbrownfoxjumpsovertheabcdefghijklmnoThislazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "ppmep.", false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaLRlKbOiVbnZIoa", false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "WxjWthatmnfoxcoz", false)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "tahaaMsYJFEtsgcehuqTkrPxBprime.pxqristusvwxxyz.pxqrstusvwxyzjpDfmvNaRlKbOiVbnZIoa", false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "zylazy", false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "McVjrwEyLtrxiiylopiPzzzooooorgstfaATAWpJ", false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "abcdefgstuvwxyz", false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "jumpm", true)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "jumThequicknmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogpms", false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "akbcddog.estabis", false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "primxyleneglthlophe.hiiThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "prime.prqrstuvwxyz", false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "uAy", true)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "primxylopilengthhe.hMcVjrwEyLtVrxiiylopiPzzzooooorgstfii", false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "dog.haprime.prqrstuvwxyzs", false)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIthenoa", false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "hiii", false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "zylaz", true)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "oer", true)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "prime.pqrstusvwxxylfooppis.tyz", false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "do", true)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "This secntence brownThe quick brown foxc jump s over the lazy dog.has a length that  is not prime.", false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "PbrownThezzzooooorg", true)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "primxylopye.hii", false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "abcdiades", false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "pr.ime.y", false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "prime.pxqristusvwxxyxz", false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "This secntence broownThe quic.has a length tPbrownThezzzooooorghat  is not prime.", false)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "tabcdefgstuvwxyz", false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "ThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydThis sentence has a length that is not prime.ogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "aWxjthatzmnfoxcoz", true)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "secntence", false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "quic.has", false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "primerstuvwxyz", false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "OvZqZ", true)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "aWxjthatzmnfakbcddog.estabisoxcoz", false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "This secntence has a length  that is not prime.", true)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "ThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThetquickbrownfoxjumpsoverthelazydogThequicksoverthelazydogerthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelhazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtf", false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "brownTWxjthatmnfox", false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequikbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "MsYJFEtsFgcehuqTkrPxBWxjthatmnfoxczLlengthnZIktheoa", false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "ThequickbrownfoxjumpsoverthelazydogThequiThis", false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "PzzzoooooooooohtiMiMcVjfrwEyLtfoorg", false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "abcdefghijklmnyz", false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "xyl", true)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "MsYJFEtsgcehuqTkrPxBLthenoa", false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "zyl", true)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "WxjthatmThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentencenfoxcoz", false)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "sclengthee", false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "xylophonidog.hasst", false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "antidisestablishbmentarianism", true)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "McVjMcVjrwEyLtrxiorgstfyLtf", false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "The quickantidisestablishameintariani brown he lazy dog.", false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "McVjrwEyLtrxiiylopiPzzfoxczooooyorgstfgst", true)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "McVjrwEyLtprime.ckbrownfoxjumakbcddog.establishmeintarianiefghijklmnoThisrthelazydogMcVjrwEyLtfrxiiylopiPzzfoxczooooyorgstfgst", false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "thatat", false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "lenegabcdefghhijklmnoThisthoer", false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "hiMiMcVjrwEhyLtf", false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "xylophonidog.hss", false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "tprimxylopye.hiiat", false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "tPbrownThezzzooooorghat", true)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "tc", true)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "hthaMsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlantidiserstablibrownshmentariansmhnZItheoat", true)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "xylophonidog.PzzzooThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentenceooorghasst", false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "prime.pqrstusvwxyzz", true)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "htiMiMcVjfrwEyLtMsYJFEtsgMsYibnZItheoacehuqTkrPxWxjtzBLWjpDfmvNaRldog.hasKOiVbnZIoaf", false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "MsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlsecThetheoa", true)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "dog.establishmeintariani", false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "MsYJFEtsgcehuqTkrPxBLWjpDfmvoa", false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "xMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZIoaylophonist", true)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "adog.MsYJFEtsgcehuqTkrPxBLWjpDfmvNaLRlKbOiVbnZIoahas", false)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "ThequickbrownfoxjumpsovergthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydThis sentence has a length that is not prime.ogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydog", false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "iiPzzzoooooorg", false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "XpZp", false)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequiprimxylopilengthhe.hMcVjrwEyLtVrxiiylopiPzzzooooorgstfiickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydog", false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZWItheoaii", false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "prime.pxqristusvwxxyxzdo", false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "ttprimxylopye.hiiatahaaMsYJFEtsgcehuqTkrPxBprime.pxqristusvwxxyz.pxqrstusvwxyzjpDfmvNaRlKbOiVbnZIoa", false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "This secntence brownThe quick brown foxc jumps ovhas a length that  is not prime.", false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "hhtiMiMcVjfrwEyLtMsYJFprime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThetquickbrownfoxjumpsoverthelazydogThequicksoverthelazydogerthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentenceEtsgMsYibnZItheoacehuqTkrPxBLWjpDfmvNaRldog.hasKOiVbnZIoafthat", false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "layzy", true)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "WxjaWthatmnfoxcoz", true)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "lenegabcdefghijklmnoThtisth", false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "thaaMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKbTOiVbnZIdog.establishmeintarianioa", false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZWItheoaiithaat", true)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "tabcdefgspre.tuvwxyz", false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "pprithaaMsYJFEtsgcehuqTkrPxBLWprime.pxqrstusvwxyzjpDfmvNaRlKbOiVbnZIoaep.", true)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "This sentence has a length that is noxyloppistt prime.", false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "primeprime.ckjbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtf", false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "pprithaaMsYJFEtsgcehuqTkrPxBLWprime.pxqrstubsvwxyzjpDfmvNaRlKbOiVbnZIoaep.", false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "primerstuvwxyzMcVjrwEyLtrxiiylopiPzzzooooorgstfaATAWpJ", false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "This sWxjWthatmnfoxcozecntence brownThe quick brown foxc jumps ovhas a length that  is not prime.", true)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "MsYJFEtsgcehuqTkrPxquickantidisestablishameintarianiBLWjpDfmvoa", false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "The quickantidisestablishmeintariani brown fo x jumpas over the lazy dog.", true)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "hiMiMcVjprime.pxsentenceqrsrtusvwxyzrwEyLtf", true)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "hhhahs", false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "fo", true)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "aWxjthatzmnfakbcddogestabisoxcoz", false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "PzzzooThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoprime.pqrstusvwxxyloppis.tyzverthelazydogsentenceooorg", false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "prex.", true)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "brownTWxjthatmnfoxcozhquickantidisThee", false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "Lftf", false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "prime.pqrsyz", false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "iWlenegabcdefghhiphiMiMcVjrwEyLtfrime.pqyrstusvwxxyloppistyzjklmnoThisthxjthatmn", false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "primxylopilenhgthhe.hMcVjrwEyLtVrxiiylopiPzzzooooorgstfii", false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "MsYJFEtsgcehuqTkrPxBLWjpDMsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlantidiserstabliansmhnZItheoafmvNaRlKOiVbnZWItheoa", false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOieVbnZIoa", true)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "snecntence", false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "abcdprime.ogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydogiades", false)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "McVjMcVjrwEyLtrxiorgstfyhtiMiMcVjfrwEyLtfLtf", false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "adog.hprime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtfas", false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "ThequickbrownfoxjumpsoverthelazydogThequickbroThewnfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "WxjWthatmnfoxcooz", true)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "dog.haprime.prqrstruvwxyzs", false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "dog.hquickantidisestablishmeintarianias", false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "noxyloppistt", false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "pprilenegabcdefghhiprime.pqyrstusvwxxyloppistyzjklmnoThisthme.", false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "The quickantidisestablishmeintariani brown fo x jumpas over the lazy This secntence has a length that is not prime.dog.", false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "sclengtheee", true)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "thaaMsYJFEtWsgcehuqTkrPxBLWjpDfmvNaRlKbOiVbnZIoa", false)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "pprime.pxqristusvwxxyxzdo", false)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "xDs", true)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "layz", false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "lxyl", false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "primxylopilenhgthhe.hMcVjrwEyLtoVrxiiylopiPzzzooooorgstfii", false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "primxyleneglthlophe.hiiThequickbrownfoxjumpsovertheThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.lazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickadog.hassoverthelazydog", false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "prime.ckbrownfoxjumpsoverthelhazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogMcVjrwEyLtf", false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "senteThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumptencence", false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "The quick brown fox jbumps over the lazy doglenegth.", false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "xMsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZItheoaWxz", true)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "YyvSyCRswC", false)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "prilength.ime.y", false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpssnecntenceoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydog", false)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "prime.pxqrprime.pqrstusvwxxylfooppis.tyzistusvwxxyz", false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "antiadisestablibrownshmentariansm", false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "hiMiMcVjfrhWxjthatmnwEyLtf", false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "hiiii", true)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "xylophonThisist", false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "WxjthaabcdefghijklmnoThis", false)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "brownThe", false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovThequickbrownfoxjumpsjumThequicknmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogpmsoverthelazydogThequiThis", false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "uAuy", false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "ThequickbrownfzoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "This secThe quick brown fox jumps over the lazybrownThe dog.ntence has a length that is  not prime.", false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequiprimxylopilengthhe.hMcVjrwEyLtVrxiiylopiPzzzoooockbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydog", false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "Pzzzgoooabcdefgstuvwxyzoaorg", false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "Wxj", true)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "Pzzoabcdefgstuvwxyzoaorg", false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "hiMiMcVjMrEwEyLtf", true)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "s", false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "htiMipr.ime.yMcVjfrwEyLtf", false)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "doglehnegth.", false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "Lftff", true)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "MsYJFEtsgMsYibnZItheoacehuqTksrPxBLWjpDfmvNaRldog.hasKOiVbnZIoa", false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "abcdiadesxylophonidog.PzzzooThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogsentenceooorghasst", false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "jbumps", false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "h", false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "lazybrownThe", false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "primxylopyhhii", false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "MsYJFEtsgcmvNaRlKOiVebnZIoa", false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "Pzozzooooorg", false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "aWxjthatzmnfakbcfoxddogestabisoxcoz", false)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "z", false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "htiMiMcVjfrwEyjumpLtf", false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "MsYJFEtsgMsYibnZIthseoacehuqTksrPxBLWjpDfmvNaRldog.hasKOiVbnZIoa", false)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "nKfW", false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "quickantidisThe", false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "xMsYJFEtsgcehuqTkrPxBLWjpDflenegabcdefjumpghhijklmnoThisthItheoayloppit", true)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "hMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKOiVbnZWItheoWlenegabcdefghhiphiMiMcVjrwEyLtfrime.pqyrstusvwxxyloppistyzjklmnoThisthxjthatmnthaath", true)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "jusclengtheemp", false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "zylalz", false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "hthaMsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlantidiserstablibrownshmentariansmhnZItheoaxDst", false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "nKfMsYJFEtcsgcehuqTkrPhiiMcVjrwEyLtfIthoeoa", true)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "ThequicknmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjuakbcddog.estabismpsoverthelazydogThequicksoverthelazydog", true)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "lzaz", false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "sclengthdog.hasee", true)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "brownTWxjthatmnfoxcozhquickantidisThee quick brown foxc jumps over theo lazy dog.", false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "This sentence has hat is not prime.", false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "nKfMsYJFEtcsgcehuqTkrPhiiMcVjrwEyLtfIthoeoah", false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "hiMiMcVjabcidesfrwEyLhtf", false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "ThequickbrownfoxjumpsoverthelazydogThhequiThis", false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "xylophoonidog.hasst", true)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "This secntence broownThe quic.has a length tPbrownThezzzooooorghat  dog.ntenceis not prime.", false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "ck", true)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "pprime.pxqrdistusvwxxyxzdo", false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "thaaMsYJFEtsgcehuqTkrPhiMiMcVjfrhWxjthatmnwEyLtfxBLWjpDfmvNaRlKbOiVbnZIdogO.establistabcdefgspre.tuvwxyzhmeintarianioa", false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "primxyleneglthlophe.hiiThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbbrownfoxjumpsoverthetheolazydogThequicksoverthelazydog", true)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "senteoThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumptencence", true)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "hiMiMcVjprime.pxsentenceqrsrtusvwtxyzrwEyLtf", false)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "jumThequicknprime.ogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydogmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogpms", false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "The quick browne fox jumps over the ldog.haprime.prqrstruvwxyzsazy doglenegth.", false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "quTickantidisThe", false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "brownThelenegabcdefgabcdprime.ogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydogiadeshhiprime.pqyrstusvwxxyloppistyzjklmnoThisth", false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "tthatat", true)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "This secntence broownThe quic.has a length tPbrownThezzzooooorghat  dog.ntenceis not primew.", false)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "iWlenegabcdefghhiphiMiMcVjrwEyLtfrime.pqyrstusvwxxyloppistyzjklmnoThisthxjthatMsYJFEtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZIktheoamn", false)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "ThequickbrownfoxjumptabcdefgstuvwxyzsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequiprimxylopilengthhe.hMcVjrwEyLtVrxiiylopiPzzzoooockbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydog", true)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "jumThequicknprime.ogThequickbrownfoxjumpsoverthelazydsogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydogmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogpms", true)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "The quickantidisr the lazy dog.", true)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "ThequicknmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequiclkbrownfoxjumpsoverthelazydogThequickbrownfoxjuakbcddog.estabismpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "pprithaaMsYJFEtsgcehuqTkrPxBLWprime.ppxqrstusvwxyzjpDfmvNaRlKbpOiVbnZIoaep.", false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "hiMiMcVjprime.pxsentenceqrsrpprime.pxqrdisotusvwxyzrwEyLtf", false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "jumThequicknpxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydogpms", false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "layzyprime.pqrsyz", true)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "secntencEDSdye", false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "antiidisestablishbmentarianism", false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "prime.pxqrprime.pqrstusvwxxyxyz", true)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "primxyleneglthlophe.hiiThequickbrownfoxjumpsoverthThis sentence has a length that is noxyloppistt prime.elazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "broownThe", false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "thaaMsYJFEtWsgcehuqTkrPxBLWjpDfmvNaRlKbOieVbnZIoa", false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "hhhahss", true)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "lzylazyz", false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "pwrime.pxqrprime.pqrstusvwxxylfooppis.tyzistusvwxxyz", false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "ThequicknmbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogiThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "Thhe", false)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "quic.hasprimxylopyhhii", false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "lenghtiMiMcVjfrwEyjumpLtfth", false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "abcdprime.ogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydogThequickbrownfoxjumpsovergthelazydogThequiThisiades", false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "The quickantidisThe quickantidisestablishmeintariani brown fo x jumps over the lazy dog.establishmeintariani brown fo x jumps over the lazy xyloppistdoThe quickantidisr the lazy dog.g.", false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "MsYJFEtsgcehuqTkrPxBLWjpDfmvNaRltabcdefgspre.tuvwxyzKOiVbnZIoa", false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "LgwtgX", false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "ThequickbrownfoxjumpsoverthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicknKfMsYJFEtcsgcehuqTkrPhiiMcVjrwEyLtfIthoeoasoverthelazydogsentence has a length that is not prime.ckbrownfoxjumpsoverthelazydogThesoverthelazydogThequickbrownfoxjumpsoverthelazydogThequicksoverthelazydog", true)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "lzyly", true)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "ThequickbrownfoxjumpsovergthelazydogThequiThis ThequickbrownfoxjumpsoverthelazydThis sentence has verthelazydogThequickbrownfoxjumpoverhelazydogThequicksoverthelazydog", true)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "WxjthaabcdeijklmnoThis", false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "EDdy", false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "MsYJFEtsgcehuqTkrPxItheoa", false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "alz", true)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "xylophoMsYJFErtsgcehuqTkrPxBWxjthatmnfoxczLlengthnZItheoanidog.hss", false)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "xyThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydoglophonThisist", false)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "lzPzzhiizgoooabcdefgstuvwxyzoaorgy", false)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "Pzzzoooooooooooorog", true)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "McVjMcVjrwEyLtLrxiorgstfyLtf", false)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "iimimprimxylophe.hiipms", true)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "WxjthaMsYJFEtsgMsYibnZItheoaceThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydoghuqTkrPxBLWjpDfmvNaRldoeg.hasKOiVbnZIoaabcdeijklmnoThis", false)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "WxjmnzWxj", false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "The quick browne fox jumps over the ldog.haprime.prqrstruvwxyzsazy doglenegtxDsh.", false)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "Thiis secntence brownThe quick brown foxc jump s over the lazy dog.has a length tWxjthatmnfoxcozhat  is not prime.", false)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "lazzy", true)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "ThequickbrownfoxjumpsoverthelazydogThequickbrownfoxthaaMsYJFEtsgcehuqTkrPxBLWjpDfmvNaRlKbOiVbnZIdog.establishmeintarianioaWxjthatmnjumpsoverthelazydojgThequiprimxylopilengthhe.hMcVjrwEyLtVrxiiylopiPzzzoooockbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydog", true)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "MsYJFEtsgcehuqTkrPxBLthLenThequickbrownfoxjumpsoverthelazydogThequiThisoa", true)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "xyloit", false)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "MsWxjthaabcdefghijklmnoThisYJFEtcsgcehuqTkrPhiiMcVjrwEyLtfItheoa", false)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "ThequickbrownfoxjumoptabcdefgstuvwxyzsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequiprimxylopilengthhe.hMcVjrwEyLtVrxiiylopiPzzzoooockbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydog", false)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "ovhas", true)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "WxjthaMsYJFEtsgMsYibnZItheoaceThequickbrownfoxjumpsovertMsYJFEtsgMsYibnZItheoaceThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydojgThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydoghuqTkrPxBLWjpDfmvNaRldoeg.hasKOiVbnZIoahelazydogThequickbrownfoxjumpsoverthelazydojgThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovyerthelazydogThequicksoverthelazydoghuqTkrPxBLWjpDfmvNaRldoeg.hasKOiVbnZIoaabcdeijklmnoThis", false)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "WxjthaMsYJFEtsgMsYibnZItheoaceThequickbrownfoxjumpsoverthelazydogThequovyerthelazydogThequicksoverthelazydoghuqTkrPxBLWjpDfmvNaRldoeg.hasKOiVbnZIoaabcdeijklmnoThis", true)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "antidisestablishmentasriani", false)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "primxyrlophe.", true)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "hithaaMsYJFEtWsgcehuqTkrPxBLWjpDfmvNaprime.pqrstusvwxxyloppistyzRlKbOiVbnZIoaiii", false)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "tthata", false)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "xyzzoooabcidefghijklmnoThisoorgst", false)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "pr.i.y", false)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "This secntence hasm a length that is nthaaMsYJFEtsgcehuqTkrPhiMiMcVjfrhWxjthatmnwEyLtfxBLWjpDfmvNaRlKbOiVbnZIdogO.establistabcdefgspre.tuvwxyzhmeintarianioaot prime.", false)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "ppmpep.", true)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "MsYJFEtsgcmvNaRlKxylopistOiVebnZIoa", false)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "primxyThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsoverthelazydogThequickbrownfoxjumpsovThequickbrownfoxjumpsoverthelazydogThequiThislopyii", false)
    puts "ok 976 HEP_OK_TOKEN"
  end
end
