require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, number, expected)
    got = int_to_mini_roman(number)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 19, "xix")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 152, "clii")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 251, "ccli")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 426, "cdxxvi")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 500, "d")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 1, "i")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 4, "iv")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 43, "xliii")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 90, "xc")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 94, "xciv")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 532, "dxxxii")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 900, "cm")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 994, "cmxciv")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 1000, "m")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 111, "cxi")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 888, "dccclxxxviii")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 2, "ii")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 10, "x")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 39, "xxxix")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 100, "c")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 399, "cccxcix")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 871, "dccclxxi")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 3, "iii")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 5, "v")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 37, "xxxvii")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 870, "dccclxx")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 38, "xxxviii")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 889, "dccclxxxix")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 400, "cd")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 872, "dccclxxii")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 110, "cx")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 6, "vi")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 8, "viii")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 7, "vii")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 101, "ci")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 109, "cix")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 40, "xl")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 36, "xxxvi")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 41, "xli")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 35, "xxxv")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 102, "cii")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 34, "xxxiv")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 112, "cxii")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 113, "cxiii")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 114, "cxiv")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 9, "ix")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 873, "dccclxxiii")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 874, "dccclxxiv")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 33, "xxxiii")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 891, "dcccxci")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 103, "ciii")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 42, "xlii")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 108, "cviii")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 868, "dccclxviii")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 11, "xi")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 869, "dccclxix")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 99, "xcix")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 22, "xxii")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 51, "li")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 887, "dccclxxxvii")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 52, "lii")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 890, "dcccxc")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 63, "lxiii")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 12, "xii")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 62, "lxii")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 55, "lv")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 54, "liv")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 14, "xiv")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 21, "xxi")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 45, "xlv")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 107, "cvii")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 13, "xiii")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 20, "xx")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 398, "cccxcviii")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 106, "cvi")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 98, "xcviii")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 53, "liii")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 23, "xxiii")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 115, "cxv")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 105, "cv")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 44, "xliv")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 56, "lvi")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 32, "xxxii")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 104, "civ")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 97, "xcvii")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 57, "lvii")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 892, "dcccxcii")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 31, "xxxi")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 397, "cccxcvii")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 886, "dccclxxxvi")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 875, "dccclxxv")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 64, "lxiv")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 30, "xxx")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 26, "xxvi")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 50, "l")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 96, "xcvi")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 91, "xci")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 46, "xlvi")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 867, "dccclxvii")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 885, "dccclxxxv")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 866, "dccclxvi")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 18, "xviii")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 89, "lxxxix")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 88, "lxxxviii")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 883, "dccclxxxiii")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 15, "xv")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 884, "dccclxxxiv")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 29, "xxix")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 276, "cclxxvi")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 388, "ccclxxxviii")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 877, "dccclxxvii")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 935, "cmxxxv")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 999, "cmxcix")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 864, "dccclxiv")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 923, "cmxxiii")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 603, "dciii")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 843, "dcccxliii")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 936, "cmxxxvi")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 934, "cmxxxiv")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 865, "dccclxv")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 878, "dccclxxviii")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 937, "cmxxxvii")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 389, "ccclxxxix")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 933, "cmxxxiii")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 876, "dccclxxvi")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 95, "xcv")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 932, "cmxxxii")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 998, "cmxcviii")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 924, "cmxxiv")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 997, "cmxcvii")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 938, "cmxxxviii")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 386, "ccclxxxvi")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 925, "cmxxv")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 385, "ccclxxxv")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 922, "cmxxii")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 387, "ccclxxxvii")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 602, "dcii")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 842, "dcccxlii")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 921, "cmxxi")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 275, "cclxxv")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 863, "dccclxiii")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 840, "dcccxl")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 277, "cclxxvii")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 931, "cmxxxi")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 930, "cmxxx")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 844, "dcccxliv")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 274, "cclxxiv")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 927, "cmxxvii")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 384, "ccclxxxiv")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 928, "cmxxviii")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 845, "dcccxlv")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 841, "dcccxli")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 27, "xxvii")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 996, "cmxcvi")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 926, "cmxxvi")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 28, "xxviii")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 604, "dciv")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 279, "cclxxix")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 601, "dci")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 278, "cclxxviii")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 273, "cclxxiii")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, 929, "cmxxix")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, 272, "cclxxii")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 280, "cclxxx")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 281, "cclxxxi")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, 600, "dc")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, 271, "cclxxi")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, 605, "dcv")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, 93, "xciii")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, 879, "dccclxxix")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, 24, "xxiv")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, 995, "cmxcv")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, 383, "ccclxxxiii")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, 25, "xxv")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, 839, "dcccxxxix")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, 382, "ccclxxxii")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, 606, "dcvi")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, 390, "cccxc")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, 599, "dxcix")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, 598, "dxcviii")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, 939, "cmxxxix")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, 48, "xlviii")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, 391, "cccxci")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, 78, "lxxviii")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, 392, "cccxcii")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, 992, "cmxcii")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, 79, "lxxix")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, 76, "lxxvi")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, 71, "lxxi")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, 862, "dccclxii")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, 77, "lxxvii")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, 861, "dccclxi")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, 75, "lxxv")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, 80, "lxxx")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, 993, "cmxciii")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, 70, "lxx")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, 72, "lxxii")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, 61, "lxi")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, 282, "cclxxxii")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, 81, "lxxxi")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, 69, "lxix")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, 73, "lxxiii")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, 859, "dccclix")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, 74, "lxxiv")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, 846, "dcccxlvi")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, 393, "cccxciii")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, 860, "dccclx")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, 920, "cmxx")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, 847, "dcccxlvii")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, 858, "dccclviii")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, 49, "xlix")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, 82, "lxxxii")
    puts "ok 211 HEP_OK_TOKEN"
  end
end
