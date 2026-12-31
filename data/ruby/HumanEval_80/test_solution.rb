require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, expected)
    got = happy?(s)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "a", false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "aa", false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "abcd", true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "aabb", false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "adb", true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "xyy", false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "iopaxpoi", true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "iopaxioi", false)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "xyz", true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "tim", true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "abcabc", true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "bjmpzkfak", true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "cadbfe", true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "agbebf", false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, " this is a comment", false)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "yyyyy", false)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "xycxyz", true)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "bacbacb", true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "xy", false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "xxy", false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "baacbacb", false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "bjmzpzkfak", false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "xxyzycxyz", false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "bacacbacb", false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "tibacacbacbm", false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "bagbebf", false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "tibaagbebfcacbacbmm", false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "baaacbacb", false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, " this is bacbacba comment", false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "abbaacbacbcabc", false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "abbaacbaccbcabc", false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, " this is bacbacba commenst", false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "baacbacbkfak", false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "xx", false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, " this is aao comment", false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, " this is bat", true)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, " this is baacbacbbat", false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "x", false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "agbbebf", false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, " thiis is hbat", false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "abbaacbaccb", false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, " thiis is hb", false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, " this is baaacbacbbat", false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, " this is baaacbaicbbat", false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "cabcabc", true)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "XX", false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, " this is bacbacba coxxmmenst", false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, " this is bacbacba comnnt", false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "xxbacbacbx", false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "bjmzpzfak", false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "yxycxyz", false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "baacbacbbRxtTUe", false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "baacbabbaacbaccbcabcacbbyxycxyzRxtTUe", false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "agbebfx", false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "aab this is bacbacba coxxmmenstcabc", false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "bjmpzkafak", false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "baacbagbebfxk", false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, " this is bacbacba commbenst", false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, " thiabcabcs is baaacbaicbbat", false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "bjmzpzkf", false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, " this is b abat", false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, " this xxis baaacbaicbbatXXX", false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "zxyxcxyz", false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, " thish is b abat", false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "aebfx", true)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "acbbaacbaccb", false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "", false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, " thish i s b abat", false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, " this is bcba comment", false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "yyyyyy", false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, " this i bacbacba comme", false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, " this is hb", true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "xxxx", false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, " t his   thish i s b abatis bat", false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "bjmzf", true)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "gabgbbebf", false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "bjmzpzkfamk", false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, " thiibaacbacbkfaks is hbat", false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, " this  i bacbacba comme", false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "zbjmzpzfak", false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "PQko", true)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "baacbacbbRxbtTUe", false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "baUe", true)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, " this ics bacbacba comnnt", false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, " t his   thish i  s b abatis bat", false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, " this is bacst", true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "bRxtTU this is baaacbaicbbate", false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "abbRxtTU this is baaacbaicbbatebaabcbaccb", false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "bjm this ics bacbacba comnntzkf", false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, " this is bcba commentt", false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "PQkaebfxo", true)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, " tat", false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, " thish i sb abat", false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "baacbagbbebfxk", false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "cadbbjmzffe", false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, " this isPQkaebfxo bacbacba comnnt", false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, " thiagbebfsh i sb abat", false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "caaaabcaabc", false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "tiba t his   thish i s b abatis batcacbacbm", false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "abbaacbaccbbcabc", false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "baUee", false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, " this  i ba t is baacbacbbatcbacba comme", false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "xxx", false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "yxycxyzxxy", false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "abababababababababababababababababababababababab", false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "aaddbbccddeeaabbccddee", false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", true)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "aaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "abcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcab", true)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb", true)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "112233445566778899001122334455667788990011223344556677889900", false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "abcccaaabbddeefff", false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg", true)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "11223344556677556677889900", false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd", false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddc", false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "aadadbbccddeeaabbccddee", false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababddd", false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "aaccccddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddc", false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "aaccccddddadaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "abcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "abcab", true)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "abcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "112233445566775565677889900", false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "aabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "aaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddc", false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvb", true)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "abcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvb", true)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "aabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab65677889900", false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "abcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefg", false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee", false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddc", false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "abcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "aabcab", false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "aaaaabbbbccccdeeeddddccccbbbbaaacaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "aabcabcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "abcabcabcabcabcabcabcabcabcabcabcabc11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab65677889900abcabcabcabcab", false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddc", false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "DJjGkGk", false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddc", false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcadcabcabcabeedddc", false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee", false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "aaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvb", false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "abcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabcabcabcabb", false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "aaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabb", false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd", false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee", false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "112283344556677556677889900", false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "11223344556abcabcabcabcabcabcabcdabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "311223344556abcabb65677889900", false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddcccckaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaababbbccccddddeedddc", false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "aaaaabbbbccccdbcabcabcabcabcabcabeedddc", false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "aabcabcabcabcabcabcabcacbcabcabcabcabcabcabcab", false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccca", false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "1122334455667075565677889900", false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "qwertyuiopasdfghjklzxcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb", false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab", false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "112233445356abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd", false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbcabcabeedddc", false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "aaaaabbbbccccddddaaaaababababddd", false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddc", false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcabcabcabcabcabcabcadcabcabcabeedddc", false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbcccacdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "aaaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcababababddd", false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcab", false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "qwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaeeabcdabcabcabcabcabcabcabcabcabcabcabcabcabccabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "abcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabbcabcabcabb", false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabca11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900bcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcababcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "1122334455667755656777889900", false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "aaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "aaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababddddd", false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "abcdeffghijklmnopqrstuvwxyzabcdopqrstuvwxyz", false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "abcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbbcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabc", false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee", false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "aaaaabbdbbccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab", false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb", false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "abaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcbbbbccccdeeeddddccccbbbbaaaaeeeedddc", false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbcccbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb", false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "abcbcabcabcabcabcabcabcababcccaaabbddeefffcabcabcabcabcabcab", false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "11223344577889900", false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "aaaaabbbbccccdbcabcabcabcabbcabcabeedddc", false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddccabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "11223344", false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "abcabcabcabcabbcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "abababababababababababababababababababababababaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcaaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccddddabcabcabcabeedddcab", false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "112233445356abcabcabcaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "abcdefghijklmnopqrstuvnwxyzabcdehijklmnopqrstuvwxyz", true)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvb", false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "aabcabccabcabbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "aabcabcabcabcabcabcabcacbcabcabcabcabcabca", false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "abcabcabcabcabcabcabcabcabcabcabcabc1122334455b6abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab65677889900abcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcab", false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcbabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababababababababababababababcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabababababababddd", false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaeaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbcccabcabcabcabeedddc", false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "abcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaaabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "3112233aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44556abcabb65677889900", false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "aabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcdabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccabcabcabcabcabcacbcabcabcabcabcabcabcab", false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "abcabcabcaaaaaabbbbccccdaeeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "aaaaabbbbccccdeeeddddcccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbcccabcabcabcabeedddc", false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "aaaaabbbbccccdeeaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "aaaaabbbbccccdeee112233445356abcabcabcaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900ddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcab", false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "1122334455667775565677889900", false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "1122334455667755667788990", false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "aabcabcacabcabbcabcabcbcabcabcabcabcab", false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcacbcababcab", false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcab", false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "aaaaabbbbccccddddaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaababcababbbbccccabababababababababababababababababaebababababababddd", false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabecabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcdddccccbbbbaaaaeeeedddccccaajZtrAVBJedddcccca", false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaacaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "abcabb", false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvb", false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "qaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcdddccccbbbbaaaaeeeedddccccaajZtrAVBJedddccccawertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvb", false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "abcdefghijklmnopqrstuvwxyrzabcdefghijklmnopqrstuvwxyz", true)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabecabcab", false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "11223344557667755656777889900", false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "11223344556abcabcabcabcabaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee", false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "abcbcabcabcabcabcabcabcabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab", false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "aadadbbccddeaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcbabcabcabcabcabcabcabcabcabbcabcabcabeaabcbcabcabcabcabcabcabcabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabcddee", false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "aaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcaaabbbbccccdbcabcabcabcabcabcabeedddc", false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvb", false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaacabcababcab", false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "11223634455667075565677889900", false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddd", false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "abcabcabcabcabbcabcabcabcadbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "abcdefgabcdefgcdefgabcdefgabcdefgcdeqwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefg", false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "aaaaabbbdddccccaaeeeedddccccaaaaaabbbbccccdeeeddddccccbbbbaaacaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcccccaaeeeedddcccca", false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "abcdefghijklmnopqrstuvwxyrzabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddcdefghijklmnopqrstuvwxyz", false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "aaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbabbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabbbbbccccdbcabcabcabcabcabcabeedddc", false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcababcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "aaaaabbbbccccdeeeddddccccbbbbaaaaeea112233445566775565677889900bcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddc", false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "abcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabbcabcabcabb", false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "11211223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900", false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344", false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab", false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "aabcabccabcabbcabcabcababa11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabacabcabcabbcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "1aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab656aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd77889900aad4dbbccddeeaabbccddee1223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "aaaaabbbbccccdbcabcabcabcabcabcabeeddaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabdc", false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddc", false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "aaaaabbbbccccdeeededddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "aaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabc1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344abcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcaaabbbbccccdbcabcabcabcabcabcabeedddc", false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "aaaaabbbbccccdee45566775565677889900ccabcabcabeedddc", false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeabcdabcabcabcabcabcabcabcabcabcabcabcabcabccabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "aaaaabbbdddccccaaeeeedddccccaabcabcabcababcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccca", false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc6677889900", false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvb", false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "aaaaabbbbccccdeeededddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbeaaaaabbbbccccddddaaaacbbbbccdccddddaaaabbbbccccdddddddccccaaeeeedddcccca", false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "aaaaabbbbccccdeeeddddcccacbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddc", false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeaeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaaccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddccabcabeedddc", false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbbaaaaeeeedddccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "kgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcaboNtlLNR", false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcacbcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccaaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccddddcaaeeeedddccccalzxcvb", false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "112233445356abcabcabcaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaabaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvb", false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcedddcccca", false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "abcbcabcabcabcabcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababaababababababababdddcabcabcabbcabcabcabb", false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "aaaaaaabbbbccccbdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabc1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344abcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcaaabbbbccccdbcabcabcabcabcabcabeedddc", false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "abcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefg", false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcdefghijklmnopqrstuhijklmnopqrstuvwxyz", false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "1121122334qwertyuiopasdfghjklzxcvbnmqwertyabacabuiopasdfghjklzxcvb4556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900", false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "3112233aaccckgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcaboNtlLNRbcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44556abcabb65677889900", false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "112237344557667755656777889900", false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcacbcabcabcabcabcabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "nOyfaZf", true)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "112233445356abcabcabcaaaaabbbbcbcccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "aaaaabbbbccceeeedddcccca", false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabeccccddddaaaabbbbccdccddddaaaabbbbccccdddd", false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "aaaaabbbbccccdeeeddddcccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddcccaaeeeedddccccabcabcabbcabcabcababcab", false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccdaabcabdeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvb", false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "aaqwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcababababddd", false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccaaaaabbbbccccdbcabcabcabcabcabcabeedddcdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb89900", false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedddc", false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccdddbdcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc6677889900", false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccc11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccdddbdcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc6677889900cddddeedddc", false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "aabcabcabcabbcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabc112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdafghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccbaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb89900b", false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabaeeeedddccccaaeeeedddccccaabcabbcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "abcbcabcabcabcabcabcabcabcabcabcabcaabcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaaabcabcabcabcabcabcabcabcabcabcabbcabcabcabbcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "aaaaabbbbccccdeeedaaaaabbbbccccdbcabcabcabcabcabcabeedddcdddccccbbbbaaaaeeabcabcabcabcabcabcabcababcabcabcabcabbcabcabcabcadbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab5566775565677889900cabcabcabcabeedddc", false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeceedddccccaaeeeedddcccca", false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "aaqwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbaaabbbbdccccddddaaaaaaaaaabbbabababddd", false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "aabcabcabcabcabcabcbabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "ab", false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddcccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababaaaaabbbbccccdbcabcabcabcabbcabcabeedddccabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "112233445qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb56677556677889900", false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "aaaaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbccccbbbbaaaaaaaaaabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "aaccccdabcabcaabcccaaabbddeefffcbcabcaabcabcabcabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccc112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbcocccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb89900cddddaaaababbbccccddddeedddc", false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "aaccccdabcabcaabcccaaabbddeefffcbcabcaabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddccabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "aaaaabbbdddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccdddbdcababcabcabcabcabcabcabcabcabcaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddcabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcab", false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabaeeeedabcdefghijklmnopqrstuvwxyrzabcdefghijklmnopqrstuvwxyzddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcaaaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddc", false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "aaaaabbbbccccdbcabcacabcabcabcabcabcabcabcabcabcabcabcabcabcabdc", false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedaddc", false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeedabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcdddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab", false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "abab", false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "3112233445900", false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "11223634455qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb667075565677889900", false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "3112233aaccckgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddcccddddaaaabbbbccccddddaabbcabcaboNtlLNRbcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44556abcabb65677889900", false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "aaaaabbbbccccdbcabcabcabcabcabcaabeedddc", false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "aaaaacbbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd", false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "11223634455qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnm9900", false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbcccddeeaabbccddee", false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "jZtrAVBJ", true)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "abcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababaababababababababdddcabcabcabbcabcabcabb", false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasvdfghjklzxcvb", false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "jDJjGkGk", false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "abcbcabcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcbabcabcabeedddcabcabbcabcabcabcabcabcabcabcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbababababababababababababababababababddd", false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbca1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900bcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcab", false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddc4cccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddc", false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbeccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "112233445356abcabcabcaaaaabbbbcbcccdeeeddddcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcaabcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefgbcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcaccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcaabcabcabcbabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabccabeedddc", false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "aaaaaabbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcabdddcccqwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbbbbaaaaeeeedddc", false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccd1122334455667775565677889900dddaaaabbbabcbcabcabcabcabcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccdddcdaaaabbbbccccababababababababababababababababaababababababababdddcabcabcabbcabcabcabbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcbcabeedddc", false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "abcbcabcabcabcabcabcabcacabcab", false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "abcdeffghijklmnpqrstuvwxyzabcdopqrstuvwxyz", false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccaccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb", false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaacbbbbccccdeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabddccccbbbbaaaaaaaabbbaaaaabbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "qwerty1121122334455667755656778abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca89900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasvdfghjklzxcvb", false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd", false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddcaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "aaaaabbbbccccdeeeddddccccecdbbbbaaaaeeabcabcabcabcabcabcabcacbcabcabcabcaaaaabbbbcccabcabcabcabeedddc", false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "aaaaacbbbbccccddddaaaabbbbccdccddddaaaaabbbbccccdddd", false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcabbcabcabcababcabaeeeedddccccaaeeeedddccccaabcabbcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "qwertyuiopasdfghjklzxcvbnmwertlyuiopasdfghjkldzxcvb", true)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabujiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabababababababababababababababababddd", false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbabbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dca1babcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedaddccabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "112223344556677556677889900", false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "aaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "1aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaaeeeedddccccacabcabcabcabbcabcabcab656aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd77889900aad4dbbccddeeaabbccddee1223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcaabcabcabcabbcabcabcab", false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbdddccccalzxcvb", false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddbaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "abcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwvertyuiopasdfghjklzxcvbfgabcdefg", false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "abcdeffghijklmnpqrstuvwxyabcdeffghijklmnopqrstuvwxyzabcdopqrstuvwxyzzabcdopqrstuvwxyz", false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "qwertyuiopasdfghjklzxcvbnmwaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcabertlyuiopasdfghjkldzxcvb", false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "1121122334qwertyuiopasdfghjklzxcvbnmqwertyabacabuiopasdfghjklzxcvb4556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900", false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccdaba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb", false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzzxcvb", false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcaaaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddc", false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "pIyuFerT", true)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "aaaaabbbbccccdbcabcacabcabcabcaaaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcababcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabcabcabcabcabcabcabcabcabdc", false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "abcabcabcabcabcabcabcabcabcabcabcabcabcabbcacbcabcab", false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvbaaaaaaaabbbbcccab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddd", false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "abcabcabcabcabcabcabcabccabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcacbcabcabcabcabcabcaabcabcabcabcabcabcabeedddc", false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "abcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccddddaaaabbbbccccabababababababcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabababababababababababaababababababababdddcabcabcabbcabcabcabb", false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "aaqwerty11223344556677556s5677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcababababddd", false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "abcbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaababbbccccddddeedddcabcabcaaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabujiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabababababababababababababababababdddbcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabcabcabcabb", false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "rPlIP", true)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcaaabcabcabcabcabcabcbabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddc", false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbeccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcabNuqZCZBVKR", false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabbcabcabcabcabcabcabcabcabcabeecabcab", false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "abcabcabcaaaaaabbbbccccdaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbcabcabeedddcaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "aabcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcccaaabbddeefff", false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababaaaaabbbbccccdddccccaabababababababababababababababababddd", false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "abcdefghijklmnopqrstuvwxyzabcde", true)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "aabcabb", false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddkeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "1122aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab4556677556677889900", false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "abcabcabcabcabbcabcabcabcadbcabcabcabccaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "11223344556abcabcabcabcabaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabccabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee", false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababababababababababababababababababa11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccddddababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "aaaaabbbbccccddddaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddababababababababababababababaebababababababddd", false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaacbbbbccccdeeedcdabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabddccccbbbbaaaaaaaabbbaaaaabbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "aaaaabbbbccccdadeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdebeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "abcabcabcabcabbcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcadcabcabcabeedddcddabbcabcab", false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "aaaaabbbbccccdeeeddcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcacabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "3112233aaccckgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcaboNtlLNRbcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44551122334455667755656778899006abcabb65677889900", false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbeccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4d11223634455667075565677889900bbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcabNuqZCZBVKR", false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabceeeedddccccalzxcvb89900", false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "aaaaabbbbccccddddaaaaababababdd", false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeabcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababaaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccddddabababababababababababababababababababababdddcabcabcabcabcabcabbedddcaaeeababcabcabcabcabcabeedaddc", false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "aaaaabbbbccccddddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababaababababababababababababababababababababdddddaaaaababababdd", false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "aaaaabbbbccccdeeeddddcccccdeeeddddccccaeeeedddcccca", false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccde1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccaaaaabbbbccccdbcabcabcabcabcabcabeedddcdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900eedddadccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcababcabcabeedddc", false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcccaaabbddeefffabcdefgaaabbddeefffbcabcaabcabbcabcabcabcabcabcabcabcabcabeecabcab", false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "aaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcacbcabcabcabcabcabcabcab", false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "QlLJztg", true)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzzxcvb", false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertbabcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcababcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaopasdfghjklzxcvblzxcvbedddccccalzxcvb", false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "lblEKueCZq", false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccddddaaaaababababdddedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd", false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "112233445566778899001122334455667780011223344556677889900", false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "aaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcacbcabcabcabcabcabcabcab", false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabbcab", false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "11211223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddcccaaeeeedddccccabcabcabbcabcabcababcab5677889900aad4dbbccddeeaabbccddee67075565677889900", false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbb6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "aaccaaaaabbbdddccccaaeeeedddccccaabcabcabcababcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccaccddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "511223344556677556586777889900", false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "abcdefghijklmde", true)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "aaaaabbbbccccdeeeddddccaaadadbbccddaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabb", false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "abcabcabcabcabcabcabcabcaddbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabbeedddc", false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "aaaaabbbbccaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcccdeeeddddccccbbbbaaaaeea112233445566775565677889900bcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddc", false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "aaabbbbccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "IrPlIP", true)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "aabcabcabcabcabcabcbabcabcabcabcabcabcabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcab", false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddcccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababaaaaabbbbccccdbcabcabcabcabbcabcabeedddccabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeedddbdccccbbbaaaaabbbdddccccaaeeeedddccccaabcabcabcababcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccabaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb", false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "aaaaabbbbccccdeeeddddccccbbbbqwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcab", false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "aaaaabbbbccccdeeeddddccaaaaabbbbccccdeeeddddccaaadadbbccddaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcabcabcabcabcabcabcadcabcabcabeedddc", false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "FeQYRFWWU", false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "aabcabccabcabbcabcabcababa11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeedddbbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "ab112233445qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb56677556677889900ccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "112233abababababababababababababababababababababababaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddbcabcabcabeedddcab4577889900", false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab112423344556abcabcccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcabNuqZCZBVKR", false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedcabcabcab65677889900", false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcaabcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefgbcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcaccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcacbcababcab", false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "abcabcaaaaaabbbbccccdeeeddddccaaadadbbabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcccddeeaaabcabcabcaaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccddddbcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "aaaaabbbbccccdeeeddddcccccdeeeddddccccbbbbaaaaeeeedddcccdca", false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcababcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcaaaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddcbcabcabcabcabcabcabcab", false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "abcbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaababbbccccddddeedddcabcabcaaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabaaaaeeeedddccccaabcabcabb", false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "aaaaabbbbccccdbcabcacabcabcabcaaaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566bbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabcabcabcabcabcabcabcabcabdc", false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "11211223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbcaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900", false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "aaccccdabcabcaabcccaaabbddeefffcbcabcaabcabcabcabccabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "FeQYRFWWaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcaabcabcabcabbcabcabcabU", false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcnOyfaZfabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "aaaaabbbdddccccaaeeeedddccccaaaaaabbbbccccdeeeddddccccbbbbaaacaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcccccarPlIPaeeeedddcccca", false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabaabcabcabcabcabcabcabcacbcabcabcabcabcabcacabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaabcdeffghijklmnpqrstuvwxyzabcdopqrstuvwxyzaeeeedddccccaklzxcvb", false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddcccccccalzxcvb", false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddd", false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabc11223344556abcabcabcabcabaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabccabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvb", false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccdbdddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccdbdddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbabcdefghijklmnopqrstuvnwxyzabcdehijklmnopqrstuvwxyzbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabctabeedddcabcabcabcabcabcabeedddc", false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "aaaacabbbbccccdbcabcabcabcabcabcaabeedddc", false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcaeeddddccccbbbbaaaaaaaabbbaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "Ia", false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcedddccccaccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedadqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbdddccccalzxcvbdc", false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "abcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbwnmqwertyuiopasdfghjklzxcvbfgabcdefg", false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcedddccccaccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedadqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabbcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbdddccccalzxcvbdc", false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "aaaaacbbbbccccddddaaaabbcbbccdccddddaaaaabbbbccccdddd", false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcabaabbccddee", false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "112233445356abcabcabcaaaaabbbbcbcccdeeeddddcaaaaabbbbccccbdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900", false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcbabcabcaaaaacbbbbccccddddaaaabbbbccdccddddaaaaabbbbccccddddabcabcabcabcabcabeedddc", false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "abcdeffghijklmnopqrstuvwxababxyz", false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "aaaaabbbbccccdeeeddddcaaaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcababababdddcccbbbbaaaaeeabcabcabcabcabcabcabcabcabcbabcabcabcabcabcabcabcabeedddc", false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "abcabcaabccabcdefgabcddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabecabcab", false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "FeQYRFWWaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmbcabcabcaabcabcabcabbcabcabcabU", false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "aabcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddccbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaabcabcabcabcabcabcabcabcaddbcabcabcabcaacceedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcccaaabbddeefff", false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "abcabcabcabcabcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab", false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabca11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabc6abcabcabcabeedddc", false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaacaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbca1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900bcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcab889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "1abababababababababababababababababababababababaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcaaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccddddabcabcabcabeedddcab12237344557667755656777889900", false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "1aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab656aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd77889900aad4dbbccddeeaabbccddee1223344qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900", false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "puFerT", true)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "abcabcabcabcabbcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcaabcdefgabcdefgcdefga7889900uiopasdfghjcklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefgbcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcaccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcacbcababcabaaabbbbccccddaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcadcabcabcabeedddcddabbcabcab", false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccde1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccaaaaabbbbccccdbcabcabcabcabcabcabeedddcdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900eedaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcddadccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcababcabcabeedddc", false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbb6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddcdd900", false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "abcabcabcaaaaaabcbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccabcabcabcabccabcab", false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabadbcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab", false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "FeQYRFWWaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcaabcabcabcabbcabcabcabU", false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "djZtrAaaccccddddadaaabbbbccccddddaaaabbbbccccddddVBJ", false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbeaaaaabbbbccccdddddaaaacbbbbccdccddddaaaabbbbccccdddddddccccaaeeeedddcccca", false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "aabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcdabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaqwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzzxcvbcabcabcabcacbcabcabcabcabcabcabcab", false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaacabcababcabccccdeeeddddccadddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb", false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "112233444", false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "112233445qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65h677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb56677556677889900", false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "Iabcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabcabcabcabb", false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "aabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcdabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeaeedddccccaaeeeedddcccabcabcabcabcabcacbcabcabcabcabcabcabcab", false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "aabcabcabcabcabcabcbabcabcabcaaaaaabbbbccccdaeeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcababcabcabcabcabcabcabcabcabcabcab", false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "lblqEKueCZq", false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabecabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabbcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "qaaaaabbbbccccdeeedddaaaaabbbbccccddddaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaababcababbbbccccabababababababababababababababababaebababababeababddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcdddccccbbbbaaaaeeeedddccccaajZtrAVBJedddccccawertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvb", false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "abcbcabcabcabcabcabcabcabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcbbbbaaaaeeeedddccccaaeeeabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabedddccccabcabcabbcabcabcababcab", false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabecabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccaaaaacbbbbccccddddaaaabbbbccdccddddaaaaabbbbccccddddbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca", false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "zYKVb", true)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcaabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab", false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "Iabcbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaacbbbbccccdeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabddccccbbbbaaaaaaaabbbaaaaabbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccabb", false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "qwertyuiopasdfghjklzdxcvbnmqwertyabcabuiopasdfghjklzxcvb", true)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "aab", false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "aaa", false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "aacaa", false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "aaabbbcccdddeeeffffgggghhhhiiiijjjjkkkkllllmmmmnnnnooooppppqqqqrrrrssssttttuuuuvvvvwwwwxxyyzzz", false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab", false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "aaddbbccddeeaabbcacddee", false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "aaaaabbbbccccddddaaaabbbbccccddddbccccdddd", false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "aaaaaabbbbccccddddaaaabbbbccccddddbccccdddd", false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "abcdefgabcdefgcdefgabcdefgagbcdefgcdefgabcdefg", false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "ababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababab", false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "aaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddd", false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "abcdefgabcdefgcdefgabcababababababababababababababababababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "aaddbbccddeeddee", false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "abcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "adddaaaabbbbccccddddbccccdddd", false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaaabbccddeebcab7889900deefff", false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "abababababbababababababababababababababababababab", false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "aaddbbccddedee", false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "abcdefgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889900", false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "abcdefgabcdefgcdefgabcababababababababababababababababababadbabababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "IN", false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb", false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000", false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "aaddbbccdddeeaabbcacddee", false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "aaaaabbbbcccacddddaaaabbbbccccddddaaaabbbbccccddddd", false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900defg", false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "aaddbbccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeaabbcacddee", false)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "aaaaaabbbbccccddddaaaabbbbcccccddddbccccdddd", false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccd", false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "abcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefefg", false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff", false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcaaaaaaabbbbccccddddaaaabbbbcccccddddbccccddddbcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "abbcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefefg", false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "aadddbbccddedede", false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "abcccaaabbdddeefff", false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "abcdefgabcdefgcdefgabcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg", false)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb", false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "abcccaaabbdqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babaababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddddbccccddddddee", false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "abababababbabababababbabababababababab", false)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "11223344556677889900112233445900", false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "aaaaaaaabbbbccccddddaaaabbbbccccddddbccccddddaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "aaaddbbccddeeaabbcacddee", false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab78abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff89900", false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "abcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "abcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbabababababababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000ababababababababababababababdecfgabcdefgcdefefg", false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babababababababababababababababababababccdeeeddddabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb", false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcab", false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "abcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefg", false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "aadddbbccddeeddee", false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "aaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccddddd", false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "1122336445566778899001122334455667788990011223344556677889900", false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "abcdefgabcdefgcdefgabcdefgdefgcdefgabcdefg", true)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "adddaaaababbbccccddddbccccdddd", false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "112233445566778899001312233445900", false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "abcabcabcabcacabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab55667abcabcabcabcabcabcabcabcabcaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddbcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "112233344556677889900112233445900", false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "aaddbbccddcdeeaabbcacddee", false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb", false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbabababababababab", false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "aaaddbbccddedee", false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "aaaaabbbbccccddddaaaabbb", false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "aaddbabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabbccddeeaabbccddee", false)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "1122336445566778899011223344556677889900", false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbabababababababab", false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "adddaaaabadbbbccccddddbccccdddd", false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "abcccaaabbd112233445566077889900112233aad3dbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "abcdefgabcdefgcdefgabcdefgdefgcdabcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcabefgabcdefg", false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "aaaaabbbbcccacddddaaaabbbbccccdadddaaaabbbbccccddddd", false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900", false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "abcdefgabcdabcccaaabbdddeefffefgcdefgabcdefgabcdefgcdababababababababababababbabababababababababgabcdefg", false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445556607788992233445566778899001eefffbcabcabcabcabcabcab", false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "11223334455667788adddaaaabbbbccccddddbccccdddd9900112233445900", false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "aaaaaaaabbbbccccddddaaaabbbbccccddddbccccddddaaabbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd", false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "qwertyuiopasdfghjklzxcvbnmqwertyugiopasdfghjklzxcvb", true)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900ab7889900defg", false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee", false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "aadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabe", false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa11223344556677889900112233445566778899b00112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb", false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "abcccaaabbd11223344556607788990abcccaaabbd112233112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccd445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "abcdefgabcdegfgcdefga1122334abcdefgabcdefgcdefgabcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg34455667abcab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900cabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900defg", false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "aaddbbccddedeae", false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "aaee", false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "112233445566077889900112233445566778899001122334455667aaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddbcabcabcabcabcabcabcabcaabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1bababaqwertyuiopasdfghjklzxcvbnmqwertyugiopasdfghjklzxcvbbababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb", false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "11223364455667788990011223344556677889900112233445566778", false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbababababab", false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg", false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "aaaaabbbbccccdabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabdddaaaabbbbccccddddbccccdddd", false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "aaddbbccddeeaababccddee", false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbababababcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcabababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "abcabcabcbabcabcabcabcabcabcabcabcababcabcabcabcab", false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "aaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbb", false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "aadddbbccddeedede", false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "abaadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabecdefgabcdefgcdefgabcdefgddefgabcdefg", false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "aaaddbbccddeeaabbcaabcccaaabbdddeefffcddee", false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbcrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg", false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "aaddbbccddeeaabbccdde", false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "abcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab", false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "aadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd11223qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb3445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabe", false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "aaddbbccdddabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcabeeaabbcacddee", false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "aaddbbccddeabbccddee", false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa", false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000", false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "qwertyuiopasdefghjklzxcvbnmqwertyuiopasdfghjklzxcvb", true)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889900", false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "qwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "o", false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "11223364455667788990011223344556677889900191223344556677889900", false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1bababaqwertyuiopasdfghjklzxcvbnmqwertyugiopasdfghjklz112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900xcvbbabababababababaqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvbbababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb", false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabacabcabcabaaddbb1ccddeeaabbccddeebcab7889900defg", false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee", false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "abcccaaa11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bbddeefff", false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaabbbbccccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbcaaaddbbccddedeecddeeaabbccddeebcab7889900deefffa", false)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "11223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee556677233445900", false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "ZXocn", true)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "aaaddbbccddeddee", false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "aaaddbbcdee", false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "oqwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "11223364455667788990011202334455667788990019122334455667788990", false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "aabaaabbbbcccbcddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "abcdefgabcdegfgcdefga113223344556677889900112233445566778899001122334455667abcabcabcabc7abcabcabcabacabcabcabaaddbb1ccddeeaabbccddeebcab7889900defg", false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "aabaaabbbbcccbcdbbccccddddaaaabbbbccccdddd", false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "abab11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababababab", false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "aaddbabababababbabababababbababababababababddee", false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445aaee566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb", false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "nbGgbXWEZ", true)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq", false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "abcdefghijkplabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvabcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzwxyzabcdefghijklmnopqrstuvwxyz5667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000deefffdefgcdefgabcdefg23344556677889900", false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdefg", false)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889900abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "abcccaaabbd11223344556607788990abcccaaabbbccddeebcab7889900deefff", false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcabcccaaabbd11223344556607d7889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdefg", false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "ababa112233445566778899001122334abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefg4556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababab", false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbababababababababababbabababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "aadddbbccddededde", false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "11223cabcabcabaaddb11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900", false)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "aaaaabbbbccccdeeeddddccccbbabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbabababababccca", false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababaubabababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "abababababbabababababbababababababababdd", false)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "1111223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900", false)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "abocccaaabbdddeefff", false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "abcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcab", false)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "nbGgbXWEqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvbZ", false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbdabcccaaabbd11223344556607788990abcccaaabbd112233112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccd445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdeeffftuvwxyz", false)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "abbcdefgabcdefgcdefgabcabaawbcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzfgabcdefgcdefefg", false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "aaaaaabbbbccccddddaaaabbdbbcccccddddbccccdddd", false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "aaaaabbbbccccddddaaaaadbbbbccccddddbccccdddd", false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "abababdababbabababababbababababababababdd", false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "abcoqwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvbabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "aadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd11223qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklz112233445566778899001122334455667788990011223344556677889900xcvb3445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabe", false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "abcdefgabcdefgcdefgabcabaabcdefghiabcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgcjklmnopqr0stuvwxyzabcdefghijklmnopqrstuvwxyzbabababababababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000ababababababababababababababdecfgabcdefgcdefefg", false)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "11112233447aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900", false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "112233164455667788990011223344556677889900112233443556677889900", false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababcabcabcabcacabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab55667abcabcabcabcabcabcabcabcabcaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddbcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcababababababababababaubabababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "aaddb112233164455667788990011223344556677889900112233443556677889900bccdddeeaabbcacddee", false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "abababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccdabbababababababababababababababababababab", false)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "aaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeebcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "adddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddddbccccdddd", false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "aabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "aaaaabbbbccccddddaaaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaabbbbccccdddddbccccdddd", false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "abcccaaabbdefff", false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "abababdababbabababababbababababababaINbabdd", false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "aaaaaaaabbbbccccddddaaaabbbbccccddddbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd", false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "qwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasdfghjklzxcvbjklzxcvb", false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab11223364455667788990011223344556677889900191223344556677889900cabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "11223cabcabcabaaddb1122334455667788990011223d3445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900", false)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "112233abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000", false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "aaaaaaaabbbbcceccddddaaaabbbbccccddddbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd", false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "abababab112233445566077889900112233445566778899001c122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccdabbababababababababababababababababababab", false)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabc8abcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa", false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "adddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccdddd", false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa11223344556677889900112233445566778899b00112a2334455667abcabcabcabcabababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb", false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "aaaaabbbbccccddddaaaababbbccccddddaaaabbbbccccddddd", false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcab3cabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "aaddbbccddeadeae", false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq", false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "abcdefghijkplabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaa112233445566778899001312233445900bddeeffftuvwxyz", false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "abcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbabababagbababababababababababababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababdababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "aaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcab3cabcabcabcabcabcabcabcabaad11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900dbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbb", false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "aaaaabbbaaddbbccddeeaabbccddebccccddddaaaabbb", false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "f", false)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "abababdababbabababababaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccabababababababababdd", false)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "LJzRm", true)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "abcabcabcabcabcabc85abcabcabcabcaabcccaaabbd11abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbabababababababab22334455660778899001122233445566778899001eefffbcabcabcabcabcabcab", false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "aaaaaaaabaadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabecdefgabcdefgcdefgabcdefgddefgabcdefgabbbbcceccddddaaaabbbbccccddddbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd", false)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "qwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvb", false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccdddda4aaabbbbccccddddaaaabbbbccccddddq", false)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "aadddbbccdoqwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvbdeedede", false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "1122334455ab7889900", false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab788990qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb0", false)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "abcdefghijklmnopqrstuvywxyzabcdefghijklmnopqrstuvwxyz", true)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "abcccabaabbdefff", false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabca11223364455667788990011223344556677889900112233445566778baaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab0", false)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "aaaaaaaabaadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabecdefgabcdefgcdefgabcdefgddefgabcdefgabbbbcceccddddaaaabbbbccccdddabcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcabdbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd", false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabca1b", false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "abcccaaabbd112233445566077889900112233aad3dbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab78899112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000efff", false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "aaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccddddd", false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddeeaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff", false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "ByjXXpGj", false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "abcaaaddbbccddeddeecabcaabcccaaabbd11223344556607788990011223344556677889900112233445566b7abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "aaaaabbbaaddbbadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbb", false)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "abcdefgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg", false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "aaaaabbbbcccacddd", false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "adabcdefgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefgddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccdddd", false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "abcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcabababababbabababababababababababababababababababab", false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "abcccaaabbd112233aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa445566077889900112233aaddbbccddeebcab7889900deefff", false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "abcdefgabcde11223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee556677233445900fgcdefgabcdefegagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "112233445566778899001122334145900", false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "aaaaabbbbcccacddddaaaabbbbcccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabaaaabbbbccccddddd", false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "112233344556677889900112233445900aaaaaabbbbccccddddaabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbdbbcccccddddbccccdddd", false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd11223344556607788990011223344556677889900112233445566", false)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "1122aaaaabbbaaddbbadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbb3cabcabcabaaddb11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900", false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbcc6ccddddaaaabbbbccccddddaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababab11223344556677889900112233445900babab", false)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "NIN", false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababacababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccdddda4aaabbbbccccddddaaaabbbbccccddddq", false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "22334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "abcabcabcabbcabcabcabcabcabccabcabaaddbbeccddeeaabbccddeebcab", false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabaaddbbccddedeaefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "adddaaaabadbbbccccabcccaaabbddeefffddddbccccdddd", false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccdddcdbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee", false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "DsrQgZMOa", true)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "abbcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdeg", false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "aaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgzrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccddddd", false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrnbGgbXWEqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvbZstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg", false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcaaaaabbbaaddbbadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbbabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "abcccaaabbcddeefff", false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "abocccaaabbdd11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "oqwertyuiopasdfaaaddbbccddeeaabbcaabcccacaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvb", false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "112233abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg4455660778899001abcccaaabbddeefff12233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000", false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabaaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffacabcabcabc9900deefffccccddddddee", false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "aaaaabbbbccccddddaaaaaaaabbbbabababababababababababaddd", false)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddeeaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff", false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112aaaaabbbbcccacddddaaaabbbbccccdadddaaaabbbbccccddddd233445556607788992233445566778899001eefffbcabcabcabcabcabcab", false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbababababcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcambcabababababababababababababababababdefgcbcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcaaddbbccddedeaeabcabaaddbbccddeeaab7bccd", false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "abcdefgabcdefgcdefgabcabaabcdefghuvwxyzabcdefghijklmnopqrstuvwxyzbababababcabcabcabcacabcabcabcabcacbcabc8abcqwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasdfghjklzxcvbjklzxcvbababaubabababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "abcdeqwertyuiopasdfghjklzxcvbnmqaaaaabbbbcccacddddaaaabbbbccccddddaaaabbbbccccdddddweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvbfgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg", false)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "acaddbbccdddeeaabbcacddee", false)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "qwertyuiopasdfghljklzxcvbnmqgwertyugiovb", true)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "VXtSHThz", true)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaaaddbbccddeeaabbcacddeecddeebcab7889900deefff", false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "abcabcabcabcabcabcabcabcabcaabbccddeebcab", false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "aaaaabbbbccccddddaaaabbbbccccddd", false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "112233644556677889900112233445566778899050112233445568", false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "11223364455667788990011223344555667788990011223344556677889900", false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "aaaaabbbbccccdeeeddddccccbbabcccaaabcbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa", false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "ababa1122334455667788990011223344556677889900112aabcdefgabcdegfgcdefga113223344556677889900112233445566778899001122334455667abcabcabcabc7abcabcabcabacabcabcabaaddbb1ccddeeaabbccddeebcab7889900defg2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababab", false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "abcccaaa11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccdcdeeaabbccddeebcab7889900bbddeefff", false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "abcdefgabcdegfgcdefga113223344556677889900112233445566778899001122334455667abcabcabcabc27abcabcabcabacabcabcabaaddbb1ccddeeaacddeebcab7889900defg", false)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "aaddbbccddee55667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee", false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "abcdefgabcdefgcdefgabaaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbbcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "abaadaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddbbcacddeecccaaabbddeefff", false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeeabcccaaabbddeefffbcab7889900bababababababababababababababbabababababababccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccd0112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff", false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "aaaaabbbbccccdeaaaaabbbbccaaeeccddddaaaaaaaabbbbabababababababababababadddeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababbabababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "LJz", true)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvabcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaaabbccddeebcab7889900deefffabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzwxyzabcdefghijklmnopqrstuvwxyz5667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "abcccaaabbd112233aaaaabbbbccccdeeeddddccccbbabcccaaabbd1122334455669077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa445566077889900112233aaddbbccddeebcab7889900deefff", false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "aaaaabbbaaddbbadddaaabababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbb", false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "aaddbbccddcdabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababeeaabbcacddee", false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "abababababbababababababababababababaababababababab", false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "abababbababbababababababababababababababababababab", false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112aaaaabbbbcccacddddaaaabbbbccccdadddaaaabbbbccccddddd233445556607788992233445566778899001eefffbcabcabcabcabcabcabstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "qwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasabocccaaabbdd11223344556677889900112233445566778899001122334455667abcabcab4cabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdfghjklzxcvbjklzxcvb", false)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "a112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab78abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff89900addbbccddedee", false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbcabcabcabc9900deefffccccddddddee", false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "1122334455667788990011223344j5566778899001122334455667abcabcabcabcabcabcabca112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabbd112233445566077889900112233445566778899aaaddbbcdeeb001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900bcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "abcdefgabcdefgcdefgabcdefgagbcabccccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzaaaaabbbbccccdeeeddddccccbbabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbabababababcccaabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababab11223344556677889900112233445900babab", false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "abab11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab78899babababababababababababababababab", false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab11223364455667788990011223344556677889900191223344556677889900cabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmn5566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdeeffftuvwxyz", false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "abcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabb2ccddeebcab7889900deefffbcabcabcabcabcabcab", false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "mm", false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "abcdefgabcdefgcdeafgabcdefgagbcdefgcdefgabcdefg", false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "aabaaabbbbcccbcdbbccccdddabbcdefgabcdefgcdefgabcabaawbcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzfgabcdefgcdefcefgaaabbbbcccccdddd", false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbcaaaaabbbbccccdddda1111223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900aaabbbbccccddddaaaabbbbccccdddddbababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "adddaaaaaaddbbccdddabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcabeeaabbcacddeebabbbccccddddbccccdddd", false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbcaaaaabbbbccccdddda1111223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd1122334455660778899d00112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900aaabbbbccccddddaaaabbbbccccdddddbababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "aaaaabbbbccababa11223344556677889900112233344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "abcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbabababababababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcaabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddeeaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeedddaaaaabbbbccccdeeeddddccccbbabcccaaabcbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffadccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000ababababababababababababababdecfgabcdefgcdefefg", false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "11223cabcabcabaaddb11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900", false)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babababababababababababababababababababccdeeeddddabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvbccddeeaabbccddeebcab7889900ab7889900defg", false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "ZXocaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddn", false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "qwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasabocccaaabbdd11223344556677889900112233445566778899001122334455667abcabcaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabca1bb4cabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdfghjklzxcvbjklzxcvb", false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "abcccaaabbd11223344556607788990abcccaaabbbccdabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabeebcab7889900deefff", false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "a112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab78abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff899abcccaaabbd112233aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa445566077889900112233aaddbbccddeebcab7889900deefff00addbbccddedee", false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "aaaaabbbbccccdeeeddddccccbbabababababbababababfabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbabababababccca", false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bcccddeebcab7889900", false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "ZXoaaaaabbbbccccddddaaaabbbbccccddddbccccddddcaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddn", false)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbcrstuvwxyzabcdefghijklmnopqrsabcccaaabbddLJzRmeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg", false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "DsrQgZMaaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccdddddOa", false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee4556677889900abcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgbbccddeeaabbccddddeeaabbccddeebcab7889900deefff", false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "jyNwzIR", true)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdeffg", false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadcbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb", false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab112233644556677889900112233445566778899001915223344556677889900cabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bcccddeebcab7b889900", false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "abababababbabababababbababababababababcdefgabcdefgcdefgabcdefgagbcabccccaaabbddeefffdefgcdefgabcdefgab", false)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcadbcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "abcdefgabcde11223344aabbddeefffdefgcdefgabcdefg", false)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "aaddbbccdddeeddee", false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "abababababbabababababqwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvbbabababababababab", false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "aaaaabbbbccccddddaaaabbbbaccccddddaaaadbbbbccccddddd", false)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqraaaaabbbbccccddddaaaabbbbccccdddsabcccaaabbddeeffftuvwxyz", false)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "abababababbabababababababababababababab", false)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "aaddbbccddeeaabbca33445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee", false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "abcdefgabcdefgcdefgabaaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbc2cddeebcab7889900deefffbcabcabcabcabcabcabaaabbbcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556g677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb", false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "aaddb1122331644556677488990011223344556677889900112233443556677889900bccdddeeaabbcacddee", false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "aabaaabbbbabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffcccbcddddaaaabbbbccccddddaaaabbbbccccdddd", false)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "abcccaaa11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabca112233445566077889900112233445566778899001122334455667aaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddbcabcabcabcabcabcabcabcaabcabcabaaddbbccddeeaabbccddeebcab7889900bcabcabcabcabcabaaddbbccdcdeeaabbccddeebcab7889900bbddeefff", false)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "abcdefgabcdefgcdefgabcdefgagbcabcccaaaabcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcabbbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg", false)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "1122334455667788990011223344j5566778899001122334455667abcabcabcabcabcabcabca112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyaaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcab3cabcabcabcabcabcabcabcabaad11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900dbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbbzabbd112233445566077889900112233445566778899aaaddbbcdeeb001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900bcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "aaaaabbbbccccdeaaaaabbabbccaaeeccddddaaaaaaaabbbbabababababababababababadddeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "aadddbbccdeeddee", false)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "abc11223344556677889900112233445900deqwertyuiopasdfghjklzxcvbnmqaaaaabbbbcccacddddaaaabbbbccccddddaaaabbbbccccdddddweraaaaabbbbcabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffcccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvbfgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg", false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "abcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcabababababbababababababababababababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababababababababababababab", false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "cMcl", false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "aaaaaabbbbccccddddaaaabbbbcccccdddaaddbbccdddeeaabbcacddeedbccccdddd", false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "aaddbbccddeeaabbccaaeed", false)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "qwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtayugiopasdfghjklzxcvb", false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabaaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffacabcabcabcdede", false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "aaaaabbbbccababaabcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcab1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddcccca", false)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "aaaaabbbbccccdabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcaaaaaabbbbccccddddaaaabbbbcccccddddbccccdddd0deefffbcabcabcabcabcabcabdddaaaabbbbccccddddbccccdddd", false)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "ZXoaaaaabbbbccccddddaaaabbbbccccddddbccccddddcaaaaabbbaaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccdddddbccccddddaaaabbbbaccccddddaaaabbbbccccdddddn", false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "aaaaabbbbccccddddaaaaabababababababababaddd", false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "abababababbabababababbababababababababcdefgabcdefgcdefgabcdefgagbcabccccaaabbdgcdefgabcdefgab", false)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "1122334455667788990011223344556677889900112nbGgbXWEZ2334455667abcabcabcabaaaaabbbbcc6ccddddaaaabbbbccccddddaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900", false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "a112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcaaddbbccddedeaeabcabaaddbbccddeeaab7bccdaaaabbbbccccddddaaaabbb", false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "WaaddbbccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeaabbcacddeeCfbiR", false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "112233abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg4455660778899ddbbccddeeaab7bccddeebcab78899000", false)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "abcdefgabcdegfgcdefga1122334abcdefgabcdefgcdefgabcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg34455667abcab11223344556677889900112233445566778899001122334455667abcabcabcagbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900cabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900defg", false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "abcdeaaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbcabcabcabc9900deefffccccddddddeepqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababaubabababababababababdecfgabcdefgcdefgabcdefg", false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab788990qwertyuiopasdfghjklzx8cvbnmqwertyuiopasdfghabcdefgabcde11223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee556677233445900fgcdefgabcdefegagbcabcccaaabbddeefffdefgcdefgabcdefg", false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddddbccccddddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabca11223364455667788990011223344556677889900112233445566778baaddbbccddeeaabbccddeebcab7889900deefff", false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "bddd", false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "aaddbbcceeaabbcacddee", false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "aaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbddd", false)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "LJzmRLm", true)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "aabaaabbbbcccbcdbbaaaddbbccddeddeeccccddddaaaabbbbcccbcdddd", false)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab112233644544556677889900191223344556677889900cabcabcabaadbbccddeeaabbccddeebcab7889900", false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "abcccaaabbddeeffabababababbabababababababababababababababababababf", false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "abcdeaaaaabbbbc3cababa1122334qwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvb455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz", false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "aaaaabbbbcccacddddaaaabbbbcaabaaabbbbabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcajyNwzIRbcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffcccbcddddaaaabbbbccccddddaaaabbbbccccddddccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabaaaabbbbccccddddd", false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "abababababbabababababbabababababaadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddbaabaaabbbbcccbcdbbccccddddaaaabbbbccccddddababcdefgabcdefgcdefgabcdefgagbcabccccaaabbdgcdefgabcdefgab", false)
    puts "ok 948 HEP_OK_TOKEN"
  end
end
