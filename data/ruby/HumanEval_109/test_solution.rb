require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, arr, expected)
    got = move_one_ball(arr)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [3, 4, 5, 1, 2], true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [3, 5, 10, 1, 2], true)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [4, 3, 1, 2], false)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [3, 5, 4, 1, 2], false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [], true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1], true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [5, 6, 7, 8, 1, 2, 3, 4], true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [1, 2, 3, 4, 5, 6, 7, 8], true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [8, 7, 6, 5, 4, 3, 2, 1], false)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [2, 1], true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [4, 3, 2, 1], false)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [9, 7, 8, 6, 4, 5, 3, 1, 2], false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [3, 2, 1, 4, 5], false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, 2, 3, 4, 5], true)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [5, 4, 3, 2, 1], false)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [5, 6, 7, 8, 1, 2, 4], true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [5, 4, 3, 2], false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [8, 7, 6, 5, 4, 2, 1], false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [9, 2, 1], false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [1, 2, 3, 4], true)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [5, 6, 8, 1, 2, 4], true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [6, 7, 8, 1, 2, 3, 4], true)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [9, 2, 6], true)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [5, 6, 8, 2, 4], true)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [4, 3, 2], false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [86, 5, 9, 2, 4], false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [9, 5, 2, 6], false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [8, 7, 6, 5, 3, 1], false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [1, 2, 3], true)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [86, 5, 2, 4], false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [8, 7, 6, 5, 3, 2], false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [7, 8, 6, 4, 5, 3, 1, 2], false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [4, 1], true)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [8, 1], true)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [3, 2, 1], false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [4, 3], true)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [2, 1, 4, 5], false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [9, 7, 8, 5, 4, 3, 1, 2], false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [7, 6, 5, 4, 2, 1], false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [9, 4, 1], false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [86, 5, 2], false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [6, 2, 1, 4], false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [8], true)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [3], true)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [4], true)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [1, 3], true)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [7, 5, 4, 3], false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [2], true)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [3, 5, 1], true)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [3, 4], true)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [3, 2, 4, 5], false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [1, 2], true)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [2, 3, 1, 4, 5], false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [13], true)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [86, 7, 6, 5, 4, 2, 1], false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [2, 3, 1, 5], false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [8, 7, 5, 3, 2], false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [5, 2], true)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [2, 4, 5], true)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [8, 2, 1, 4, 5], false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [9, 7, 6, 4, 5, 3, 1, 2], false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [5, 8, 2, 4], true)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [9, 7, 8, 5, 4, 86, 3, 1, 2], false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [2, 8, 7, 6, 5, 3, 1], false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [2, 6, 9], true)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [9, 2], true)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [9, 7, 8, 5, 4, 6, 1, 2], false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [7, 6, 4, 5, 3, 1, 2], false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [3, 2, 6, 9], false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [1, 3, 2, 6], false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [5, 6, 7, 8, 1, 2, 3], true)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [9, 7, 13, 5, 4, 6, 1, 2], false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [8, 7, 13, 6, 2], false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [8, 7, 6, 3, 2], false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [5, 6, 8, 7, 2, 3], false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [1, 7, 3], false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [3, 5], true)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [6, 7, 8, 1, 3, 4], true)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [6, 7, 8, 1, 2, 4], true)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [9, 6, 7, 8, 1, 2, 3], false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [8, 7, 14, 6, 2], false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [3, 2], true)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [86, 4, 1], false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [8, 7, 2, 6, 5, 3], false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [5, 6, 8, 7, 2, 4], false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [6, 8, 7, 13, 86], false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [5, 3, 2, 6, 7, 1, 8, 4], false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [1, 3, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [1, 4, 7, 8, 5, 3, 2, 6], false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [1, 2, 3, 4, 5, 6, 7, 9, 8], false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [1, 3, 2, 5, 4, 7, 6, 9, 8], false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [-2, 0, 2, 1, 3, 8, 7, 6, 5, 4], false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [10, 9, 8, 7, 6, 5, 4, 3, 2, 1], false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [0, 1, 6, 2, 5, 8, 7, 4, 3], false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [5, 3, 2, 6, 7, 1, 4], false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [1, 3, 2, 4, 7, 6, 9, 8], false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [1, 3, 2, 4, 7, 6, 9, 11, 8], false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [1, 3, 2, 4, 7, 6, 9, 0, 8], false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [5, 3, 6, 7, 1, 8, 4], false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [1, -2, 7, 8, 5, 3, 2, 6], false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [1, 3, 5, 7, 9, 2, 4, 6, 8, 10, 12], false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [0, 1, 6, 2, 5, 8, 7, 3], false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [1, -2, 7, 8, 5, 3, 6], false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [5, 3, 6, 7, 0, 8, 4], false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [1, 3, 2, 4, 6, 9, 0, 8], false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [0, 1, 6, 5, 8, 7, 4, 3], false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [1, 3, 4, 5, 6, 7, 8], true)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 3, 5, 7, 9, 11, 2, 4, 6, 8, 10, 13], false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [3, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [1, 3, 5, 7, 10, 11, 2, 4, 6, 8, 12], false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [5, 7, 9, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [4, 7, 8, 5, 3, 2, 6], false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [1, 4, 5, 6, 7, 8], true)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 3, 0, 7, 9, 11, 2, 4, 6, 8, 10, 13], false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [5, 2, 6, 1, 8, 4], false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 3, 2, 4, 7, 6, 11, 8], false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [1, 4, 5, 6, 7], true)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 2, 4, 7, 6], false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [9, 5, 7, 10, 11, 2, 4, 6, 8, 12], false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [3, 2, 7, 4, 6, 9, 0, 8], false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 3, 2, 4, 6, 9, -1, 0, 8], false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [11, 1, 0, 5, 6, 7, 8], false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [3, 5, 7, 9, 11, 2, 4, 6, 8, 10], false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 3, 2, 4, 6, -1, 0, 8], false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [3, 2, 4, 6, -1, 0, 8, 1], false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 3, 2, 4, 6, 9, 8], false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [2, 5, 4, 7, 6, 9, 8], false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [-2, 0, 2, 1, 3, 8, 6, 5, 4], false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [1, 4, 5, 3, 6, 7], false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [7, 1, 3, 2, 4, 6, -1, 0, 8], false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [5, 3, 2, 6, 8, 1, 4], false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [10, 0, 1, 6, 2, 5, -1, 8, 7, 3], false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [5, 3, 6, 7, 1, 4], false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [8, 7, 6, 5, 4, 3, 2], false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, -2, 7, 4, 3, 2, 6], false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [5, 3, 6, 7, 1, 8], false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [5, 3, 6, 0, 8], false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, -2, 11, 8, 5, 3, 2, 6], false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [3, 5, 7, 10, 13, 11, 2, 4, 6, 8, 12], false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [1, 3, 2, 4, 7, 9, 0, 8], false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, 3, 2, 4, 7, 6, 9], false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [5, 7, 9, 2, 4, 6, 8, 10, 12], false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [8, 7, 5, 4, 2, 1], false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [0, 1, 6, 5, 2, 8, 7, 4, 3], false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [1, 5, 2, 4, 7, 6, 9], false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [5, 3, 0, 8], false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [4, 8, 5, 3, 2, 6], false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [1, 2, 3, 4, 5, 6, 9, 8], false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [5, 3, 2, 6, 7, 8, 1, 4], false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [5, 7, 9, 11, 2, 6, 8, 10, 12], false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [0, 1, 6, 8, 7, 4, 3], false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [5, 2, 6, 1, 7, 4], false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [5, 3, 6, 2, 1, 8, 4], false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [10, 5, 3, 6, 7, 1, 4], false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [1, 3, 2, 4, 7, 6, 9, 12, 8], false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1, 3, 5, 7, 11, 2, 4, 8, 12], false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [1, 3, 2, 7, 6, 9, 11, 8], false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, 3, 5, 11, 2, 4, 8, 12], false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [1, 11, 8, 5, 3, 2, 6], false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [5, 7, 9, 11, 2, 4, 6, 8, 10], false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [1, 3, 5, 7, 11, 2, 8, 6, 12], false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [1, 3, 5, 4, 7, 6, 9, 8], false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 8, 5, 3, 2, 6], false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [10, 1, -2, 7, 3, 5, 2, 6], false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [5, 7, 9, 3, 2, 4, 6, 8, 10, 12], false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, 4, 7, 6], false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [5, 7, 11, 2, 6, 8, 10, 12], false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, -2, 6, 8, 5, 3, 2, 13], false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [0, 1, 6, 2, 5, 8, 7, 13, 3], false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [1, 4, 6], true)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [1, -2, 8, 5, 3, 2], false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [4, 6], true)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [4, 5, 3, 6, 8], false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [3, 5, 7, 10, 13, 11, 2, 4, 8, 12], false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [3, 5, 7, 9, 11, 2, 4, 6, 10, 13], false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [7, 6], true)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [-2, 11, 8, 5, 3, 2, 6], false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [5, 12, 6, 7, 1, 8, 4], false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [3, 11, 6], false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [5, 3, 2, 6, 7, 0, 4], false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, 3, 5, 7, 11, 2, 10, 4, 8, 12], false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [5, 2, 10, 1, 4], false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [3, 2, 7, 4, 6, 9, 0], false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [3, 5, 4, 7, 6, 8], false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [5, 3, 6, 7, 4], false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [4, 5, 7, 3, 6, 8], false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [3, 2, 4, 6, 9, 0, 8], false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [10, 3, 6, 7, 1, 4], false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [5, 3, 6, 7, 0, 8], false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [3, 8, 7, 5, 4, 2], false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [10, 2, 3, 6, 7, 1, 12, 4], false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [4, 8, 5, 3, 2], false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [8, 1, 2, 4, 7, 6], false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [5, 3, 6, 1, 12, 7, 4], false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [-2, 3, 2, 4, 6, -1, 0, 8], false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [5, 2, 7, 1, 3], false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [11, 1, 0, 5, 6, 10, 7, 8], false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 3, 2, 4, 6, -1, 0, -2], false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [5, 3, 6, 7, 0, 8, 4, 2], false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 5, 11, 2, 4, 8, 12], false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [5, 3, 7, 1, 8, 6], false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [8, 7, 6, 11, 4, 3, 2, 1], false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [5, 3, 2, 6, 7, 0, 10], false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [5, 7, 9, 11, 2, 4, 8, 10, 12], false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [5, 2, 1, 3], false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [11, 8, 5, 3, 2, 6], false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [3, 11, 0, 6], false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [1, 5, 3, 0, 8], false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [1, 4, 5, 6, 8], true)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [11, 1, 0, 6, 10, 7, 8], false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [1, 4, 5, 3, 6], false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [1, 3, 4, 5, 6, 8], true)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [55, 22, 7, 10], false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [-1, 8, 6, 7, 1, 4, 3], false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [7, 6, 11, 4, 3, 2, 1], false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [5, 1, 3], true)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [1, 3, 4, 5, 6, 2, 8], false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [1, 3, 11, 4, 8, 12], false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [11, 6], true)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [8, 14, 7, 13, 6, 5, 2, 1], false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [3, 5, 7, 11, 2, 10, 4, 8, 12], false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [0, 1, 4, 6], true)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [11, 13, 1, 0, 6, 10, 7, 8], false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [5, 2, 8, 6, 1, 22, 4], false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [9, 5, 7, 11, 2, 4, 6, 8, 12], false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [3, 5, 7, 9, 11, 2, 6, 10, 8], false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [1, 5, 4, 7, 6, 9], false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [11, 13, 1, 6, 10, 8], false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, 3, 5, 9, 7, 10, 11, 2, 4, 6, 8, 12], false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [3, 5, 7, 9, 11, 2, 4, 6, 8, 0, 12], false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [5, 3, 6, 4, 1, 8], false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [5, 3, 6, 1, 14, 7, 4], false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [5, 3], true)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [-2, 7, 8, 5, 3, 2, 6], false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [11, 13, 6], true)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [-2, 3, 1, 4, 6, -1, 0, 8], false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, -2, 11, 8, 5, 3, 2], false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [1, 0, 6, 10, 3, 8], false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [0, 1, 6, 5, 2, 7, 4, 3], false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [3, 5, 7, 9, 11, 2, 10, 14, 8], false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [-2, 3, 1, 4, 6, -1, 0], false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [5, 3, 6, 7], false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [6, 2, 1, 3], false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [1, 3, 5, 7, 9, 11, 55, 4, 6, 8, 10, 12], false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [10, 3, 7, 1, 4], false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [0, 13, 1, 6, 2, 5, 8, 7, 3], false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, 3, 2, 5, -2, 4, 7, 6, 9, 8], false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [5, 7, 9, 11, 2, 4, 6, 8, 12], false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [3, 4, 5, 6, 2, 8], false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [6], true)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [3, 2, 4, 7, 6, 11, 8], false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [3, 5, 7, 9, 11, 2, 6, 8, 10, 12], false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [1, 2, 0, 7, 6, 4], false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [5, 6, 1, 8, 4], false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [2, 7, 1, 8, 6], false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [5, 2, 4, 7, 6, 9], false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [3, 5, 7, 9, 11, 2, 10, 14], false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [3, 22, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [55, 22, 7], false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [3, 55, 0, 6], false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [3, 2, 4, 7, 9, 0, 8], false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [8, 1, 2, 3, 7, 6], false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [5, 3, 7, 8, 6], false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [5, 0, 6, 7, 13, 11, 4], false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [3, 2, 4, 7, 6, 8], false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 2, 4, 6, 9, 8], false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [5, 7, 9, 2, 6, 8, 10, 12], false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [0, 1, 6, 2, 5, 9, 7, 13, 3], false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [3, 7, 1, 8], false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [9, 4, 5], true)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [1, 4, 5, 6], true)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [1, 3, 0, 7, 9, 11, 2, 4, 6, 10, 13], false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1, 3, 2, 5, 7, 6, 9, 11, 8], false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [12, 5, 2, 6, 1], false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [22, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [8, 5, 2, 7, 1, 3], false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [5, 7, 2, 6, 8, 10], false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [0, 1, 2, 5, 8, 7, 3], false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [0, 6, 8, 7, 4, 3], false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [1, 5, 4, 7, 6], false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [1, 3, 2, 4, 6, 14, -1, 0, 8], false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [1, 3, 5, 7, 11, 2, 10, 4, 8], false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [8, 5, 14, 7, 1, 3], false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [3, 4, 6, -1, 0, 8, 1], false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [8, 7, 6, 5, 3, 2, 1], false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [8, 6, 5, 3, 2, 1], false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [-2, 2, 1, 3, 8, 7, 6, 5, 4], false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [3, 6, 7, 0, 8], false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [1, 3, 2, 4, 9, 8], false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, 3, 4, 7, 6, 9, 12, 8], false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [3, 2, 4, 7, 6, 9], false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 2, 4, 9, 8], false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [11, 13, 6, 10, 8], false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [1, 8, 4, 3, 2, 6, 5], false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [4, 3, 7, 1, 8, 6], false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [1, 2, 3, 5, 4, 7, 6, 9, 8], false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [0, 1, 6, 2, 5, 9, 7, 13, 12, 3], false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [9, 4, 22, 5], false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [5, 7, 9, 11, 2, 4, 6, 8, 13, 10], false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [55, 21, 7], false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [5, 3, 7, 8, 10], false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [8, 7, 6], false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [5, 3, 6, -1, 7, 0, 8, 4], false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [5, 2, 14, 6, 7, 0, 10], false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [-2, 0, 2, 1, 3, 7, 6, 5, 4], false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [1, 3, 5, 7, 11, 8, 6, 12], false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [8, 10, 7, 6, 5, 4, 3, 2], false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [1, 2, 6, 9, 8], false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [22, 5, 3, 6, 7], false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [8, 7, -1, 11, 4, 3, 2, 1], false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [3, 6, 7, 0, 5, 8, 4], false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [5, 2, 6, 1, 7], false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [13, 3, 5, 7, 9, 11, 2, 6, 8, 10, 12], false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, -2, 8, 5, 3, 2, -1], false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [3, 2, 4, -1, 0, 8, 1], false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, 3, 5, 7, 11, 2, 10, 4, 6], false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [-2, 4, 6, -1, 0], false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [5, 3, 8, 6], false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [8, 19, 6, 89, 7], false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [11, 1, 0, 6, 10, 7], false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [5, 7, 1, 9, 11, 2, 6, 8, 10, 12], false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [6, 3], true)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [1, 4, 5, 6, 12, 8], false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [1, 0, 6, 3, 8], false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [7, 3, 2, 4, 6, 9, -1, 0, 8], false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [-2, 3, 7, 8, 6], false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [3, 6, -1, 0, 8, 1], false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [5, 3, 2, 7, 1, 8, 4], false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [1, 10, 4, 5, 6, 7, 8], false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [4, 8, 5, 55, 3, 6], false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [-2, 3, 10, 4, 6, -1, 0, 8], false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [1, -2, 11, 5, 3, 2], false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [3, 2, 4, 6, 9, 8], false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [10, 3, 6, 8, 1, 4], false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [1, 3, 2, 4, 21, 7, 6, 11, 8], false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [-2, 0, 2, 3, 8, 5, 4], false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [1, 3, 11, 4, 8, -1], false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [3, 2, 4, 9, 0, 8], false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [1, 5, 3, 2, 6], false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [10, 0, 1, 6, 2, 5, 8, 7, 3], false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [8, 1, 2, 3, 7], true)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [5, 3, 2, 11, 1, 8, 4], false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [3, 6, 0, 5, 8, 4], false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [1, 5, 3, 0, 9], false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [1, 13, 7, 4, 3, 2, 6], false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [5, 3, 6, 1, 7, 4], false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [5, 3, 6, 7, 1, 8, 10, 4, 9], false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [7, 1, 3, 2, 4, 6, -1, 8], false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [0, 8, 1, 6, 2, 5, 9, 7, 13, 3], false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [1, 4, 7], true)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [2, 3, 4, 5, 6, 9, 8], false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [14, 0, 6, 8], true)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [3, 10, 4, 6, -1, 0, 8], false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [1, 4, 6, 7], true)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [5, 3, 6, 2, 10, 4], false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [5, 2, 3], true)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [5, 3, 6, 7, 0, 9, 4, 2], false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [3, 7, 9, 11, 2, 10, 14, 8], false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [5, 3, 7], false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [1, 3, 2, 14, 7, 6, 9, 8], false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [1, 2, 5, 4, 7, 19, 9, 8], false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [1, 3, 2, 14, 6, 9, 8], false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [5, 3, 6, 7, -2], false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [5, 0, 9, 11, 2, 6, 8, 10, 12], false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 8, 5, 3, 2, -1], false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [11, 13], true)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [5, 3, 9, 6], false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [5, 2, 4, 10, 6, 9], false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [1, 4, 11, 6], false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [-2, 2, 1, 8, 7, 6, 5, 4], false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [3, 5, 7, 10, 13, 11, 2, 4, 9, 12], false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [3, 4, 8, 12], true)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [21], true)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [-2, 11, 8, 5, 21, 3, 2, 6], false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [55, 22, 10], false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [1, 7, 8, 5, 3, 2, 6], false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [3, 5, 4, 6, 8], false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, 13, 7, -2, 3, 2, 6], false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [3, 4, 8], true)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [55, 7, 10], true)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [3, 2, 7, 6, 9, 0], false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [3, 2, 4, 7, 5, 6, 11, 8], false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [11, 0, 13, 1, 6, 10, 8], false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [-2, 11, 8, 5, 21, 3, 2], false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [0, 1, 6, 14, 7, 4, 3], false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [55, 21, 8, 7], false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [2, 12, 6], false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [5, 3, 7, 13, 8, 10], false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [5, 2, 4, 10, 8, 9], false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [10, 3, 1, 4], false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [3, 2, 4, 6, 0, 8], false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [3, 2, 4, 7, 6, 1, 11, 8], false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [1, 3, 2, 4, 21, 7, 6, 8], false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [1, 5, 0, 6, 7], false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [12, 3, 11, 6], false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [3, 5, 7, 9, 11, 1, 6, 10, 8], false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [3, 4, 6, -1, 19, 8, 1], false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [10, 1, 6, 2, 5, 8, 7, 3], false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [11, 89, 8, 5, 3, 2, 6], false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [5, 7, 9, 11, 6, 8, 10, 12], false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [3, 6, 0, 7, 5, 8, 4], false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [5, 7, 9, 11, 2, 4, 6, 8, 0, 12], false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [4, 5, 14, 6, 8], false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [2, 6, 1, 8, 4], false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [0, 1, 6, 5, 9, 7, 13, 3], false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [5, 13, 3, 8, 6], false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [3, 5, 7, 8, 10, 13, 11, 2, 4, 9, 12], false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [1, 3, 4, 5, 6, 9], true)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [1, 3, 9, 7, 10, 11, 2, 4, 6, 8, 12], false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [5, 1, 9, 11, 2, 6, 8, 10, 12], false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 3, 2, 4, 14, -1, 0, 8], false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [1, 55, 5, 2, 0, 9], false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [1, 4, 7, 9], true)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [5, 3, 55, 7, 0, 8, 4, 2], false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [12, 0, 1, 5, 8, 7, 10], false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [4, 3, 6, 7, 1, 8], false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [89, 5, 3, 6, 7, 1, 8], false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [5, 2, 8, 6], false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [7, 2, 4, 6, -1, 0, 8], false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [3, 2, 4, 7, 89, 8], false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [3, 14], true)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1, 3, 2, 7, 6, 9], false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [1, 3, 2, -2, 14, 7, 6, 9, 8], false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [4, 8, 5, 55, 2, 6], false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [4, 5, 55, 6, 8], false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [55, 22, 4, 10], false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [0, 1, 6, 2, 5, 9, 7, -1, 13, 3], false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [7, 1, 3, -2, 4, 6, -1, 8], false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [5, 3, 6, 1, 0, 14, 7, 4], false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [4, 89, 5, 3, 6, 7, 1, 8], false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [3, 4, 9, 0, 8], false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [3, 2, 4, 6, 11, 8], false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [5, 6, 1, 8, 3], false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [0, 2, 5, 8, 7, 13, 3], false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, 3, 11, 4, 8, 89], false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [22, 4, 5, 55, 6, 8], false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [1, 4, 5, 6, 12, 13, 8], false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [8, 3, 4, 5, 6, 9], false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [3, 5, 7, 10, -2, 11, 2, 4, 8, 12], false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [8, 3, 2, 6], false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [5, 7], true)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [8, 14, 7, 13, 6, 5, 2], false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [1, 3, 5, 9, 7, 10, 11, 2, 13, 4, 6, 8, 12], false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [7, 4], true)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [55, 21, 2, 8, 7], false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [1, 3, 7, 11, 2, 10, 4, 8], false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [4, 6, 5], false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [0, 13, 1, 4, 6, 2, 5, 8, 7, 3], false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [5, 1, 0, 6, 10, 3, 8], false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [1, 4, 14, 5, 6], false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [9, 5, 7, 10, 11, 2, 19, 6, 8, 12], false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [1, 3, 11, 4, 19, 8, 12], false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [5, 2, 6, 1, 0, 3], false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [1, 3, 2, 4, 6, 9], false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [2, 10, 1, 4], false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [1, 5, 2, 0, 9], false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [1, 12, 8, 5, 3, 2, 6], false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [5, 3, 7, 13, 10], false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [5, 2, 4, 10, 9], false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [1, 6, 3, 2, 4, 14, -1, 0, 8], false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [1, 4, 7, 8, 5, 3, 2], false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [0, 1, 6, 14, 2, 10, 8, 7, 3], false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [5, 3, 2, 7, 8, 4, 1], false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [1, 3, 2, 4, 7, 9, 11, 8], false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [55, 2, 8, 7], false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [0, 6, 4, 1, 8], false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [-2, 11, 5, 3, 2, 6], false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [55, 2, 89, 7], false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [1, 3, 11, 4, 8, 0, 89], false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [8, 5, 13, 2, 7, 1, 3], false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [5, 55, 7, 0, 8, 4, 2], false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [7, 1, 3, -2, 4, 6, 8], false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [1, 3, 5, 7, 11, 4, 8, 12], false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [10, 14, 8, 7, 6, 5, 4, 3, 2, 1], false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [12, 3, 11, 13, 8], false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [5, 3, 2, 7, 14, 1, 8, 4], false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [7, 5], true)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [1, 4, 5, 9, 3, 6], false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [12, 6, 7, 1, 8, 4], false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [1, 3, 4, 8, 89], true)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [11, 1, 0, 6, 7, 8], false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [1, 2, 3, 5, 6, 7, 8], true)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [3, 4, 6, -1, -2, 0], false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [-2, 3, 1, 4, 13, -1, 0], false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [5, -1, 3], true)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [0, 1, 6, 2, 5, 8, 7, 4], false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [0, 1, 6, 2, 5, 9, 7, 11, -2, 3], false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [8, 2, 3, 7, 6], false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [5, 0, 2, 10, 1, 4], false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [5, 3, 55, 2, 6, 7, 4], false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [5, 3, 6, 7, 0, 89, 8, 4], false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [-2, 2, 1, 3, 89, 7, 6, 5, 19, 4], false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [1, 3, 2, 19, 4, 7, 6, 11, 8], false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [4, 5, 6, 1, 2, 3], true)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [2, 3, 1], true)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [1, 3, 2], false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50], true)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [50, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [1, 2, 3, 4, 5, -2, 7, 9, 8], false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [1, 2, 4, -2, 7, 9, 8], false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [7, 6, 5, 4, 3, 2, 1], false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [1, 2, 3, 4, 5, 6, 11, 8], false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [-2, 0, 2, 1, 3, 8, 7, 6, 4], false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [2, 3, 4, -2, 7, 9, 8], false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [1, 2, 3, 4, 5, -2, 6, 11, 8], false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [1, 4, 7, 8, 9, 5, 3, 2, 6], false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [1, 4, -2, 7, 9, 8], false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [1, 3, 5, 7, 6, 9, 8], false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [5, 3, 2, 9, 7, 1, 8, 4], false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [1, 3, 5, 7, 6, 9], false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [1, 2, 4, 9, 7, 0, 8], false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [9, 1, 6, 2, 5, 8, 7, 4, 3], false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, 2, 3, 4, 5, -2, 9, 8], false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [1, 7, 2, 3, 4, 5, 6, 8], false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [1, 2, 4, 7, 9, 8], false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [3, 5, 7, 6, 8, 11, 12, 9], false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [3, 5, 7, 6, 8, 11, 12, 4], false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [1, 2, 3, 4, 5, 6, 8], true)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [1, 2, 4, 0, -2, 7, 9, 8], false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [8, 7, 5, 4, 3, 2, 1], false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [5, 3, 2, 9, 7, 10, 1, 8, 4], false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [9, 1, 6, 2, 8, 7, 4, 3], false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [10, 9, 8, 7, 6, 5, -2, 2, 1], false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [1, 3, 5, 4, 7, 6, 9], false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [1, 2, 3, 4, 11, 5, 6, 7, 9, 8], false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [1, 2, 4, 5, 6, 7, 8], true)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [1, 2, 4, 9, 0, 8], false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 3, 4, 5, -2, 6, 11, 8], false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [2, 3, 5, -2, 7, 9, 8], false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [1, 2, 7, 4, 5, -2, 6, 11, 8], false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [8, 7, 5, 3, 0, 2, 1], false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [8, 7, 5, 10, 0, 2, 1], false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [1, 2, 4, 0, -2, 7, 8], false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [10, 9, 8, 7, 6, -2, 2, 1], false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [-2, 1, 2, 5, 4, 7, 6, 9, 8], false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [5, 2, 7, 10, 1, 8, 4, 9], false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [1, 2, 7, 0, 8], false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [10, 1, 2, 4, -2, 7, 9, 8], false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [5, 7, 6, 8, 11, 12, 4], false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, 2, -2, 7, 9, 6], false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [4, 5, 7, 6, 8, 11, 12, 10], false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [10, 1, 2, 5, -2, 7, 9, 8], false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [5, 2, 7, 10, 1, 8, 4], false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 4, 8, 9, 5, 3, 2, 6], false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [5, 7, 6, 8, 11, 12, 10], false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [8, 7, 5, 10, 0, 2], false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [1, 2, 7, 8], true)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [1, 2, 7, 0], true)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [8, 7, 5, 3, 10, 0, 2], false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 4, 8, 5, 3], false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [1, 2, 4, -2, 7, 10, 8], false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [5, 7, 6, 8, 3, 11, 10], false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [1, 3, 5, 7, 2, 9], false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [10, 9, 8, 7, 6, -2, 4, 2, 1], false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [1, 2, 3, 10, 4, 11, 5, 6, 7, 9, 8], false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [1, 2, 4, 7, 0, 8], false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [1, 2, 0, 3, 4, 5, -2, 6, 11, 8], false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [5, 7, 6, 11, 10], false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [1, 4, 5, 7, 6, 9], false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [8, 6, 5, 4, 3, 2, 1], false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [1, 3, 4, 5, 6, 11, 8], false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [3, 5, 6, 8, 11, 12, 9], false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [7, 6, 5, 4, 3, 12, 1], false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [5, 7, 9, 10, 1, 8, 4], false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, 3, 6, 7, 9, 8], false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [9, 0, 1, 12, 6, 2, 5, 8, 7, 4, 3], false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [1, 3, 4, 7, 0], true)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [1, 2, 3, 4, 5, -2, 7, 8], false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [1, 2, 4, 12, 7, 0, 8], false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [2, 3, 4, 5, 6, -2, 7, 8], false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [9, 1, 6, 5, 8, 7, 4, 3], false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [3, 5, 7, 6, 1, 8, 11, 12, 4], false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [3, 5, 7, 8, 11, 12, 4], false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [8, 7, 5, 4, 3, 2, 0, 1], false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 2, 4, 5, 6, 7, -2], true)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [8, 7, 5, 3, 0, 2], false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [-2, 0, 2, 1, 8, 7, 6, 5, 4], false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [1, 9, 3, 4, 5, -2, 6, 11, 8], false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [0, 1, 12, 6, 2, 5, 8, 7, 4, 3], false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [8, 6, 5, 10, 0, 2], false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 3, 5, 7, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [9, 0, 1, 12, 6, 2, 8, 7, 4, 3], false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [11, 1, 3, 4, 7, 0], false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [-2, 2, 5, 4, 7, 6, 9, 8], false)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [1, 3, 2, 5, 4, 7, 9, 8], false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [8, 6, 1, 5, 10, 0, 2], false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [1, 2, 5, 7, 9, 6, 8], false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [-2, 0, -1, 2, 1, 8, 7, 6, 5, 4], false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [9, 0, 1, 12, 6, 11, 5, 8, 7, 4, 3], false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [7, 6, 5, 3, 12, 1], false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [1, 3, 2, 5, 4, 7, 8], false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [5, 3, 2, 9, 1, 8, 4], false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [-2, 0, 2, 1, 3, 10, 7, 6, 4], false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, 12, 3, 4, 7, 0], false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [9, 0, 1, 12, 6, 5, 8, 7, 4, 3], false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [5, 3, 2, 9, 7, 10, 1, 12, 8, 4], false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [-2, 2, 5, 4, 7, 6, 9], false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [10, 1, -1, 4, -2, 7, 9, 8], false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [9, 0, 1, 12, 6, 11, 5, 8, 7, 3], false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [10, 5, 4, 7, 6, 9], false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 4, 5, 7, 6, 8, 9], false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [7, 6, 5, 3, 12], false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [7, 8, 6, 1, 5, 10, 0, 2], false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [8, 7, 5, 0, 2], false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [8, 7, 5, 3, 0, 1], false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [1, 4, 8, 5, 3, 2], false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [5, 3, 2, 6, 7, 1, 0, 8, 4], false)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [5, 3, 2, 9, 8, 4], false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [7, 6, 5, 3], false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [9, 1, 6, 2, 5, -2, 8, 7, 4, 3], false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [3, 6, 10, 11, 12, 9, 5], false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [5, 11, 2, 7, 10, 1, 8, 4, 9], false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [1, 2, 5, 7, 9, 8], false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [1, 3, 4, 5, -2, 6, 2, 11, 8], false)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [3, 6, 10, 11, 12, 7, 9, 5], false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [2, 3, 4, 5, -2, 7, 8], false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [3, 2, 6, 7, 1, 8, 4], false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [9, 1, 12, 6, 11, 5, 8, 7, 4, 3], false)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [9, 1, 6, 5, 8, 7, 4], false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [1, 3, 2, 5, 4, 8], false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [11, 2, 4, 7, -1, 8], false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [9, 0, 1, 2, 12, 6, 5, 8, 7, 4, 3], false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [5, 2, 7, 10, 1, 4, 9], false)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [1, 4, 8, 9, 5, 2, 6], false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [12, 1, 3, 2, 5, 4, 8], false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [5, 7, 6, 10], false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [11, 2, 4, 7, 8], true)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [0, 5, 2, 7, 1, 8, 4], false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [0, 1, 2, 12, 6, 5, 8, 7, 4, 3], false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [2, 12, 3, 4, 7, 0], false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [1, 9, 3, 5, -2, 6, 11, 8], false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [8, 7, 5, 11, 0, 2], false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [1, 3, 5, 7, 4, 2, 9], false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [4, 7, 6, 8, 3, 11, 10], false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [2, 9, 3, 4, 7, 0], false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [10, 1, 2, 7, 9, 6, 8], false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [3, 5, 8, 11, 10, 4], false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [5, 7, 9, 10, 1, 8], false)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [8, 6, 1, 10, 0, 2], false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [2, 4, -2, 7, 9, 8], false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [1, 3, -3, 9, -2, 7, 10, 8], false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [3, 4, -2, 7, 9, 8], false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [8, 7, 6, 5, 3, 4, 1], false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [8, 7, 6, 5, 9, 3, 1], false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [8, 6, 5, 10, 0, 2, 1], false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [10, 5, 4, 7, 9], false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [-2, 0, -1, 2, 1, 8, 6, 5, 4], false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 2, 4, 12, 7, 5, 8], false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [1, 2, 3, 10, 4, 11, 5, 6, 9, 8], false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [1, 2, 12, 7, 0, 8], false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [4, 7, 0], true)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [3, 4, 5, 6, 8], true)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [1, 2, 4, 0, -2, 7, 6, 12], false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [5, 9, 6, 10], false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [10, 2, 4, 6, 9], true)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [-2, 2, 5, 4, 7, 6, 8], false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [1, 2, 6, 0, 8], false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [1, 3, 5, 8, 2, 9], false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [9, 8, 7, 6, -2, 1], false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [3, 5, 8, 11, 10], false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [1, 4, 7, 0], true)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [1, 3, 5, 6, 8, 2], false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 12, 2, -2, 7, 9, 6], false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [3, 5, 7, 4, 2, 9], false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [9, 8, 7, 11, -2, 1], false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [10, 5, 12, 4, 6, 9], false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [1, 3, 7, 6, 9], false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [9, 1, 12, 6, 11, 5, 8, 4, 3], false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [12, 6, 5, 4, 3, 1], false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [1, 4, -3, 5, -1], false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [8, 6, 3, 4, 1], false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [2, 3, 5, 12, 7, 9, 8], false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [3, 2, 6, 7, 1, 4], false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [8, 7, 0, 2], false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [9, 1, 6, 5, 8, 4, 3], false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [3, 7, 0, 2], true)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [1, 3, 5, 7, 11, 2, 6, 8, 10, 12], false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [2, 3, -3, 9, -2, 7, 10, 8], false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 2, 4, -2, 7, -3, 8, 9], false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [4, 1, 5, 7, 6, 8, 11, 12, 10], false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [7, 5, 3, 12], false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [8, 5, 11, 0, 2], false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [10, 1, 2, -2, 7, 9, 8, 5], false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [5, 3, 2, 6, 9, 7, 1, 12, 8, 4], false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [-2, 1, 5, 3, 7, 6, 9, 8], false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [8, 1, 5, 10, 0, 2], false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [9, 7, 6, -2, 1], false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [1, 2, 4, 5, 6, -3, -2], true)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [10, 1, -1, 11, 4, -2, 7, 9, 8], false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [9, 7, 6, -1, 1], false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [7, 6, 5, 11, 3, 12], false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, 3, 2, 5, 8], false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [1, 9, 3, 5, -2, 6, 11], false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [7, 8, 1, 5, 10, 0, 2], false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [11, 4, 7, -1, 8], false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [7, 5, 3, 9], false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [5, 7, 8, 11, 12, 4], true)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [1, 2, 12, 4, 7, 9], false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [7, 6, 5, 4, 3, -2, 2, 1], false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [5, 3, 11, 6, 7, 1, 4], false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [1, 2, 3, 4, 5, -1, 9, 8], false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [4, 7, 6, 3, 11, -2], false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [1, 3, 4, 5, -1, 6, 2, 11, 8], false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [1, 0, 3, 5, 4, 7, 6, 9], false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [0, 2, 5, 4, 7, 6], false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [10, 5, 7, 6, 9], false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [1, 2, 4, 12, 7, 10, 8], false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [5, 2, 7, 11, 10, 1, 4, 9], false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [10, 1, 2, -2, 7, 9, 8], false)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [1, 2, 7, 4, 5, -2, 6, 11, 8, 12], false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [1, 4, 5, 7, 0], true)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [10, 1, 2, -2, 6, 9, 8], false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [1, 3, 5, 7, 6, 8, 11, 12, 4], false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [1, 2, 4, 5, 6, 7, -1], true)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [0, 5, 7, 1, 8, 4], false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [1, 7, 0], true)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [1, 3, 7, 12, 6, 9], false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [2, 4, 9, 0, 8], false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [3, 2, 9, 1, 8, 4], false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [8, 7, -2, 5, 3, 4, 1], false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [1, 2, 4, -2, 7, 0, 10, 8], false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [-48, 1, 12, 11, -1, 51, 97, -50], false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [8, 7, 5, 11, 3, 0, 2], false)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [3, 7, 6, 9], false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [-2, 0, 2, 1, 8, 7, 6, 5, 97], false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [7, 4, 1, 5, 10, 0, 2], false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [7, 10, 5, 3, 4, 1], false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [3, 7, 2], true)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [5, 2, 7, 10, 1, 4, 97], false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [1, 9, 3, 4, -50, -2, 6, 11, 8], false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [7, -1, 6, 5, 3, 12], false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [9, 8, 6, -2, 1], false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [1, 12, 2, -3, 7, 9, 6], false)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [3, 6, 10, 11, 12, 9], false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [10, 1, 2, 5, -2, 6, 7, 9, 8], false)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [1, 5, 7, 6, 9], false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [1, 12, 3, 4, 7], false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [1, -2, 3, 5, 6, 8, 2], false)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [9, 1, 12, 6, 11, 5, 7, 4, 3], false)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [10, 7, 0, 9], false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [5, 7, 9, 10, 0, 8], false)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [10, 7, 5, 11, 3, 12], false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [1, 2, 4, 0, -2, 6, 12], false)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, -2, 5, 6, 8, 2], false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [3, 5, 4, 7, 6, 9, 8], false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [-2, 0, 2, 1, 8, 7, 6, 5, -48, 4], false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [2, 3, 5, 12, 6, 9, 8], false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [1, 3, -48, 7, 9, 11, 2, 4, 6, 8, 10, 12], false)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [8, 7, 6, 5, -2, 3, 1], false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [10, 5, 7, 9], true)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [3, 2, 5, 4, 7, 9, 8], false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [1, 2, 3, 4, 5, -2, 9, 0], false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [9, 6, 5, 10, 0, 2, 1], false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [10, 3, 2, -2, 6, 7, 9, 8], false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [10, 1, 2, 7, 9, 8], false)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [10, 1, 2, 9, 6, 8], false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [5, 2, -1, 10, 1, 8, 4, 9], false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [0, 5, 2, 7, 1, 8], false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [1, 6, 5, 8, 7, 4], false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [11, 97, 4, 7, -1, 8, 2], false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [7, 5, 3, 0, 2, 1], false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [2, 5, 97, 7, 6, 9, 8], false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [3, 7, 4, 97, 5, 2], false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [1, 3, -3, 2, 5, 8], false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [7, 5, 3, 2, 1], false)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [8, 6, 3, 4, 5, 1], false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [10, 1, 2, 5, 6, 7, 9, 8], false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [8, 0], true)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [9, 1, 6, 5, 4, 3], false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [9, 1, 2, 5, 8, 7, 4, 3], false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [1, 3, 2, 5, 4], false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [3, 5, 7, 4, 9], false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [5, 7, 3, 9, 10, 1, 8, 4], false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [7, 6, 5, 3, 9], false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [1, 51, 2, 5, 8], false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [7, 4, 97, 5, 2], false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [3, 2, 9, 1, 8], false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [1, 3, 5, 7, 6, 8, 11, 13, 4], false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [52, -48, 1, 12, 11, -1, 51, 97, -50], false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [10, 0, 9], true)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [-48, 1, 3, 4, 7, 0], false)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [11, 3, 7, -1, 8], false)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [5, 3, 13, 2, 6, 7, 1, 8, 4], false)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [-2, 0, -1, 2, 8, 6, 5, 4, 1], false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [5, 2, 10, -48, 1, 8, 4], false)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [1, 3, 2, 5, 4, 7, 9, 11, 8], false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [9, 0, 1, 2, 12, 6, 5, 7, 4, 3], false)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [1, 51, 5, 8], false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [2, 3, 4, 5, -2, 9, 8], false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [10, 1, 2, 9, 6], false)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [0, 5, 2, 7, 1, 4], false)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [2, 3, -3, 9, 10, 8], false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [10, 1, 6, 2, 5, -2, 8, 7, 4, 3], false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [5, 7, 8, 11, 4], true)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [8, 6, 3, -48, 4, 5, 1], false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [1, 2, 3, 4, 5, -2, 10, 0], false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [8, 7, 5, 10, 3, 2, 1], false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [8, 7, 5, 3, 10], false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [12, 2, 10, 3, 11, 5, 6, 9, 8], false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [1, 2, 7, 4, 5, -2, 6, 11, 9, 12], false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [1, 2, 3, 4, 5, -2, 6, 8], false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [2, 3, 9, -2, 7, 10, 8], false)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [3, 5, 7, 4, 2, 10, 9], false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [8, 9, 7, 5, 11, 0, 2], false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [1, 2, 5, 9, 8], false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [7, 5, 4, 3, 2, 0, 1], false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [-2, 5, 6, 8, 2], false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [7, 5, 10, 0, 2], false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [10, 1, -1, 11, 3, -2, 7, 9, 8], false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [1, 3, 5, 7, 6, 8, 13, 4], false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [10, 1, 9, 6, 8], false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [3, 2, 5, 7, 1, 4], false)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [4, 7, -1, 8], false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [10, 0], true)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [1, 2, 7, 9, 8], false)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [13, 8, 0], false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [1, 5, 3, 6, 7, 9, 8], false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [1, 12, 3, 6, 7, 9, 8], false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [4, 7, 6, 11, -2], false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [12, 1, 9, 3, 2, 5, 4, 8], false)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [10, 2, 9, 6], false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [5, -50, 8, 6, 11, 10], false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [10, 9, 8, 7, 5, 4, 3, 2, 1], false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [5, 3, 13, 2, 6, 51, 7, 1, 8, 4], false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [1, 3, 5, 4, 7, 6, 51], false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [1, 9, 3, 4, -50, -2, 6, 11], false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [2, 3, 9, 10, 8], false)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [1, 3, 7, 4, 2, 9], false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [1, 0], true)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [11, 51, 1, 3, 7, 0], false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [8, 4, 11, 0, 2], false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [-2, 0, -1, 2, 1, 8, 5, 4], false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [7, -48, 6, 5, 3, 9], false)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [2, 9, 12, 10, 8], false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [1, 2, 0, 3, 4, 5, 6, 11, 8], false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [3, 5, 7, 11, 9, 4], false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [1, 3, 5, -2, 6, 2, 11, 8], false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [9, 8, 11, -2, 1], false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [1, 2, 3, 4, 5, 6, 10], true)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [3, 4, 7, 2], true)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [3, 7, 0], true)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [1, -50, 12, 2, -2, 7, 9, 6], false)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [9, 1, 12, 6, 5, 7, 4, 3], false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [3, 5, 7, -2, 8, 11, 12, 9], false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [12, 2, 5, 4, 3, 1], false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [-2, 2, 6, 9, 4], false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [1, 2, 4, 0, -2, 6], false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [1, 2, 0, 3, 4, 5, -3, 9, 6, 11, 8], false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [1, 13, 2, 5, 8], false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [8, 7, 0, 3, 10], false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [3, 4, 6, 8], true)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [5, 3, 2, 9, 11, 4], false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [7, 5, 11, 3, 2, 1], false)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [10, 1, 2, 9, 5, 6, 8], false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [0, 5, 2, 7, 1, 12], false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [0, 2, 1, 3, 10, 7, 6, 4], false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [1, 4, 0, -2, 7, 9, 8], false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [9, 1, 5, 4, 3], false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [12, 0, 97, 7, 3, 2, 9, 5, 4, 8], false)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [2, 4, 5, -2, 9, 8], false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [10, 5, 1, 2, 4, -2, 7, 9, 8], false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [1, 2, 4, 12, 10, 8], false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [10, 2, 7], true)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [1, 13, 2, 3, 4, 5, -2, 6, 8], false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [-48, 3, 4, 7, 0], false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [4, 1, 5, 9, 7, 6, 8, 11, 12, 10], false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [9, 1, 12, 6, 5, 7, 3], false)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [8, 7, 6, 4, 3, 2, 1], false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [1, 2, 3, 4, 5, -2, 12, 6, 8], false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [-1, 12, 2, 5, 4, 3, 1], false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [11, 0, 9], true)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [10, 0, 3, 9, 6, 8], false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [2, 3, 10, 8], false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [5, 7, 10, 8, 11, 12, 4], false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [4, 7, 5, 11, 3, 1], false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [1, 4, 51, 7, 9, 8], false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [-48, 1, 3, 4, 6, 0], false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [51, 13, 2, 3, 4, 5, -2, 6, 8], false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [5, 3, 11, 6, 7, 2, 1, 4], false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [10, 2, -2, 7, 9, 8, 5], false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [1, -2, 7, 9], false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [1, 2, 6, 8], true)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [4, 7, 5, 11, -50, 1], false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [3, 2, 6, 7, 1, 8, 51, 4], false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [10, 1, 2, 9], true)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [1, 3, 5, 7, 6, 8, 13], false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [9, 0, 1, 12, 6, 8, 7, 4, 3], false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [1, 7, 2, 4, 5, 6, 8], false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [-2, 2, 9, 4], false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [2, 3, -3, 9, 10], false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [8, 7, 5, 3, 9], false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [10, 9, 8, 7, 6, 5, 4, 2, 1], false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [10, 9, 8, 7, 6, 4, 3, 2, 1], false)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [8, 7, 5, 3, 52, 10, -50, 0, 2], false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [2, 5, 97, 7, 3, 9, 8], false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [3, 7, 2, 9, -2, 1, 8], false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [8, 7, 97, 9], false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [2, 7, 9, 10, 1, 8], false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [4, 7, 5, -50, 1, 11], false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [5, 8, 7, 6, 10], false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [0, 13, 7, 5, -2, 6, 11, 8, 12], false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [2, 7, 1, 0], false)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [1, 0, -2, 7, 9, 8], false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [-2, 2, 4, 7, 6, 8], false)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [9, 5, -50, 2, 7, 10, 1, 8, 4], false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [1, 3, -3, 2, 8], false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [4, 5, 7, 6, 8, 9], false)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [4, 5, 11, 1], true)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [1, 7, 8], true)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [2, 5, 4, 7, 6, 9], false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [-2, 0, 2, 8, 7, 6, 5, 4], false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [12, 1, 9, 2, 5, 4, 8], false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [9, 8, 10, 7, 5, 4, 3, 2, 1], false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [2, 4, 5, -2, 9], false)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [13, 2, 5, 8], true)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [1, 2, 4, 5, 6, 7], true)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [8, 7, 6, 5, -2, -50, 3, 0, 1], false)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [4, 7, 3, 11, -2], false)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [1, 4, -3, 5], false)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [6, 3, 11, -2], false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [3, 2, 6, 7, 12, 4], false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [5, 2, 7, 10, 4, 9], false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [10, 3, 2, -2, -50, 6, 7, 9, 8], false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [-1, 12, 5, 4, 3, 1], false)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [8, 7, 5, 3, -1, 2, 1], false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [3, 2, 4, 5, 6, -3, -2], false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [4, 1, 5, -50, 6, 11, 7], false)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [3, 7, 1], true)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [3, 7, 4, 2, 9, -3, 1, 8], false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [1, 3, 5, 7, 6, 8, 12, 4], false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [3, 7, 1, 2], true)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [9, 1, 6, 11, 5, 8, 4, 3], false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [0, 1, 6, 2, 8, 7, 4, 3], false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [1, 3, 5, 7, 11, 2, 6, 8, 10], false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [2, 10, 13], true)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [10, 5, 4, 7, 6], false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [4, 5, 6, 8, 11, 9], false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [2, 3, 9, 53, 10, 8], false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [1, 3, 2, -3, 9, -2, 7, 10, 8], false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [1, 2, 0, 12, 3, 4, 5, 6, 11, 8], false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [7, 4, 97, 5, 11], false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [3, 7], true)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [1, 2, 4, 7, 9, 3, 8], false)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [5, 7, 10, 8, 4], false)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [10, 5, 4, 6], false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [-2, 0, 2, 1, 3, 8, -1, 7, 6, 5, 4], false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [9, 6, 5, 10, 0, 1], false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [8, 7, -2, 5, 3, 1], false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [4, 5, 7, 6, 8, -3], false)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [-2, 6, 8, 2], false)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [1, 2, 4, -2, 0, 10, 8], false)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [1, 4, 51, 7, 9, 53, 8], false)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [4, 7, -3, 3, 11, -2], false)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [4, 7], true)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [4, 6, 11, 8], false)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [10, 9, 8, 7, 6, 5, 4, 3, 51, 1], false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [1, -2, 7, 9, 8], false)
    puts "ok 956 HEP_OK_TOKEN"
  end
end
