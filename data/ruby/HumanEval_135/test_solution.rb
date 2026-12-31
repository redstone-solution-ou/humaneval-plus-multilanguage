require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, arr, expected)
    got = can_arrange(arr)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [1, 2, 4, 3, 5], 3)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 2, 4, 5], -1)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 4, 2, 5, 6, 7, 8, 9, 10], 2)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [4, 8, 5, 7, 3], 4)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [], -1)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1], -1)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [1, 2, 3, 4, 5], -1)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [5, 4, 3, 2, 1], 4)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [1, 3, 5, 4, 6, 7, 9, 8], 7)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 9)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [1, 4, 2, 5, 6, 7, 8, 9, 10, 3], 9)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [1, 3, 2, 4], 2)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [5, 4, 3, 2], 3)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [-1, 0, 1, 2, 3], -1)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [2, 3, 1, 4], 2)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, 3, 4], -1)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [6, 0, 1, 2, 3], 1)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [1, 4, 2, 5, 6, 8, 9, 10, 3], 8)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [2, 3, 4, 5], -1)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [2], -1)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [1, 2, 5, 6, 8, 9, 10, 3], 7)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [5, 4, 3, 1, 2], 3)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 3, 5, 4, 6, 7, 8], 3)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [3, 1], 1)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [1, 4, 2, 5, 6, 7, -1, 9, 10, 3], 9)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [1, 4, 2, 5, 7, -1, 9, 10, 3], 8)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [6, 0, 1, 3], 1)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [-1, 0, -2, 1, 2, 3], 2)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [1, 4, 2, 5, 6, 8, 7, -1, 9, 10, 3], 10)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [10, 1], 1)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [5, 4, 2], 2)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [2, 1], 1)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [3, 2, 4], 1)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [5, 4, 6, 2], 3)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [1, 4, 2, 6, 8, 7, -1, 9, 10, 3], 9)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [6, 0, 1, 2, 4], 1)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [5, 4, 2, 1, 8], 3)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [9, 8, 7, 6, 5, 4, 3, 2, 1], 8)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [8, 4, 3, 2], 3)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [1, 4, 2, 6, 7, 5, -1, 10, 3], 8)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [-1, 2, 1], 2)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [1, 3, 5, 4, 6, 7, 9], 3)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [1, 3, -2], 2)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [-1, 2, 0], 2)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [5, 10, 1], 2)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [6, 0, 10, 2, 4], 3)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [6, 3, 4, 5], 1)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 4, 2, 5, 6, 7, -1, 9, 3], 8)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [6, 0, 10, 4], 3)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [2, 3, 7, 4], 3)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [10, 8, 7, 6, 5, 4, 3, 2, 1], 8)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [6, 0, 2, 4], 1)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [2, 4, 10, 5], 3)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [8, 4, 3], 2)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [3], -1)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [5, 4, 6, -2], 3)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [5, 4, 2, 1], 3)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [4, 2, 1], 2)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [10, 3, -2, -1, 1], 2)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [1, 3], -1)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [3, 7], -1)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [0, 4, 2, 1, 8], 3)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [10, 9, 8, 7, 6, 5, 4, 3, 2, 0], 9)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [10, 3, 2, -2, -1, 1], 3)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [6, 4, 3, 1, 2], 3)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [-1, 0, 1, 7, 3], 4)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [1, 8, 4, 3, 2], 4)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [1, 3, 5, 4, 6, 7, 10, 8], 7)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [3, 1, 4], 1)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [1, 6, -2, 3], 2)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [5, 4, -3], 2)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [-1, 0, 6, 7, 3], 4)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [5, -3], 1)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [6, 0, 1, 2, 3, 4], 1)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [-1, 5, 0, 1, 2, 3], 2)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [7], -1)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, 3, 5, 4, 10, 6, 7, 9], 5)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [6, 3, 2, 4], 2)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [1, 3, 2, -3, 4], 3)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [1, 4, 2, 5, -2, 7, -1, 9, 10, 3], 9)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, 3, 5, 4, -1, 6, 7, 9, 8], 8)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [1, 4, 5, 6, 8, 7, -1, 9, 10, 3], 9)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [-3, 5, 4, -2], 3)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [5, 3, 2], 2)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [-1, -2, 1, 2, 3], 1)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [2, 1, 4, 10, 5], 4)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [0, 3], -1)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [-2, 5, -3], 2)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [2, 3, 4, 7], -1)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [10, 9, 8, 7, 6, 5, 4, 3, 1, 0], 9)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [6, 1, 2, 4], 1)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [4, 1], 1)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [-1, 2], -1)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [5, 6, 7, 0, 10, 4], 5)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [0, 1, 2, 4], -1)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [10], -1)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [1, 6, 0, -2, 3], 3)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [5, -3, 4, 6, -2], 4)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [5, 10], -1)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [4, 2, 1, 3, 5, 6, 7], 2)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [10, 9, 8, 4, 7, 6, 5, 2, 1], 8)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20], 13)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [1, 3, 5, 4, 2, 6, 8, 7, 10], 7)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [1, 2, 3, 10, 9, 8, 7, 6, 5], 8)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [10, 9, 8, 1, 2, 3, 4, 7, 6, 5], 9)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 10, 2, 9, 3, 8, 4, 7, 5, 6], 8)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [5, 4, 3, 2, 1, 6, 7, 8, 9, 10], 4)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 3, 2, 5, 4, 7, 6, 9, 8, 10], 8)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [4, 3, 2, 1], 3)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [4, 8, 2, 1], 3)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [4, 6, 2, 1], 3)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [10, 8, 17, 7, 6, 5, 2, 18, 1], 8)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 14, 17, 20], 13)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [10, 9, 8, 4, 17, 6, 5, 2, 1], 8)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [1, 3, 2, 5, 4, 7, 9, 8, 10], 7)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [4, 6, 3, 1], 3)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [4, 3, 2, 5, 1], 4)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 2, 4, 10, 9, 8, 7, 6, 5], 8)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [2, 4, 10, 9, 8, 7, 6, 5], 7)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [1, 5, 4, 2, 6, 8, 7, 10], 6)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 3, 5, 4, 2, 8, 7, 10], 6)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [10, 9, 8, 1, 2, 3, 4, 7, 6], 8)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [4, 3, 12, 2, 1], 4)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [19, 4, 3, 2, 1], 4)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [10, 9, 8, 4, 18, 6, 5, 2, 1], 8)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [4, 2], 1)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [4, 3, 2, 5], 2)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [4, 9, 3, 2, 5], 3)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [4, 2, 5, 1], 3)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [4, 3], 1)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [4, 6, 3], 2)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [10, 9, 8, 1, 18, 2, 3, 4, 7, 6], 9)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [9, 4, 2, 1], 3)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [4, 3, 1], 2)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [0, 1, 3, 2, 5, 4, 7, 9, 8, 10], 8)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [0, 1, 3, 2, 5, 4, 6, 7, 9, 8, 10], 9)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [3, 2, 1, 5], 2)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, 3, 5, 4, 0, 2, 6, 8, 7, 10], 8)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [0, 3, 12, 18, 2, 5, 4, 6, 7, 9, 8, 10], 10)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [1, 3, 5, 2, 6, 8, 7, 10], 6)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [4], -1)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [1, 3, 5, 2, 6, 8, 10], 3)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [1, 4, 5, 2, 6, 8, 10], 3)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 2, 3, 10, 9, 8, 6, 5], 7)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [4, 3, 2, 5, 16, 1], 5)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [1, 3, 2, 5, 4, 7, 6, 8, 10], 6)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [1, 5, 4, 2, 8, 7, 10], 5)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [4, 3, 2, 5, 19, 1], 5)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 0, 3, 2, 5, 4, 7, 6, 9, 8], 9)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [4, 2, 3, 5, 1], 4)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [0, 3, 12, 18, 21, 5, 4, 6, 7, 9, 11, 8, 10], 11)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [5, 4, 9], 1)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [1, 0, 5, 4, 2, 6, 8, 7, 10], 7)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [0, 1, 3, 5, 4, 6, 7, 9, 8, 10], 8)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [19, 4, 2, 1], 3)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [19, 4, 17, 2, 1], 4)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [11, 3], 1)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, 3, 5, 4, 0, 16, 6, 8, 7, 10], 8)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [8, 3, 1], 2)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [5, 15, 2], 2)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [11, 2, 3], 1)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [1, 2, 4, 10, 9, 7, 6, 5], 7)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [3, 5], -1)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 7, 4, 1, 2, 5, 8, 14, 17, 20], 12)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [19, 4, 3, 10, 8, 9, 1], 6)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, 3, 5, 4, 0, 16, 8, 7, 10], 7)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [19, 0, 4, 2, 1], 4)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [9, 13, 4, 2, 1], 4)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [2, 5], -1)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [4, 16, 2, 5, 19, 1], 5)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [5, 4, 9, 2], 3)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [10, 9, 8, 4, 17, 6, 5, 15, 2, 1], 9)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 4, 1, 2, 5, 8, 14, 17, 20], 11)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [19, 4, 12, 2, 1], 4)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [5], -1)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [8, 14, 3, 1], 3)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, 3, 2, 5, 14, 4, 0, 16, 7, 10], 8)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [19, 4, 12, 2], 3)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [3, 5, 4, 8, 15, 7, 10], 5)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [5, 2], 1)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, 4, 5, 18, 2, 6, 8, 10], 4)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 4, 5, 2, 6, 8], 3)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [2, 1, 5], 1)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [3, 6, 9, 12, 15, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20], 12)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [10, 9, 8, 1, 2, 3, 4, 7, 5], 8)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [9, 4, 2], 2)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [4, 18, 3, 1], 3)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [15, 2, 3, 10, 9, 8, 6, 5], 7)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [9, 2, 1], 2)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [4, 2, 5, 19, 1], 4)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [4, 6, 17], -1)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [1, 3, 5, 2, 4, 8, 10], 3)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [5, 4, 2, 6, 8, 7, 10], 5)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [8, 4, 15, 9, 2], 4)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [1, 5, 0, 16, 8, 7, 10], 5)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [5, 4], 1)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [5, 4, 3, 2, 1, 6, 7, 9, 10], 4)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [4, 3, 5, 16, 1], 4)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [3, 4], -1)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [8, 4, 3, 15, 9, 2], 5)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [4, 3, 7, 5, 19, 1], 5)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [4, 6, 2, 7, 9], 2)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [6, 9, 12, 15, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20], 11)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [5, 15], -1)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [4, 21, 3, 9], 2)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [11, 2], 1)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [1, 3, 5, 2, 6, 8], 3)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [1, 0, 5, 14, 2, 6, 8, 7, 10], 7)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [6, 2, 1], 2)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [5, 4, 15, 2], 3)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [20, 19, 4, 3, 2, 1], 5)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [1, 3, 2, 6, 8, 7, 10], 5)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [5, 4, 3, 1, 6, 7, 9, 10], 3)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [12, 3], 1)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [8, 4, 15, 10, 9, 2], 5)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 3, 5, 4, 0, 17, 16, 8, 7, 10], 8)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [3, 5, 0, 16, 8, 7, 10], 5)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [19, 18, 3, 1], 3)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [5, 9], -1)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [4, 5, 1], 2)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [15], -1)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [3, 2, 1], 2)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [0, 20, 2, 1], 3)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [15, 1, 12, 3, 5, 4, 2, 8, 7, 10], 8)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [1, 3, 2, 6, 5, 8], 4)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [1, 3, 5, 9, 6, 8, 10], 4)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [2, 3], -1)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [3, 4, 21, 2, 9], 3)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [4, 10, 2, 7], 2)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [12, 1], 1)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [20, 1, 2, 3, 10, 9, 8, 7, 6, 5], 9)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [3, 2, 5], 1)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [4, 0, 1], 1)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [0, 1, 5, 4, 6, 7, 9, 8, 10], 7)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [1, 10, 2, 9, 3, 8, 4, 13, 5, 6], 8)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1, 3, 5, 2, 21, 4, 8, 10], 5)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [2, 4, 10, 8, 7, 6, 5], 6)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [8, 4, 15, 9], 3)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [3, 12, 2, 1], 3)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [3, 5, 0, 16, 15, 8, 7], 6)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [19, 4, 13, 2, 1], 4)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [15, 3, 5, 4, 2, 8, 7, 10], 6)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [1, 3, 5, 6, 8, 14, 10], 6)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [19, 3, 0, 4, 2, 1], 5)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [19, 4, 12, 1], 3)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [4, 5, 19, 1], 3)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [10, 8, 17, 7, 5, 3, 18, 1], 7)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 4, 1, 2, 8, 14, 17, 20], 11)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [11, 10, 2], 2)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [4, 9, 3, 2], 3)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [2, 8, 4, 3, 15, 9], 5)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [19, 3, 13, 2, 1], 4)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [12, 5, 9], 1)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [1, 3, 2, 5, 14, 4, 16, 7, 10], 7)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [10, 2, 7], 1)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [4, 3, 2, 1, 6, 7, 8, 9, 10], 3)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [1, 20, 5, 2, 21, 4, 8, 10], 5)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [5, 19, 1], 2)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [1, 3, 5, 4, 2, 8, 10], 4)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 3, 2, 12, 8, 7, 10], 5)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [13, 6, 2, 1], 3)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [19, 4, 12, 0, 1], 3)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [10, 3, 5, 19, 1], 4)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [5, 6, 9], -1)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [19, 8, 14, 3], 3)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [4, 18, 20, 5, 2, 1], 5)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [15, 1, 12, 20, 5, 4, 2, 8, 7, 10], 8)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [10, 9, 21, 4, 17, 6, 15, 2, 1], 8)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [15, 5, 4, 2, 7, 10], 3)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [4, 5, 12, 1], 3)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [1, 4, 5, 2, 11, 8, 10, 6], 7)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [-1, 5, 0, 2], 2)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [16, 9, 2, 1], 3)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [2, 3, 10, 9, 8, 6, 1, 5], 6)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [4, 6, 2, 0, 1], 3)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [20, 4, 12, 1], 3)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [3, 2, 5, 19, 1], 4)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [1, 3, 0, 6, 8, 14, 10], 6)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [4, 15, 2], 2)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [4, 10, 12], -1)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [9], -1)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [3, 2, 5, 4, 7, 9, 8, 10], 6)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [4, 18, 20, 5, 9, 1], 5)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [4, 16, 2, 5, 19], 2)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [5, 4, 3, 2, 1, 6, 15, 9, 10], 7)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [4, 5, 2, 6, 8], 2)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [4, 20, 5, 9, 1], 4)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [15, 16, 2, 3, 5, 19], 2)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [10, 9, 8, 1, 5, 2, 3, 4, 7, 6], 9)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [3, 2, 15, 5], 3)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [10, 8, 17, 7, 6, 2, 18, 1], 7)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 2, 4, 17, 10, 9, 7, 6, 18], 7)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, 3, 2, 5, 8], 2)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [3, 2], 1)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [4, 10, 7], 2)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [18, 4, 6, 17], 1)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [19, 4, 3, 20, 2], 4)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [5, 6, 4, 9], 2)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [1, 3, 5, 4, 6, 7, 9, 8, 10], 7)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 20, 5, 6, 2, 21, 4, 8, 10], 6)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [19, 4, 14, 3, 2, 1], 5)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [19, 18, 1], 2)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [4, 3, 2, 0, 5, 16, 1], 6)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [19, 4, 10, 8, 9, 1], 5)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [19, 5], 1)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [3, 0, 2, 1], 3)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [4, 13, 12], 2)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [37.45846213316932, -21.8131802318007, -18.630055685163583, -76.49298700358514, -63.655488885630994, 81.75342869524977, 96.86306070463999, 77.21191831561089, 22.028951203200748, -54.83341431889768], 9)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [20, 6, 3, 2, 1], 4)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [1, 20, 3, 5, 4, 0, 2, 6, 8, 7, 10], 9)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [6, 4, 3, 2, 1], 4)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [5, 2, 6, 21, 8], 4)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [1, 2, 10, 9, 8, 6, 5, 3], 7)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, 3, 2, 5, 14, 4, 0, 16, 10], 8)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [19, 4, 10, 7, 9], 3)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, 3, 2, 5], 2)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [3, 6, 9, 12, 0, -1, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20], 13)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [5, 3, 2, 1, 6, 7, 8, 9, 10], 3)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [2, 0], 1)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [4, 2, 10, 9, 8, 6, 5, 3], 7)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [3, 5, 0, 16, 15, 7], 5)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [19, 4, 13, 2, 8], 3)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [4, 3, 2, 1, 6, 15, 9, 10], 6)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [5, 4, 3, 2, 1, 6, 7, 17, 10], 8)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [15, 2, 5, 19], 1)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [18, 9, 6, 15, 16, 2, 3, 5, 19], 5)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [1, 3, 2, 6, 8], 2)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [19, 12, 1], 2)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [-1, 12, 3], 2)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [22.028951203200748, -21.8131802318007, 37.45846213316932, -76.49298700358514, 90.03562713717855], 3)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [6, 21, 1], 2)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [6], -1)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [15, 16, 2, 3, 4, 19], 2)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [9, 1], 1)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [1, 10, 2, 9, 3, 18, 8, 4, 5, 6], 7)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [4, 18, 20, 2, 1], 4)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [1, 4, 2], 2)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [1, 5, 2, 6, 8], 2)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [18, 5], 1)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [20, 15], 1)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [4, 10, 11, 12], -1)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [3, 2, 12, 8, 7, 10], 4)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [20], -1)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [8], -1)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [10, 3, 16, 19, 1], 4)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [13, 1], 1)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [19, 4, 3, 20, 1], 4)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [19, 4, 6, 2, 1], 4)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [0, 5, 4], 2)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [8, 3], 1)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [17, 3, 0, 2], 2)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [20, 5, 1, 2], 2)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [10, 9, 8, 5, 2, 3, 4, 7, 6], 8)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [7, 4, 15, 9], 3)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [19, 4, 10, 8, 9, 16, 1], 6)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [19, 4, 13, 3, 2, 1], 5)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [10, 9, 1, 2, 3, 4, 7, 6, 5], 8)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [4, 3, 5, 1], 3)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [0, 20, 1, 5, 4, 6, 7, 9, 8, 10], 8)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [1, 5, 4, 2, 6, 7, 10], 3)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [19, 4, 3, 8, 9, 1], 5)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [1, 5], -1)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [13, 9, 0, 8, 4, 18, 6, 5, 2, 1], 9)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [4, 2, 1, 6, 15, 9, 10], 5)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [4, 9, 19, 2], 3)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [4, 3, 2, 5, 21], 2)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [10, 3, 6, 19, 1], 4)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [4, 17, 18, 20, 2, 1], 5)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [20, 3, 12, 1], 3)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [5, 1], 1)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [2, 11, 3], 2)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [1, 0, 3], 1)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [10, 9, 21, 17, 6, 15, 2, 1], 7)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [19, 4, 6, 2], 3)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [4, 1, 3, 5], 1)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [2, 3, 1], 2)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [0, 1, 3, 2, 5, 4, 6, 15, 7, 9, 8, 10], 10)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [4, 2, 13, 6, 15, 9, 10], 5)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [4, 3, 2, 6], 2)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 3, 0, 5, 4, 2, 6, 8, 7, 10], 8)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [10, 2], 1)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [2, 21, 5], 2)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [4, 3, 0, 5, 16, 1], 5)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [1, 4, 20, 2, 6, 8, 10], 3)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [10, 8, 17, 6, 2, 18], 4)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [1, 10, 9, 3, 8, 4, 13, 5, 6], 7)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [5, 2, 1, 4, 21, 8], 5)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [1, 3, 5, 4, 6, 7, 8, 10], 3)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [6, 3], 1)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [1, 5, 2, 6], 2)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [1, 4, 15, 18, 2, 6, 8, 10], 4)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [9, 2], 1)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [8, 4, 3, 15, 9], 4)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [18, 9, 6, 15, 20, 16, 2, 3, 5, 19], 6)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [19, 21, 17, 3, 1], 4)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [-1, 15], -1)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [4, 2, 10, 9, 8, 6, 13, 5, 3], 8)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [4, 3, 11, 2, 5, 21], 3)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [1, 3, 2, 5, 4, 7, 6, 9, 10], 6)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [6, 16, 1], 2)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [9, 8, 5, 2, 3, 4, 7, 6], 7)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [20, 1, 2, 3, 10, 9, 8, 7, 17, 5], 9)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [5, 10, 7], 2)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [19, 5, 17, 7, 2, 1], 5)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [19, 4, 18, 3, 1], 4)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [8, 4, 13, 9], 3)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [11, 4, 10, 9, 12], 3)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [19, 4, 12, 15, 2], 4)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [4, 2, 3, 5, 0], 4)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [1, 15, 3], 2)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 3, 4, 2, 6, 8, 7, 10], 6)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [18, 9, 4, 6, 15, 20, 16, 2, 3, 5, 19], 7)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [10, 3, 12, 6, 19, 1], 5)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [3, 2, 5, 4, 7, 8, 10], 3)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [3, 2, 5, 4, 14, 7, 8, 10], 5)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [1, 13, 4, 5, 18, 2, 6, 8, 10], 5)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [15, 1, 12, 3, 19, 4, 2, 8, 7, 10], 8)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [18, 4, 5], 1)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [1, 3, 2, 5, 13, 4, 7, 6, 9, 8, 10], 9)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [4, 1, 3, 11, 2, 5, 21], 4)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [4, 19, 2, 5, 1], 4)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [19, 4, 13, 3, 2], 4)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [4, 9, 19, 3], 3)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [1, 5, 2, 6, 20], 2)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [5, 3, 2, 1], 3)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [19, 4, 10, 8, 9, 18, 16, 1], 7)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [4, 18, 2, 1], 3)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [1, 4, 15, 18, 11, 2, 6, 8, 10], 5)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [8, 4, 15, 2], 3)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [20, 19, 4, 3, 1, 0], 5)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [4, 2, 13, 12, 15, 9, 10], 5)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [1, 5, 6, 8, 14, 10], 5)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [16, 4, 12, 2], 3)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [5, 15, 17, 2], 3)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, 4, 15, 18, 11, 2, 8, 10], 5)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [19, 4, 13, 2], 3)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [1, 3, 4, 0, 2, 8, 7, 10], 6)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [3, 2, 5, 7, 9, 8, 10], 5)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [19, 4, 10, 8, 9, 16], 3)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [1, 20, 5, 2, 3, 21, 4, 8, 10], 6)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [6, 20, 1], 2)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [8, 10, 12], -1)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [3, 2, 4, 5, 21], 1)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [1, 20, 5, 16, 3, 4, 8, 10], 4)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [11, 4, 17, 18, 20, 2, 1], 6)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [11, 2, 4], 1)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [4, 6], -1)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [13, 4, 10, 12], 1)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [18, 19, 3, 13, 2, 1], 5)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [8, 4, 2], 2)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [10, 8, 17, 7, 9, 6, 2, 18, 1], 8)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [20, 1, 2, 3, 10, 9, 8, 6, 5], 8)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [0, 1, 5, 6, 4, 8, 14, 10], 7)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [4, 2, 3, 1], 3)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [3, 5, 0, 16, 7, 10], 4)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [14, 5, 2, 19, 1], 4)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [1, 3, 9, 6, 8, 10], 3)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [5, 2, 6, 20], 1)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [12, 2, 3], 1)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [8, 4, -1, 3, 15, 9, 2], 6)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [1, 0, 2, 5, 4, 7, 6, 9, 8], 8)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 5, 0, 16, 8, 7, 12, 10], 7)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [13, 10, 12], 1)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [2, 4], -1)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [15, 1, 12, -1, 20, 5, 4, 2, 8, 7, 10], 9)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [20, 2, 3, 10, 9, 8, 7, 17, 5], 8)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [4, 6, 3, 2, 5, 1], 5)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [10, 2, 12, 6, 1], 4)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [3, 10, 2, 7], 2)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [5, 9, 19, 3], 3)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [1, 5, 4, 2], 3)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [3, 5, 2, 16, 8, 7, 10], 5)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [4, 20, 1], 2)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [19, 17, 4, 3, 21, 2], 5)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [3, 5, 18, 0, 16, 15, 8, 7], 7)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [4, 6, 2, 5, 1], 4)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [13, 4, 2, 1], 3)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [9, 6], 1)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [20, 1, 2, 4, 10, 9, 8, 6, 5], 8)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [1, 3, 5, 16, 4, 2, 8, 7, 10], 7)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [8, 4, 1], 2)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [4, 3, 1, 5], 2)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [8, 7, 4, 15, 9], 4)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [20, 4, 6, 3], 3)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [10, 8, 5, 2, 3, 4, 7, 6], 7)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [1, 5, 4, 2, 6, 8, 10], 3)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [10, 21, 17, 15, 2], 4)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [8, 4, 15, 11, 9], 4)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [19, 13, 3, 2, 1], 4)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [0, 5], -1)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [13, 11, 4, 10, 12], 2)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [20, 5, 1], 2)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [5, 4, 21, 9], 3)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [3, 2, 4, 7, 9, 8, 10], 5)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [1, 3, 5, 4, 0, 6, 8, 7, 10], 7)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [4, 5, 6, 1], 3)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [16, 15], 1)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [0, 2, 3, 10, 9, 8, 6, 1, 5], 7)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [13, 12], 1)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [15, 2, 3, 10, 9, 6, 5], 6)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [13], -1)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [4, 17, 18, 20, 1], 4)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [10, 16, 17, 7, 5, 3, 18, 1], 7)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [3, 6, 9, 12, 15, -1, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20], 13)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [16, 9, 3, 1], 3)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [20, 4, 17, 2, 1], 4)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [19, 4, 3, 12, 2], 4)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [13, 11, 4, 10, 14], 2)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [20, 3, 0, 4, 2, 1], 5)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [21, 1], 1)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [19, 4, 3, 1], 3)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [16, 4, 12, 3], 3)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [19, 4, 10, 8, 9, 11, 1], 6)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [4, 18, 20, 5, 1], 4)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [1, 5, 4, 2, 6, 8], 3)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [1, 3, 6, 8, 7, 10], 4)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [3, 0, 6, 8, 14, 10], 5)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [19, 6, 5], 2)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [1, 4, 16, 15, 18, 11, 6, 8, 10], 6)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [8, 15], -1)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [15, 2, 3, 9, 6, 5], 5)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [4, 8, 19, 16, 3], 4)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [4, 18, 20, 5, 2], 4)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [19, 4, 10, 8, 11, 1], 5)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [12], -1)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [9, 7, 8, 20, 1], 4)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [16, 1], 1)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 10, 2, 9, 3, 18, 8, 4, 13, 6], 9)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [16, 21, 1], 2)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [19, 20, 13, 4, 10, 8, 9, 16], 5)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, 5, 0, 16, 7, 10], 4)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [15, 2, 3, 9, 8, 6, 5], 6)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [7, 4, 3, 15, 9], 4)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [2, 12], -1)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [4, 11, 7], 2)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [5, 4, 17, 2, 1], 4)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [6, 2, 5, 1], 3)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [8, 4, 10, 9, 2], 4)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [6, 12, 2, 3], 2)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [4, 10, 20, 12], 3)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [3, 2, 12, 8, 7, 14, 10], 6)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [1, 3, 14, 5, 4, 0, 17, 15, 16, 10], 9)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [4, 1, 16, 5], 3)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [4, 10, 14, 12], 3)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [1, 0, 5, 4, 10, 7, 6, 9, 8], 8)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [1, 4, 15, 11, 2, 8, 10], 4)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [19, 17, 4, 3, 21, 20, 2], 6)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [10, 11], -1)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1, 5, 4, 6, 8, 7, 10], 5)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 4, 11, 2, 5, 8], 3)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [0, 7, 1, 5, 6, 4, 8, 14, 10], 8)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [19, 4, 10, 8, 11, -1], 5)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [5, 4, 15, 17, 2], 4)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [16, 9, 3, 2, 1], 4)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [20, 19, 4, 12, 2, 1], 5)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [4, 14, 2], 2)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [7, 15], -1)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [1, 5, 6, 8], -1)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [1, 3, 2, 0, 13, 4, 7, 6, 9, 8, 10], 9)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [15, 16, 2, 7, 3, 5, 19], 4)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [17, 5, 9, 19, 3], 4)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [10, 20, 2, 7], 2)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [18, 3], 1)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [16, 0, 6, 8, 14], 1)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, 3, 2, 8], 2)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 3, 2, 5, 14, 4, 16, 10], 7)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [15, 8, 2, 7, 3, 10], 4)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [4, 9, 3, 11, 2, 5, 21], 4)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [1, 10, 2, 9, 3, 18, 8, 4, 6], 7)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [1, 13, 4, 5, 18, 2, 6, 8, 11], 5)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [1, 5, 0, 17, 8, 10], 4)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [8, 20, 19, 4, 3, 2, 1], 6)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [5, 4, 3, 1, 6, 8, 9, 10], 3)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [4, 0, 3, 12, 2, 19, 1], 6)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 3, 4, 2, 6, 8, 7, 9], 6)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [5, 10, 14, 12], 3)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [11, 1, 4], 1)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [1, 20, 6, 2, 21, 8, 10], 5)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [4, 13], -1)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [3, -1, 0, 2, -2], 4)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 2, 3, 4, 5, 6], -1)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [6, 5, 4, 3, 2, 1], 5)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [1, 5, 2, 4, 3], 4)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [4, 2, 1, 3, 11, 7], 5)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [6, 1, 3, 11, 7], 4)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [3, 6, 9, 12, 15, 18, 21, 19, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20], 12)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [1, 2, 3, 10, 9, 8, 7, 5], 7)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [1, 3, 7], -1)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [2, 1, 3, 11, 7], 4)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [0, 2, 3, 10, 9, 8, 6, 5], 7)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [1, 2, 3, 18, 9, 8, 7, 5], 7)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [1, 10, 2, 9, 3, 14, 4, 7, 5, 6], 8)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [1, 2, 4, 18, 9, 8, 7, 5], 7)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [0, 1, 3, 7], -1)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [2, 1, 3, 7], 1)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [10, 9, 8, 1, 2, 4, 7, 6, 5], 8)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [0, 2, 3, 21, 9, 8, 6], 6)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [0, 2, 4, 10, 9, 8, 6, 5], 7)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [1, 10, 2, 9, 14, 7, 5, 6], 6)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [19, 2, 1, 3, 11, 7], 5)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 2, 18, 9, 8, 7], 5)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [2, 3, 11, 7], 3)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [2, 3, 10, 9, 8, 7, 6, 5], 7)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [1, 2, 3, 10, 9, 7, 5], 6)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [18, 1, 3], 1)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [2, 3, 10, 9, 7, 5], 5)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, 2, 3, 18, 9, 8, 7], 6)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [0, 2, 4, 10, 17, 9, 8, 6, 5], 8)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [5, 4, 3, 2, 12], 3)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [18, 1, 20, 3], 3)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [1, 2, 18, 9, 8, 7, 5], 6)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [2, 3, 10, 9, 8, 7, 6], 6)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [1, 2, 18, 10, 7, 5], 5)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [16, 2, 3, 10, 9, 8, 7, 6, 5], 8)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [16, 2, 3, 10, 9, 8, 6], 6)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [5, 14, 3, 2, 12], 3)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [1, 14, 3, 18, 9, 8, 7, 5], 7)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [13, 1, 2, 3, 10, 9, 8, 7, 5], 8)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [4, 2, 1, 19, 5, 6, 7], 4)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [4, 2, 1, 6, 7, 8, 9, 10], 2)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [5, 4, 3, 2, 10, 12], 3)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [4, 2, 3, 1, 19, 5, 6, 7], 5)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [2, 10, 9, 7, 5], 4)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [1, 4, 7], -1)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [4, 3, 2, 1, 6, 8, 9, 10, 7], 8)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [1, 2, 18, 9, 8, 7, 11], 5)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [14, 4, 7], 1)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 3, 10, 9, 8, 7, 5], 6)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [2, 1, 3, 10, 7], 4)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [10, 9, 8, 2, 4, 7, 6, 5], 7)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [1, 3, 0, 10, 9, 8, 6, 15], 6)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [3, 6, 9, 12, 15, 18, 21, 19, 13, 10, 7, 4, 1, 2, 5, 8, 14, 17, 20], 12)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [2, 3, 10, 9, 7, 6], 5)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [18, 1, 21, 20, 3], 4)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [1, 2, 18, 10, 7, 4], 5)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [2, 1, 6, 7, 9, 10], 1)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [11, 2, 18, 10, 7, 4], 5)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [1, 2, 5, 4, 7, 6, 9, 8, 10], 7)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [18, 1, 3, 2], 3)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [2, 3, 10, 9, 8, 6, 5], 6)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [3, 5, 4, 2, 6, 8, 7, 10], 6)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [5, 14, 3, 2, 6, 12], 3)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [2, 1, 3, 11], 1)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [4, 2, 1, 5, 7, 8, 9, 10], 2)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [4, 2, 1, 6, 7, 8, 9, 20, 10], 8)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [4, 2, 1, 5, 7, 9, 10], 2)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [2, 3, 10, 9, 14, 8, 6, 5], 7)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [4, 2, 1, 6, 7, 11, 9], 6)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [1, 2, 4, 18, 9, 3, 13, 7, 5], 8)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [3, 2, 5, 4, 7, 6, 9, 8, 10], 7)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [5, 14, 3, 12], 2)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [19, 2, 0, 3, 11, 7], 5)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [2, 1, 4, 7], 1)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [2, 17, 3, 10, 9, 8, 6, 5], 7)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [2, 17, 11, 3, 10, 9, 8, 6, 5], 8)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [11, 1, 18, 10, 7, 4], 5)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [4, 2, 1, 19, 5, 14, 6, 7], 6)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [4, 3, 2, 1, 6, 7, 8, 11, 10], 8)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [1, 3, 10, 9, 8, 7], 5)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [1, 7], -1)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [4, 2, 19, 5, 6, 7], 3)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [6, 1, 3, 11, 13], 1)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [2, 1, 5, 7, 9, 10], 1)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [16, 2, 3, 11, 7], 4)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [2, 17, 11, 3, 10, 9, 8, 6], 7)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [4, 2, 1, 17, 19, 5, 14, 6, 7], 7)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [1, 2, 8, 3, 10, 9, 7, 5], 7)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [6, 1, 13], 1)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [2, 3, 10, 9, 7], 4)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [11, 3, 10, 9, 7, 5], 5)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [3, 4, 7], -1)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [1, 2, 18, 9, 8, 19], 4)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [12, 1, 10, 2, 9, 3, 14, 4, 7, 5, 6], 9)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [4, 2, 1, 5, 7, 8, 9], 2)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [4, 2, 5, 6, 7], 1)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [2, 4, 7], -1)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [2, 1, 6, 7, 8, 9, 10], 1)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [2, 11, 7], 2)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 10, 2, 9, 3, 8, 7, 5, 6], 7)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [2, 10, 9, 7], 3)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [13, 1, 2, 3, 6, 10, 9, 8, 7, 5], 9)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [2, 3, 10, 5, 8, 7, 6], 6)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [1, 3, 2], 2)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [11, 5, 4, 3, 2, 10, 12], 4)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [0, 2, 4, 10, 17, 9, 8, 5], 7)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [16, 2, 10, 9, 8, 7, 6, 5], 7)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [11, 3, 10, 9, 8, 7, 5], 6)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [1, 4, 3, 7], 2)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [2, 1, 3, 11, 18], 1)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [4, 2, 1, 19, 5, 14, 18, 7], 7)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [2, 17, 4, 7], 2)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [2, 1, 5, 7, 10], 1)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [4, 3, 2, 1, 6, 7, 8, 9, 20, 10], 9)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [14, 1, 3, 7], 1)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [4, 2, 1, 12, 6, 7, 11, 9], 7)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [6, 1, 3, 12, 11, 13], 4)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [2, 18, 10, 6, 4], 4)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [6, 4, 3, 2, 12], 3)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [0, 2, 10, 9, 8, 6, 5], 6)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [4, 2, 1, 5, 7, 9, 10, 3], 7)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [2, 20, 10, 9, 7], 4)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [1, 2, 4, 20, 18, 9, 8, 7, 5], 8)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [13, 1, 2, 3, 10, 9, 8, 7], 7)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [4, 2, 1, 21, 6, 7, 8, 9, 10], 4)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [2, 17, 11, 3, 10, 9, 8, 13, 6, 5], 9)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [18, 1, 21, 3], 3)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [2, 10, 9, 7, 3, 5], 4)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [4, 2, 1, 6, 8, 9, 10], 2)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [4, 3, 2, 1, 6, 7, 8, 9], 3)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [4, 2, 1, 6, 8, 19, 9, 10], 6)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [3, 5, 4, 2, 6, 8, 20, 10], 7)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [4, 17, 1, 5, 7, 8, 9, 10], 2)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [0, 1, 2, 3, 7], -1)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [18, 1, 20, 15], 3)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [4, 2, 1, 5, 7, 14, 8, 9, 10], 6)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [2, 1, 5, 3, 10, 7], 5)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [2, 7], -1)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [18, 1, 14, 3], 3)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [1, 3, 0], 2)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [1, 0, 2, 10, 9, 8, 6, 5], 7)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [10, 0, 7], 1)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [1, 2, 9, 14, 7, 5, 6], 5)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [2, 20, 10, 9, 8, 7, 6], 6)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [1, 5, 4, 2, 6, 12, 7, 10], 6)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [1, 2, 18, 9, 3, 8, 7, 5], 7)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [3, 10, 8, 9, 6, 5], 5)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [4, 7], -1)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [4, 14], -1)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [2, 4, 10, 9, 7, 5], 5)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [2, 0, 5, 3, 10, 7], 5)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [1, 2, 3, 18, 8, 7], 5)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [1, 18, 9, 8, 7], 4)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [6, 20, 10, 9, 7], 4)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [1, 2, 9, 14, 7, 5, 10, 6], 7)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [2, 1, 3, 13], 1)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [2, 10, 9, 7, 6, 5], 5)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [2, 1, 3, 10, 11, 18], 1)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [9, 14, 4, 7], 2)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [1, 2, 17, 3, 18, 9, 8, 7, 5], 8)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [18, 3, 2], 2)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [0, 2, 4, 10, 17, 9, 6, 5], 7)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [3, 2, 18, 10, 6, 4], 5)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [18, 1, 15], 1)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [0, 14, 3, 18, 9, 8, 7, 5], 7)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [4, 2, 1, 6, 8, 13, 19, 9, 10], 7)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [1, 14, 17, 4, 7], 3)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [1, 15, 2, 9, 14, 7, 5, 6], 6)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [13, 11, 3, 6, 10, 9, 8, 7, 5], 8)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [4, 16, 2, 1, 6, 8, 13, 19, 9, 10], 8)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [1, 11, 3, 2], 3)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [3, 1, 6, 8, 9, 10], 1)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [1, 2, 9, 8, 19], 3)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [17, 18, 1, 21, 3], 4)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [13, 1, 2, 3, 10, 9, 7, 5], 7)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [3, 5, 2, 6, 8, 20, 10], 6)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [2, 5, 3, 11, 7], 4)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [2, 1, 6, 7, 8, 9], 1)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [18, 10, 6, 4], 3)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [2, 1, 3, 9], 1)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [0, 2, 4, 10, 17, 9, 5], 6)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [6, 4, 17, 2, 12], 3)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [21, 4, 7], 1)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [18, 1, 6], 1)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [2, 17, 3, 10, 9, 8, 6], 6)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [0, 2, 10, 9, 8, 6], 5)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [2, 1, 5, 18, 10, 7], 5)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [4, 2, 1, 12, 6, 7, 8, 9, 10], 4)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [0, 21, 2, 4, 10, 17, 9, 6, 5], 8)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [0, 2, 10, 16, 17, 9, 8, 5], 7)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [2, 1, 9], 1)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [1, 2, 9, 16, 7, 5, 6], 5)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [2, 1, 5, 0, 7, 10], 3)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [4, 2, 1, 6, 7, 8, 11, 9, 20, 10], 9)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [1, 2, 9, 19], -1)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [0, 10, 2, 9, 3, 14, 4, 7, 5, 6], 8)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [5, 7], -1)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [1, 6], -1)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [4, 2, 1, 19, 5, 14, 18, 12, 7], 8)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [21, 9, 5, 7], 2)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [6, 14, 1, 3, 7], 2)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [1, 2, 3, 9, 8, 6, 5], 6)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [3, 5, 2, 6, 8, 20], 2)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [2, 1, 5, 3, 10, 11, 4, 18], 6)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [1, 5, 7], -1)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [2, 1, 5, 13, 10], 4)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [18, 2, 1, 21, 3], 4)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [1, 19, 2, 5, 4, 7, 9, 8, 10], 7)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [4, 2, 3, 1, 18, 5, 6, 7], 5)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [1, 2, 18, 10, 6, 5], 5)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [17, 1, 2, 18, 9, 8, 7], 6)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [0, 2, 11, 10, 17, 9, 8, 6, 5], 8)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [18, 10, 9, 8, 1, 2, 3, 4, 7, 6, 5], 10)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [4, 2, 1, 5, 7, 14, 9, 10], 6)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [1, 2, 3, 9], -1)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [0, 2, 11, 17, 9, 8, 6, 5], 7)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [15, 10, 0], 2)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [4, 2, 1, 6, 8, 9], 2)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [4, 2, 1, 19, 6, 14, 18, 7], 7)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [13, 1, 2, 3, 6, 10, 9, 8, 7, 11, 5], 10)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [2, 0, 3, 10, 7], 4)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [16, 2, 3, 10, 9, 7, 6, 5], 7)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [9, 3, 7], 1)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [4, 2, 0, 6, 8, 9], 2)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [12, 1, 10, 2, 9, 14, 4, 7, 5, 6], 8)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [0, 2, 3, 4, 10, 17, 9, 8, 5], 8)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [1, 2, 20, 3, 9, 8, 6], 6)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [1, 2, 8, 3, 10, 9, 14, 5], 7)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [4, 2, 19, 5, 6], 3)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [20, 14, 4, 7], 2)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [2, 9, 14, 7, 5, 10, 6], 6)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [2, 3, 10, 9, 8, 7, 5], 6)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [1, 10, 8, 9, 7], 4)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [2, 8, 3, 7], 2)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [1, 13], -1)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [6, 14, 1, 7], 2)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [21, 1, 5, 7], 1)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [3, 18, 10, 6, 4], 4)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [4, 2, 1, 5, 7, 15, 9, 10], 6)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [2, 12, 3, 11, 10, 9, 8, 7, 5], 8)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [2, 3, 10, 9, 1, 7, 5], 6)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [17, 1, 2, 18, 21, 8, 7], 6)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [10, 1, 7], 1)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [18, 20, 14], 2)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [14, 3, 4, 7], 1)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [11, 2, 10, 7, 4], 4)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [4, 1, 3, 5, 6, 7], 1)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [2, 6, 4, 7], 2)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [17, 2, 18, 21, 8, 7], 5)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [0, 1, 6], -1)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [18, 1, 2, 3, 9, 8, 6, 5], 7)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [4, 1, 3, 18, 5, 6, 7], 4)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [1, 10, 2, 9, 14, 7, 4, 6], 6)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [2, 20, 10, 9, 8, 7, 5], 6)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [2, 1, 13], 1)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [2, 12, 11, 10, 9, 8, 7, 5], 7)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [3, 10, 8, 7, 6, 5], 5)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [1, 2, 9, 14, 7, 20, 10, 17], 6)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [4, 1, 6, 7, 5, 9], 4)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [1, 16, 14, 3, 18, 9, 8, 7, 5], 8)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [19, 2, 0, 11, 7], 4)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [1, 0, 2, 10, 8, 6, 5], 6)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [1, 2, 8, 10, 9, 14, 5], 6)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [1, 2, 18, 0, 7, 5], 5)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [18, 10, 6], 2)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [0, 1, 2, 4, 10, 21, 17, 9, 6, 5], 9)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [13, 1, 2, 3, 6, 10, 9, 7, 11], 7)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [1, 2, 10, 6, 5], 4)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [18, 0, 1], 1)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [5, 2, 6, 8, 20], 1)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [4, 2, 1, 5, 19, 8, 9], 5)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [6, 1, 16, 13], 3)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [18, 10, 14, 6, 4], 4)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [6, 1, 3, 11, 5, 7], 4)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [1, 2, 5, 7], -1)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [0, 1, 8, 2, 3, 7], 3)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [1, 9], -1)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [4, 2, 1, 5, 7, 13, 14, 9, 10], 7)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [4, 2, 19, 6], 3)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [2, 6, 14, 1, 7], 3)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [4, 15, 3, 5, 6, 7], 2)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [2, 17, 11, 3, 10, 8, 6, 5], 7)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [1, 3, 12, 10, 9, 8, 6, 15], 6)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [13, 1, 2, 3, 6, 10, 9, 8, 11, 7, 5], 10)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [0, 5, 3, 10, 7], 4)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [4, 2, 1, 5, 7, 9, 21, 10, 3], 8)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [1, 2, 13, 14, 7, 5, 6], 5)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [17, 4, 7], 1)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [1, 10, 2, 3, 8, 4, 7, 5, 6], 7)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [0, 14, 3, 18, 9, 7, 5], 6)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [4, 2, 11, 1, 5, 7, 15, 9, 10], 7)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [0, 2, 4, 17, 9, 5], 5)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [1, 3, 9, 8, 6, 5], 5)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [0, 5, 3, 7, 19, 10], 5)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [19, 2, 1, 8, 3, 11, 7], 6)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [12, 1, 10, 2, 9, 4, 7, 5, 6], 7)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [3, 4, 5, 2, 6, 8, 20], 3)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [4, 3, 2, 6, 7, 8, 11, 9], 7)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [1, 8, 9, 7], 3)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [2, 17, 11, 3, 10, 8, 15, 5], 7)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [1, 2, 9, 14, 7, 5, 0, 6], 6)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [7, 1, 3, 11, 13], 1)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [3, 6, 8, 9, 10], -1)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [3, 4, 2, 1, 6, 7, 8, 9, 20], 3)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [2, 5, 7], -1)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [16, 2, 3, 10, 9, 7, 6, 0, 5], 7)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [2, 1, 3], 1)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [0, -1, 21, 2, 4, 10, 17, 9, 6, 5], 9)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [2, 21, 10, 9, 8, 7, 5], 6)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [17, 18, 1, 21, 2], 4)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [2, 1, 7], 1)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [3, 5, 2, 19, 8, 21], 4)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [2, 1, 6, 5, 7, 10], 3)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [17, 1, 20, 3], 3)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [1, 2, 3, 6, 10, 9, 7, 11], 6)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [1, 10, 7, 5], 3)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [1, 2, 3, 9, 6, 12], 4)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [21, 5, 7], 1)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [21, 4, 1, 5], 2)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [12, 3, 11, 10, 9, 8, 7, 5], 7)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [1, 16, 14, 3, 19, 11, 13, 7, 5], 8)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [4, 1, 5, 7, 9, 10, 3], 6)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [3, 10, 8, 9, 6], 4)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [11, 7], 1)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [1, 3, 9, 8, 5], 4)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [5, 14, 3, 2, 9], 3)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [2, 6, 14, 4, 7], 3)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [1, 5, 3, 10, 11, 4, 18], 5)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [10, 2, 3, 8, 4, 7, 5, 6], 6)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [18, 0, 21, 1], 3)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [1, 3, 20], -1)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [18, 12, 3], 2)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [0, 2, 16, 7], 3)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [19, 2, 1, 3, 12, 10, 11, 7], 7)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [2, 6, 4], 2)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [4, 1, 5, 7, 8, 9], 1)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [1, 4], -1)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [14, 4, 17, 1, 5, 7, 8, 9, 10], 3)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [19, 1, 0, 11, 7], 4)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [4, 2, 1, 17, 19, 5, 14, 6], 7)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [14, 7], 1)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [14, 3, 2, 12], 2)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [10, 2, 11, 7], 3)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [2, 1, 6, 7, 8, 20, 10], 6)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [1, 3, 5, 4, 2, 6, 8, 7, 14, 10], 9)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [1, 9, 7], 2)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [14, 9, 1, 20, 15], 4)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [1, 20, 9, 8, 6], 4)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [0, 2, 10, 16, 17, 19, 9, 8, 5], 8)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [1, 8, 3, 10, 9, 7, 5], 6)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [1, 2, 4, 10, 17, 9, 6, 5], 7)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [1, 8, 9], -1)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [17, 1, 2, 18, 9, 8, 3, 7], 6)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [2, 1, 6, 7, 8, 20, 5, 10], 6)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [1, 5, 16, 7, 9, 10, 3], 6)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [0, 4, 17, 1, 5, 7, 8, 19, 10], 8)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [5, 2, 6, 12, 8, 20], 4)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [5, 3, 2, 1, 6, 7, 8, 9, 20, 10], 9)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [4, 2, 1, 6, 8, 13, 9, 10], 6)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [1, 2, 5, 4, 7, 6, 9, 8, 12], 7)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [1, -1, 3, 6, 10, 9, 7], 6)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [1, 5, 4, 7, 6, 8, 12, 2], 7)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [4, 3, 2, 1, 6, 7, 8, 11, 9, 10], 8)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [1, 2, 18, 9, 19], 3)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [2, 8, 5, 3, 7], 3)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [4, 2, 1, 3, 5, 6, 12, 7], 7)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [2, 1, 7, 10], 1)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [3, 5, 4, 2, 6, 9, 20, 10], 7)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [6, 19, 2, 11, 7], 4)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [10, 1, 17, 7], 3)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [13, 1, 2, 3, 6, 10, 9, 8, 5], 8)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [10, 8, 9, 7], 3)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [1, 4, 12], -1)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [4, 2, 0, 6, 7, 8, 9, 10], 2)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [2, 14, 11, 3, 10, 9, 8, 6, 5], 8)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [2, 1, 3, 11, 12, 7], 5)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [16, 2, 3, 10, 9, 8, 14, 6], 7)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [6, 4], 1)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [0, 14, 3, 18, 9, 7], 5)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [1, 2, 3, 18, 9, 6, 5], 6)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [2, 12, 0, 11, 10, 9, 8, 7, 5], 8)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [13, 11, 3, 6, 10, 9, 8, 5], 7)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [4, 1, 18, 5, 6, 7], 3)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [10, 18, 2, 3, 8, 4, 7, 5, 6], 7)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [18, 20, 3], 2)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [3, 14, 4, 7], 2)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [5, 14, 11, 3, 2, 12], 4)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [8, 1, 20, 3], 3)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [2, 1, 6, 7, 8, 10], 1)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [2, 6, 5, 7, 10], 2)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [1, 3, 9], -1)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [2, 20, 10, 7, 4], 4)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [18, 2, 1, 21], 2)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [4, 3, 1, 6, 8, 13, 19, 9, 10], 7)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [8, 1, 5, 3, 10, 7], 5)
    puts "ok 973 HEP_OK_TOKEN"
  end
end
