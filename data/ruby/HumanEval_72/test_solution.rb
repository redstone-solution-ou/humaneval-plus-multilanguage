require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, q, w, expected)
    got = will_it_fly?(q, w)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [3, 2, 3], 9, true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 2], 5, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [3], 5, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [3, 2, 3], 1, false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [1, 2, 3], 6, false)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [5], 5, true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [0], 0, true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [1, 2, 1], 4, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [2, 3, 2], 7, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [1], 0, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [4, 2, 1, 2, 4], 13, true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [4, 2, 1, 2, 4], 12, false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [1, 2, 3, 2, 1], 7, false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, 2, 3], 10, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [1, 2, 3, 2, 1], 10, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, 1, 1, 1, 1, 1, 1], 7, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [4, 2, 1, 2, 4, 4], 14, false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [1, 0], 0, false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [1, 2, 3], 0, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [1, 1, 0], 0, false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [7, 2, 3], 0, false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [1, 1], 0, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 1], 3, true)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [1, 0], 7, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [1, 10, 1], 4, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [4, 1, 2, 3], 10, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [4, 2, 1, 2, 4, 4], 7, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [1], 12, true)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [2, 3, 2], 6, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [0, 1, 1], 3, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [3, 2, 1, 2, 4], 13, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [1], 13, true)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [1, 10, 1], 5, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [6], 0, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [1, 13, 1, 0], 6, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [1, 2, 3], 1, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [1, 1, 1, 1, 1, 1, 1, 1], 7, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [1, 2, 3, 2, 1], 5, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [1, 2, 1], 3, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [1, 1, 0, 1], 0, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [1, 1, 1, 1, 1, 1], 8, true)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [], 0, true)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [1, 2, 13], 0, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [1, 2, 1], 13, true)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [2, 2], 12, true)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [1, 2, 3, 2, 1], 4, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [2, 1, 2, 4, 4], 7, false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [3, 2, 1, 2, 4], 3, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [3, 2, 1, 2, 4], 7, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [-15, 13, 83, 8], 0, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [1, 1, 1, 1, 1, 1, 1, 2, 1], 7, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [4, 2, 1, 2, 8, 4], 14, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [1], -1, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [1, 2, 13], 83, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [1, -1, 0], 0, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [14, 1], 83, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [1, 2, 3, 1], 1, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [1, 2, 13, 1], 1, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [3, 1, 2, 1, 2, 4], 3, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [4, 2, 1, 2, 8, 4, 1], 14, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [4, 1, 2, 3], 6, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 2, 1], 8, true)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [2, 3], 0, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [4, 13, 1, 0], 6, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [1, 1], -1, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [], 2, true)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [2, 2], 2, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [3], -1, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [13, 83, 8], 0, false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [2, 2, 2], 12, true)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [1, 13, 1, 0], 5, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [2], 13, true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [1, 1, 1, 1, 1, 1], 7, true)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [0], 1, true)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [13, 2, 1], 3, false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [1, 10, 1, 1], 4, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [48.77540799744989, -3.8838243003108204, -48.319352731351685], 2, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [2, 3, 2], -1, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [4, 1, 2, 8, 4], 13, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [13, 1], 2, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [48.77540799744989, -48.319352731351685, -3.8838243003108204, -48.319352731351685], 2, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [1, 2, 3], 5, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [1, 1, 0, 0], -15, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [1], 14, true)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [4, 1, 2, 3], 0, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [1, 10, 1, 1], 83, false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, 2, 3, 2, 1], 8, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [12, 13, 83, 8], 0, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [7, 2, 2], 12, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [4, 2, 1, 2, 4, 4], 2, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [2, 3, 2], 1, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [3, 1, 2, 1, 2, 4, 2], 3, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [1, 2, 1, 1], 8, false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [13, 83, 8], 1, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [4, 1, 13, 1, 0], 6, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [3], 14, true)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [1, 2, 13, 13], 12, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [14, 1], 82, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [6], -15, false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [1, 13, 1, 0], 8, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [1, 1, 1, 1, 1, 1, 1, 1, 1], 7, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [1, 0], -1, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [7, 2], 12, false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [4, 1, 2, 3], 1, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [2, 3, 2], -2, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 1, 1, 1, 1], 7, true)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 20, false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 3, 5, 7, 9, 7, 5, 3, 1], 30, false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20], 20, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [1, 2, 3, 4], 5, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [1, 2, 3, 2, 1, 0], 7, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [1, 2, 3, 4, 5, 6], 6, false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 2, 3, 2, 1], 6, false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [7], 7, true)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 2, 3, 2, 1, 0, 1], 7, false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [2, 4, 6, 8, 10, 12, 14, 17, 18, 20, 12], 3, false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 2, 3, 1, 2, 1, 0, 1], 7, false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 2, 3, 2, 1, 0, 1], 8, false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [1, 2, 3, 2, 1, 0, 1], 4, false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 2, 3, 2, 1, 0, 1, 1], 8, false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [1, 2, 3, 4, 5, 6], 1, false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 6, 1], 14, false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 20, false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 6, 1, 2], 14, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 2, 3, 2, 1, 2, 2], 6, false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [1, 3, 2, 1, 0], 8, false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [1, 2, 2, 1, 0], 7, false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [1, 3, 5, 7, 9, 7, 5, 3, 1], 1, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [2, 2, 1], 7, false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [1, 5, 2, 3, 4, 5, 6], 1, false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [1, 4, 2, 3, 2, 1, 1], 8, false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [1, 3, 2, 1, 0, 1], 8, false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [1, 4, 3, 3, 2, 1, 1], 8, false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [14, 2, 3, 4, 5], 6, false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, 2, 3, 4, 5, 6], 5, false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [1, 3, 1, 5, 7, 9, 7, 5, 3, 1, 5], 8, false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, 2, 3, 2, 1, 0, 2], 7, false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [0, 2, 3, 2, 1, 0, 2], 7, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [1, 2, 3, 2, 1, 0, 1], 9, false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, 2, 3, 2, 1, 0, 9, 1], 9, false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [2, 4, 6, 8, 10, 12, 14, 17, 17, 20, 12], 3, false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 21, false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 2, 1, 0], 8, false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [14, 7], 8, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [1, 2, 3, 4, 5, 6], 4, false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [4, 2, 3, 2, 1, 1], 8, false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2], 20, false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 3, 5, 7, 9, 7, 5, 3, 1], 5, false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [1, 2, 3, 2, 1, 0, 1, 1], 7, false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [1, 2, 3, 4, 5, 3], 6, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [1, 2, 3, 5, 6], 1, false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [1, 4, 2, 5, 3, 2, 1, 1], 8, false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [1, 2, 3, 2, 1, 0, 1, 0, 2, 2], 8, false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [1, 3, 5, 7, 9, 7, 5, 3, 1, 5], 7, false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 1, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [1, 2, 1, 0], 14, false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, 2, 3, 2, 1, 0, 1, 1], 4, false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [2, 4, 6, 8, 10, 12, 14, 17, 17, 20, 12], 4, false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [1, 2, 4, 1, 0], 14, false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [2, 2, 1, 0], 21, false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [2, 2, 1, 4], 21, false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 2, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 1, false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [1, 2, 3, 4, 5, 6], 10, false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [1, 7, 2, 3, 4, 5, 6], 6, false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, 2, 3, 1, 2, 1, 0, 1], 10, false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [1, 2, 3, 2, 1, 0, 9, 1], 0, false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [2, 3, 2, 1], 8, false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [30, 14, 2, 3, 4, 4, 5], 5, false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [7, 7], 7, false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [4, 2, 3, 2, 1, 1, 1], 0, false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [2, 2, 18, 0], 30, false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [1, 2, 3, 2, 1, 0, 9, 1, 1], 9, false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [1, 4, 2, 5, 1, 3, 2, 1, 1], 8, false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [2, 4, 6, 8, 10, 12, 16, 18, 20], 20, false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [1, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2], 20, false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 17, false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12], 4, false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [1, 4, 2, 5, 1, 14, 3, 2, 1, 1], 8, false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [1, 2, 2, 1], 8, true)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, 3, 2, 1, 0], 7, false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 7, 2, 3, 4, 5, 6], 5, false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [1, 2, 5, 3, 4, 5, 6], 4, false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [2, 2, 18, 0], 31, false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 2, 16], 20, false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [0, 1, 4, 2, 5, 1, 3, 2, 1, 1], 8, false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [1, 2, 3, 4, 5, 6], 3, false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [1, 2, 3, 2, 1, 0, 1, 1, 1], 4, false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [2, 4, 6, 8, 10, 12, 16, 18, 20], 21, false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, 2, 3, 2, 1, 0, 1, 1], 9, false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [1, 1, 2, 3, 5, 6], 0, false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [14, 2, 3, 4, 5, 5], 6, false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [1, 2, 5, 3, 4, 5, 6], 6, false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [0, 1, 2, 5, 1, 3, 2, 1, 1], 8, false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [2, 3, 1, 2, 1, 0, 1], 7, false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 3, 2, 3, 2, 1, 7, 2, 2], 20, false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [2, 1, 2, 3, 2, 1], 7, false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 4, 3, 3, 2, 1, 1, 1], 21, false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1, 2, 3, 2, 1, 0, 1, 0, 2, 2], 14, false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 2, 5, 3, 4, 5, 6, 5], 6, false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [1, 2, 3, 7, 2, 1, 0, 1], 7, false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [1, 2, 3, 1, 0, 1, 1], 1, false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [3, 3, 3, 2, 1, 0, 1], 7, false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [1, 4, 3, 3, 2, 1, 1], 9, false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [1, 4, 2, 3, 2, 1, 1, 1], 8, false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [1, 3, 2, 1, 0, 2], 8, false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [1, 2, 30, 3, 2, 1, 0, 2], 7, false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [14, 2, 3, 4, 5, 5], 7, false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [1, 2, 3, 2, 1, 0, 12, 1, 1], 8, false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 16, false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [1, 2, 3, 4, 5, 6, 6], 7, false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [2, 6, 8, 10, 16, 18, 31, 20], 20, false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [1, 2, 3, 1, 2, 1, 0, 1], 30, false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [1, 2, 3, 2, 1, 0, 1, 1], 31, false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 19, false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 2, 3, 2, 1, 0, 1, 1, 1], 9, false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [1, 4, 3, 3, 12, 1, 1, 1, 1], 7, false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [0, 1, 2, 5, 1, 31, 3, 2, 1], 8, false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [1, 2, 3, 2, 1, 0, 1], 31, false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [1, 2, 2, 2, 1, 0, 2], 9, false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 2, 3, 2, 1, 0, 1], 14, false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [1, 2, 4, 1, 0], 2, false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [1, 2, 2, 1], 7, true)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [30, 14, 2, 4, 4, 5], 10, false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [14, 2, 3, 4, 5, 3], 6, false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 2, 16], 1, false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [1, 3, 5, 7, 9, 7, 3, 1, 5], 7, false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, 30, 3, 1, 5, 7, 9, 7, 5, 3, 1, 5], 8, false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [1, 2, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 21, false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [2, 2, 1, 0], 20, false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [1, 2, 3, 6, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 2], 20, false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [2, 4, 6, 8, 10, 12, 14, 17, 18, 20, 12, 6], 3, false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [1, 2, 3, 7, 2, 1, 0, 1], 6, false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [1, 2, 3, 2, 1, 0, 1], 30, false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1, 2, 4, 5, 0], 14, false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, 2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 1, false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [1, 2, 3, 2, 1, 0, 1], 12, false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [2, 4, 6, 8, 10, 12, 16, 18, 20], 13, false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [1, 4, 2, 3, 2, 1, 1, 1], 9, false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [1, 2, 3, 2, 1, 0, 9, 1], 30, false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [1, 4, 31, 3, 3, 2, 2, 1, 1, 1], 21, false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [1, 5, 7, 9, 7, 5, 3, 1, 5], 7, false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2], 21, false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [1, 2, 5, 3, 4, 5, 6, 5, 5], 6, false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [7, 2, 4, 5, 5], 6, false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, 4, 2, 3, 2, 0, 1], 8, false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [1, 4, 2, 5, 3, 2, 1], 8, false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [2, 2, 1, 0, 2], 17, false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [2, 4, 6, 8, 10, 14, 17, 17, 20, 12], 4, false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [1, 2, 3, 2, 1, 0, 1, 1, 1], 1, false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 20, 12], 3, false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [0, 1, 4, 2, 5, 1, 3, 2, 1, 1], 10, false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [1, 5, 7, 9, 7, 5, 1, 5], 8, false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [0, 2, 3, 2, 1, 0, 1, 1, 1], 31, false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [2, 4, 6, 8, 10, 12, 14, 17, 17, 20, 12], 11, false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [1, 5, 2, 3, 4, 5, 6], 2, false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 17, false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [1, 2, 11, 4, 5, 6], 4, false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 4, 2, 5, 3, 2, 1, 1], 21, false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [], 6, true)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [1, 3, 5, 7, 4, 9, 7, 5, 3, 1], -1, false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [14, 2, 3, 4, 5, 3], 5, false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [1, 2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 2, false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [14, 2, 3, 4, 5, 18, 3], 6, false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 10, 3, 1, 2, 1, 0, 1], 30, false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [30, 14, 4, 4, 5], 10, false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [1, 3, 1, 0], 7, false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [1, 2, 2, 1, 0], 6, false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [1, 30, 3, 5, 7, 9, 7, 5, 3, 1, 5], 8, false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [1, 5, 7, 10, 7, 5, 3, 1, 5], 7, false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [1, 2, 3, 4, 5, 6], 9, false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1, 2, 1, 0], 6, false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [1, 3, 18, 4, 1, 0], -1, false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [2, 2, 18, 0], 13, false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [1, 4, 2, 5, 3, 2, 1, 1], 9, false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [1, 4, 31, 3, 3, 2, 2, 1, 1, 1], 9, false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [1, 2, 3, 2, 1, 1, 0, 1, 1], 31, false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [1, 2, 2, 3, 4, 5, 6], 5, false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [1, 2, 4, 3, 4, 5, 7], 7, false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [1, 2, 5, 3, 4, 5, 6], 1, false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [2, 3, 2, 1, 0, 1], 9, false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [2, 4, 6, 8, 10, 14, 17, 17, 20, 12, 10], 4, false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [30, 14, 4, 4], 10, false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 3], 20, false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12], 2, false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [1, 2, 3, 2, 1, 0, 1], 42, false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [2, 4, 8, 10, 12, 14, 16, 18, 21], 20, false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 22, false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, 2, 11, 4, 5, 6], 10, false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [1, 2, 3, 2, 1, 0, 1, 21, 3], 2, false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2], 13, false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, 2, -1, 4, 5, 0], 13, false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [1, 4, 3, 4, 5, 6], 6, false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [1, 2, 31, 1, -1, 0], 6, false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [1, 2, 3, 8, 2, 1, 0, 1], 7, false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [14, 2, 4, 5, 3], 6, false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [2, 2, 1, 4], 12, false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [2, 2, 1], 8, false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 2, 3, 1, 2, 1, 0, 1, 2], 30, false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [1, 4, 3, 3, 2, 1, 1, 1], 8, false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 19, false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [2, 1, 0], 22, false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12], 30, false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [1, 2, 4, 5, 6], 6, false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [1, 4, 3, 3, 2, 1, 1, 4], 2, false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 2, 1, 7, 2, 2], 19, false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [1, 2, 1, 0, 0], 14, false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [1, 2, 5, 3, 4, 5, 6], 20, false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [4, 2, 3, 2, 0], 8, false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [1, 3, 5, 7, 4, 9, 7, 5, 1], -1, false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [30, 14, 2, 4, 5], 10, false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [1, 4, 2, 3, 2, 0, 1], 0, false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, 2, 5, 3, 4, 4, 6, 5], 6, false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [0, 1, 9, 2, 5, 1, 3, 2, 1, 1], 8, false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, 2, 2, 1, 2, 3, 2, 2, 2, 3, 2, 2, 2], 17, false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [30, 14, 2, 3, 4, 4, 5], 6, false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [2, 4, 11, 6, 8, 10, 12, 14, 17, 18, 20, 12, 6], 3, false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 21, false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2], 22, false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [2, 3, 2, 1], 7, false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [1, 4, 3, 3, 1, 1, 1, 1], 21, false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [0, 5, 1, 2, 0, 4, 5, 6], 5, false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [1, 5, 3, 5, 6, 5], 6, false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [1, 2, 1], 14, true)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [1, 2, 3, 4], 21, false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [4, 2, 3, 2, 0, 2], 8, false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [1, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2], 6, false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 3], 16, false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [1, 2, 3, 2, 1, 0, 1, 1], 16, false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 20, 12], 9, false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [1, 2, 1, 3, 2, 1, 0], 7, false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [1, 2, 3, 4, 6], 9, false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [0, 1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 2, 16], 1, false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [1, 1, 2, 3, 1, 0, 1, 1], 1, false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [1, 2, 2, 1, 0, 1], 7, false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [1, 2, 3, 1, 2, 1, 0, 1, 2], 7, false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [1, 2, 9, 3, 2, 1, 0, 9, 1], 22, false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2], 30, false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [1, 2, 1, 2, 1, 2, 3, 2, 1, 2, 2, 2, 3], 1, false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [1, 3, 2, 1, 2, 2], 6, false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [1, 3, -1, 4, 5, 0], 13, false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [1, 4, 3, 3, 2, 1, 1], 7, false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [14, 2, 4, 5, 3, 3], 6, false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [14, 2, 3, 4, 5, 3], 16, false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [1, 2, 3, 2, 1, 0, 1, 1, 1], 31, false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [2, 2, 1, 4], 6, false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [7], 6, false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [2, 3, 2, 1], 0, false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [1, 2, 3, 21, 5, 6, 4], 14, false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [2, 4, 6, 8, 10, 14, 17, 17, 20, 12, 8], 10, false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [1, 2, 4, 1, 0, 4], 14, false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [1, 2, 3, 2, 1, 2], 6, false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [1, 2, 4, 5, 0], 15, false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [1, 2, 3, -1, 2, 1, 2, 0, 1], 4, false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 1, 16], 31, false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [1, 2, 3, 1, 2, 1, 2, 3, 2, 20, 2, 3, 2, 2, 3, 3], 16, false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [1, 4, 3, 3, 12, 1, 1, 1, 1], 6, false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 4, 2, 1, 7, 2, 2], 19, false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [7], 8, true)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [1, 2, 2, 3, 2, 1, 0], 7, false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [0, 1, 2, 5, 1, 31, 3, 2, 1], 13, false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [0, 1, 15, 5, 1, 3, 2, 1, 1], 8, false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [6, 8, 10, 16, 19, 31, 20], 20, false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 2, 3, 2, 1, 0, 14], 16, false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [1, 2, 5, 3, 4, 4, 6, 5, 3], 6, false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [1, 2, 3, 1, 2, 1, 0], 9, false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [1, 2, 42, 3, 4], 5, false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [1, 3, 2, 1, 1, 2], 6, false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [2, 3, 2, 1, 0], 21, false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 22], 19, false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [1, 2, 3, 2, 1, 0, 1, 1, 2, 1], 15, false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [1, 6, 3, 5, 7, 9, 7, 5, 3, 1], 17, false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [1, 4, 3, 4, 5, 6], 13, false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [1, 1, 2, 1, 2, 3, 2, 1, 2, 2, 2, 3], 15, false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [30, 14, 4, 4, 4], 10, false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12, 12], 4, false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [6, 8, 10, 16, 19, 31, 20, 20], 42, false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [2, 4, 6, 8, 10, 12, 14, 7, 17, 18, 20, 12, 6], 3, false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 3, 3], 20, false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [2, 2, 1, 1, 0], 20, false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [14, 2, 3, 4, 5, 3], 4, false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [1, 4, 3, 3, 2, 1, 1], 10, false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [4, 2, 3, 2, 0, 2, 2], 8, false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [1, 2, 1, 2, 1, 2, 3, 1, 2, 3, 2, 2, 3], 1, false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [2, 3, 1, 4, 5, 6], 0, false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [1, 2, 1, 1, 2], 6, false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [1, 2, 2, 3, 1, 0], 7, false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [1, 2, 3, 2, 1, 0, 1, 1, 1], 19, false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [1, 7, 2, 3, 4, 5, 6], 16, false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [1, 5, 7, 21, 7, 5, 1, 5], 7, false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 11, 2, 3, 2, 1, 7, 2, 2], 20, false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [1, 2, 3, 2, 1, 0, 9, 1], 22, false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [30, 14, 4, 4, 4, 4], 16, false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [2, 2, 1, 0, 2, 2], 0, false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [1, 5, 7, 9, 7, 5, 3, 1, 5, 5], 7, false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [1, 3, 2, 2, 1, 1, 2, 1], 6, false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [10, 2, 2, 1, 0, 2], 17, false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [1, 3, 5, 7, 9, 7, 5, 3, 1, 7], 30, false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [1, 1, 7, 2, 3, 4, 5, 6], 4, false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [13, 2, 3, 4, 5, 3], 4, false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [1, 3, 2, 2, 1, 1, 2, 1, 1], 6, false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [1, 31, 1, 2, 3, 1, 0, 1, 1], 1, false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 2, 1, 7, 3, 2], 19, false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [1, 2, 3, 1, 2, 1, 2, 3, 2, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [3, 3, 2, 1, 1, 1], 21, false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [1, 2, 30, 3, 1, 0, 1, 1, 1], 2, false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [2, 2, 18, 0], 29, false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [1, 2, 2, 3, 4, 5, 6, 2], 5, false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [1, 2, 2, 3, 2, 1, 2, 3, 1, 2, 3, 2, 1], 21, false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 10, 31, 3, 1, 2, 1, 0, 1], 30, false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [7, 1, 2, 1, 0, 0], 14, false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [2, 1, 2, 3, -1, 2, 1, 2, 0, 1], 4, false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [2, 3, 1, 4, 5, 6], -1, false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 2, 3, 2, 1, 0, 1, 1, 0], 4, false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [2, 3, 2, 1, 0, 1], 8, false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [1, 2, 4, 5, 6], 9, false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [1, 3, 2, 2, 1, 1, 2, 1, 1], 5, false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [1, 7, 2, 3, 4, 5, 6], -1, false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [1, 2, 3, 2, 1, 0, 9, 1, 3], 22, false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [1, 3, 18, 16, 7, 0], -1, false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [2, 2, 4], 6, false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [1, 2, 15, 3, 2, 1, 0, 1], 7, false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [1, 2, 3, 5, 6, 1], 20, false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [2, 4, 6, 8, 17, 10, 12, 13, 17, 20, 12], 2, false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [1, 4, 2, 5, 2, 1, 1], 9, false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [1, 4, 2, 5, 1, 3, 3, 2, 1, 1], 8, false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [2, 2, 4], -1, false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [1, 29, 1, 2, 1, 0, 4, 1], 7, false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2], 19, false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [1, 2, 3, 5, 6], 5, false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [1, 2, 3, 3, 1, 2, 3, 2, 2, 3, 2, 16], 20, false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [1, 2, 3, 2, 2, 3, 2, 1, 2, 3, 2, 2, 2], 22, false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [1, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2, 2], 7, false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, 2, 3, 2, 20, 2, 3, 2, 1, 1, 3, 2, 3, 2, 1, 7, 2, 2], 20, false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [1, 2, 3, 6, 2, 1, 1, 3, 2, 2, 3, 2, 2, 3, 2], 20, false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [1, 3, 5, 7, 9, 7, 5, 3, 1, 3], 6, false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [4, 2, 3, 1, 1, 1], 0, false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [4, 2, 3, 2, 0, 2], 9, false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [13, 3, 4, 5, 3, 3], 42, false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [1, 2, 1, 2, 1, 2, 3, 1, 2, 3, 2, 3], 1, false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, 2, 3, 1, 2, 3, 2, 2, 3, 2, 16], 13, false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [1, 2, 3, 2, 1, 3], 29, false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [1, 2, 3, 2, 1, 0, 1], 5, false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [2, 4, 6, 8, 10, 12, 13, 17, 20, 12], 2, false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [1, 4, 2, 5, 3, 2, 1, 2], 20, false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [1, 29, 1, 2, 1, 17, 4, 1], 7, false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [1, 2, 1, 3, 2, 1, 0, 9, 1], 30, false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [1, 4, 2, 5, 1, 3, 3, 2, 1], 8, false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [2, 2, 1, 0, 2, 2], 30, false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [1, 2, 3, 2, 1, 0, 1, 0, 2, 2], 20, false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [1, 2, 3, 1, 2, 1, 16, 3, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [1, 2, 4, 2, 3, 2, 0, 1], 0, false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [1, 31, 1, 2, 3, 1, 1, 1], 1, false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [3, 3, 2, 1, 1, 1, 1], 10, false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [1, 4, 3, 3, 2, 1, 1, 4], 31, false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [1, 4, 2, 3, 2, 0, 1, 2], 8, false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [3, 3, 3, 2, 1, 0, 7], 7, false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [30, 14, 4, 4, 4, 4], 6, false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [1, 4, 3, 4, 5, 6], 8, false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [1, 2, 4, 5, 6], 4, false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 20, 12], 22, false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [1, 2, 3, 2, 1, 1, 0, 9, 1], 31, false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 21, false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [1, 2, 3, 3, 1, 1, 2, 3, 2, 1, 2, 3, 2, 16], 20, false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [6, 8, 10, 19, 3, 31, 20], 20, false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [6, 16, 8, 10, 19, 3, 31, 20], 20, false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [1, 2, 1, 1, 3, 2, 1, 0], 7, false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [1, 0, 2, 5, 3, 4, 5, 6], 20, false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [1, 3, 2, 2, 1, 1, 2, 1, 1, 1], 5, false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [17, 3, 1, 4, 5, 6], -1, false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [1, 5, 7, 9, 7, 5, 1, 5], 16, false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [1, 30, 5, 7, 9, 7, 5, 3, 1, 5], 29, false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [13, 3, 4, 5, 3], 13, false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [2, 5, 2, 1], 4, false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [2, 4, 6, 8, 10, 12, 14, 17, 18, 20, 12], 4, false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [1, 2, 3, 2, 2, 3, 2, 1, 2, 2, 2, 2], 22, false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [1, 7, 3, 5, 7, 9, 7, 5, 3, 1], 7, false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [7, 2, 5, 5, 5], 6, false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [1, 31, 3, 2, 1, 0, 1], 18, false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [2, 4, 5, 8, 10, 12, 16, 18, 20], 13, false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [7], 21, true)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [2, 2, 18, 0], 7, false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [1, 5, 3, 6, 5, 1], 5, false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [1, 3, 5, 7, 4, 9, 7, 5, 1], 42, false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [1, 1, 2, 3, 5, 6, 3], 0, false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [15, 3, -1, 4, 5, 0], 13, false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [1, 2, 3, 2, 1, -1, 1], 7, false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [1, 14, 3, 4, 1], 4, false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [2, 5, 3, 4, 5, 6], 6, false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2], 21, false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [14, 3, 1, 0], 7, false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [30, 14, 4, 5, 4], 10, false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [0, 1, 15, 5, 1, 3, 2, 1, 0], 8, false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [1, 3, 5, 7, 9, 7, 5, 3, 1], 29, false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [1, 2, 2, 0, 1, 0], 6, false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [2, 2, 18, 1, 0], 29, false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [1, 2, 5, 3, 4, 5, 6, 5], 21, false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [4, 2, 3, 2, 0, 2], 12, false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [30, 2, 3, 4, 5, 3], 6, false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [1, 4, 2, 5, 3, 2, 1, 1], 22, false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [1, 2, 5, 6], 31, false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [1, 2, 31, 1, 0], 16, false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [1, 2, 2, 3, 1, 0], 8, false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [1, 4, 2, 5, 3, 2, 1, 2, 2], 21, false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [1, 2, 3, 1, 2, 13, 1, 0, 1], 30, false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [1, 5, 7, 9, 7, 5, 3, 1, 5, 5, 1], 7, false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [1, 2, 1, 1, 3, 2, 1, 0], 8, false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 1, 16], 31, false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [30, 14, 4, 4, 5, 30], 10, false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [3, 4, 16, 6, 10, 14, 17, 17, 20, 12], 4, false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [1, 3, 2, 5, 7, 9, 7, 5, 3, 13, 1, 5], 9, false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, 2, 5, 3, 4, 4, 6, 5, 3], 10, false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [1, 2, 3, 5, 6, 5], 20, false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [1, 5, 7, 9, 7, 5, 1, 5], 5, false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [1, 5, 2, 4, 5, 6], 9, false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [1, 2, 3, 1, 2, 3, 2, 2, 3, 2, 16], 4, false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 2, 1, 7, 3, 2], 18, false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [1, 30, 3, 7, 9, 7, 5, 3, 1, 5], 8, false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [4, 7, 3, 2, 1, 1, 1], 0, false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [7, 1, 2, 1, 0, 0, 0], 30, false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3], 1, false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [2, 2, 1, 0, 2, 18], 0, false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [1, 4, 2, 5, 3, 2, 1, 1], 15, false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [1, 2, 3, 2, 1, -1], 8, false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [7, 2, 5, 5, 5, 5], 1, false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [1, 2, 2, 1, 3], 29, false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 4, 2, 1, 1, 3, 2, 1, 0], 4, false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [1, 2, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 1], 21, false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [6, 8, 10, 16, 19, 31, 20], 15, false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, 2, 3, 5, 6, 1], 19, false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [1, 2, 3, 2, 1, 0, 1, 1], 17, false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [2, 4, 5, 8, 10, 12, 16, 18, 20], 15, false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [14, 2, 3, 4, 5, 5], 5, false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [1, 2, 2, 3, 4, 5, 6, 2], 4, false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [1, 2, 3, 2, 1, 0, 1, 1, 0, 1], 4, false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [0, 1, 2, 5, 1, 31, 3, 2, 1, 31], 8, false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 6, 1, 2, 2], 14, false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, 2, 3, 6, 2, 1, 1, 3, 2, 2, 3, 2, 2, 3, 2], 4, false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, 2, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 1, 2], 14, false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [1, 2, 15, 3, 2, 1, 0, 1], 8, false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [1, 2, 3, 2, 1, 13, 1], 30, false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [2, 3, 1, 4, 5, 6, 2], -1, false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 2, 4, 7, 0], 15, false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [1, 4, 3, 3, 3, 2, 1, 1], 9, false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [2, 2, 18, 19, 0], 42, false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [1, 4, 2, 5, 2, 2, 1, 1], 15, false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [1, 3, 18, 16, 7, 0, 16], 9, false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1, 2, 2, 1, 0, 1], 22, false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 30, 3, 7, 9, 7, 5, 3, 5], 8, false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [1, 2, 3, 3, 1, 2, 3, 1, 2, 3, 2, 16], 1, false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [1, 2, 5, 1, 3, 2, 1, 1], 3, false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [1, 2, 2, 1, 0, 2], 7, false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [1, 2, 2, 3, 1, 0], 18, false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [2, 1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], -1, false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [2, 4, 8, 10, 12, 14, 16, 18, 21, 16], 20, false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [14, 2, 4, 5, 5, 3], 3, false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [4, 2, 3, 2, 1, 1, 1], 42, false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [10, 2, 2, 1, 0, 2], 11, false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 4, 3, 3, 4, 29, 2, 1, 1], 9, false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [4, 2, 3, 1, 1, 1], 12, false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, 3, 5, 7, 9, 7, 5, 3, 1], 7, false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [1, 2, 3, 2, 1, 2], 7, false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [2, 6, 4, 6, 8, 10, 12, 16, 18, 20], 20, false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, 2, 1, 1, 3, 2, 5, 1, 0], 7, false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 2, 5, 3, 4, 5, 6, -1], 6, false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [14, 2, 3, 4, 5, 3], 31, false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [1, 15, 2, 11, 2, 1, -1], 20, false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 1, 16, 3], 31, false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [1, 4, 4, 4, 5, 6], 19, false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [1, 7, 2, 3, 4, 5, 6], 22, false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [20, 2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12, 2], 4, false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [1, 2, 30, 2, 1, 0, 1, 0, 2, 2], 20, false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [2, 2, 1, 1, 0], 19, false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [2, 5, 6, 8, 10, 30, 14, 17, 17, 20, 12, 10], 4, false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [2, 2, 0, 2, 18], 12, false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [0, 1, 2, 5, 1, 31, 3, 2, 1, 31, 2], 8, false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [1, 3, 7, 2, 0, 1], 7, false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [1, 2, 3, 2, 1, 2, 2], 17, false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [1, 2, 3, 1, 2, 1, 0], 19, false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 2, 3, 2, 1, 0, 1, 0, 1], 0, false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [2, 6, 18, 8, 10, 16, 18, 31, 20], 20, false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [1, 1, 2, 3, 2, 1, -1, 1], 9, false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 1, 4], -1, false)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [7, 2, 4, 5, 5, 2], 16, false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [4, 2, 3, 2, 0, 1, 2], 8, false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [19, 4, 8, 10, 12, 14, 16, 18, 21, 16], 20, false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [6, 3, 3, 2, 1, 0, 1], 7, false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [30, 14, 15, 4, 4, 5], 10, false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [1, 3, 5, 7, 9, 7, 5, 3, 1, 3, 5], 6, false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [2, 4, 6, 8, 10, 12, 14, 17, 17, 20], 4, false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [2, 4, 6, 8, 10, 12, 14, 17, 18, 12], 22, false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [1, 2, 3, 2, 1, 0, 1, 1, 2, 1], 5, false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, 31, 1, 2, 3, 1, 0, 1, 1, 2], 1, false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [1, 3, 2, 1, 2, 2], 17, false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [14, 2, 4, 5, 3, 3, 3], 6, false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1, 2, 3, 2, 1, 0, 9, 1], 1, false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [1, 6, 2, 3, 4, 5, 6, 2], 4, false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [1, 3, 2, 1, 1, 2], 7, false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [4, 1, 3, 2, 1, 0], 8, false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [3, 3, 3, 15, 1, 0, 1], 7, false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [1, 2, 2, 3, 2, 1, 0], 9, false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [1, 4, 2, 5, 3, 2, 1], 7, false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 10, 20, 12], 22, false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [7, 2, 5, 5, 5], 1, false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [1, 2, 17, 1, 2, 1, 16, 3, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, 2, 3, 2, 1, 0, 1], 15, false)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [2, 5, 2, 1, 0, 2, 2, 2, 2], 0, false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [0, 2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 3, 2], 1, false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 9, 1, 16, 1], 31, false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [1, 3, 18, 16, 7, 12, 16, 16], 9, false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [1, 31, 1, 2, 3, 1, 1, 1], 0, false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [], 10, true)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [], 8, true)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [3], 0, false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10], 100, false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [10], 5, false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [], 1, true)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [2], 1, false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [2], 3, true)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [2, 5, 2], 10, true)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 2, 3, 4], 8, false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 3, 5, 4, 7, 9, 7, 5, 3, 1, 5], 6, false)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 2], 19, false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [1, 2, 3, 2, 1, 0, 0, 0], 7, false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 18, false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 19, false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 3, 2, 2], 0, false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [1, 2, 3, 1], 5, false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [1, 2, 3, 2, 1, 0], 8, false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 10, 2, 4, 3, 2, 1, 4], 7, false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [1, 1, 2, 3], 1, false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [4, 6, 8, 10, 12, 14, 16, 18, 20], 20, false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 19, false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [1, 2, 14, 4], 5, false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 4, 3, 2, 2], 20, false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [1, 2, 2, 1, 2, 3, 2, 1, 2, 2, 2], 3, false)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [1, 2, 3, 4], 9, false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [1, 2, 3, 2, 1, 14, 3, 2, 1, 2, 3, 2, 2], 20, false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [1, 2, 4], 5, false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [1, 2, 3, 2, 1, 2, 3, 2, 1, 3, 2, 1], 20, false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1, 2, 3, 4, 4], 5, false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [30, 2, 3, 4, 4], 5, false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1], 6, false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [1, 2, 3, 2, 1, 2, 3, 2, 1, 3, 2, 1], 19, false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [2, 3, 2, 1, 0], 8, false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 3, 2, 2, 2], 0, false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 14], 20, false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1], 19, false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [30, 2, 3, 4, 4], 12, false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [1, 3, 5, 7, 4, 9, 7, 5, 3, 1], 30, false)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [4, 6, 8, 10, 12, 14, 16, 18, 20], 7, false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [6, 1, 3, 5, 4, 7, 9, 7, 5, 3, 1, 5], 6, false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [30, 3, 3, 4, 4], 12, false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [1, 3], 5, false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [1, 2, 3, 2, 1, 2, 18, 3, 2, 1, 4, 3, 2, 2], 20, false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [30, 2, 3, 2, 4, 4], 5, false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [8, 1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 5], 30, false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [30, 3, 3, 4, 4], 11, false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [30, 2, 3, 2, 4, 4], 4, false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1], 12, false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 5], 30, false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [1, 3], 7, false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [4, 6, 8, 10, 12, 14, 16, 18, 20], 5, false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [30, 12, 2, 3, 2, 4, 4], 0, false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [1, 2, 3, 4, 5, 6, 2], 6, false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [1, 2, 3, 4, 5, 6], 7, false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2], 0, false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [1, 2, 3, 2, 2, 1, 2, 3, 2, 1, 3, 2, 1, 2], 20, false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [1, 1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1, 1], 19, false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [4, 6, 8, 10, 12, 14, 18, 11], 5, false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 1], 19, false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [1, 3, 4, 5, 6, 2], 19, false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [1, 2, 3, 2, 1, 18, 3, 3, 2, 1, 2, 3, 2, 2], 21, false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 3], 19, false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [1, 5, 7, 9, 7, 5, 3, 1], 30, false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 4, 2, 2], -1, false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 9, false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1], 31, false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1, 3], 6, false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [1, 3, 4, 5, 6, 2], 20, false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [30, 3, 3, 4, 4], 18, false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 7, false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [1, 2, 2, 1, 2, 3, 2, 1, 2, 19, 2, 3], 3, false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [1, 3], 4, false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [1, 1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1], 6, false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [4, 6, 8, 10, 12, 14, 16, 18, 20, 12], 19, false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 2], 0, false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [1, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1], 19, false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [1, 2, 3, 2, 30], 14, false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, 3, 4, 5, 6, 2], 21, false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 5], 9, false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [30, 2, 3, 2, 4, 4], 12, false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [1, 14], 7, false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [1, 2, 3, 2, 7, 2, 3, 2, 1, 2, 2, 2, 2], 12, false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [1, 8, 2, 3, 2, 1, 3, 2, 2, 1, 2, 3, 2, 1], 12, false)
    puts "ok 696 HEP_OK_TOKEN"
  end
end
