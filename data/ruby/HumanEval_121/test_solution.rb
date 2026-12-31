require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, lst, expected)
    got = solution(lst)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [5, 8, 7, 1], 12)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [3, 3, 3, 3, 3], 9)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [30, 13, 24, 321], 0)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [5, 9], 5)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [2, 4, 8], 0)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [30, 13, 23, 32], 23)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [3, 13, 2, 9], 3)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [1, 2, 3, 4, 5, 6], 9)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [0, 1, 2, 3, 4, 5, 6, 7], 0)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [2, 5, 10, 11, 18], 0)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [1, 3, 5, 7], 6)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [2, 3, 5, 8, 13], 18)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [2, 4, 6, 8, 10], 0)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, 1, 1, 1, 1, 1], 3)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [7], 7)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [2, 1, 2, 1, 2, 1], 0)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [0, 0, 0, 0, 1], 1)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [2, 5, 10, 11, 11], 11)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [2, 4, 0, 6, 8, 1], 0)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [2, 10, 11, 18], 11)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [2, 1, 2, 1, 2, 2, 1], 1)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [2, 7, 1, 2, 1, 2, 1], 3)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 2, 3, 4, 5], 9)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [2, 5, 10, 11, 2, 11, 11], 11)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [1, 1, 1, 3, 4, 5, 5, 7], 7)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [4, 10, 11, 18], 11)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, 2, 3, 13, 5, 6], 9)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [2, 1, 2, 1, 2, 2, 1, 2], 1)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [2, 3, 4, 5], 0)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [13, 5, 10, 11, 2, 11, 11], 24)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [2, 5, 11, 2, 11, 11], 22)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [2, 1, 2, 6, 2, 1], 0)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [0, 1, 3, 5, 7, 5], 10)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [2, 7, 1, 2, 3, 1, 2, 1, 2], 4)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [1, 3, 2, 7], 1)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [2, 7, 1, 2, 3, 1, 2, 1, 2, 2], 4)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [2, 1, 2, 2, 1, 2], 1)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [2, 4, 8, 10], 0)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [0, 1, 2, 3, 5, 6, 7, 2], 12)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [1, 2, 1, 2, 1, 2, 2, 1, 2], 3)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [2, 5, 10, 11, 2, 11], 0)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [2, 3, 5, 13, 5], 10)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [6, 10, 11, 18], 11)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [0, 0, 10, 0, 1], 1)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [2, 7, 4, 8, 10], 0)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [7, 2, 10, 11, 10, 18], 7)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [2, 3, 5, 8, 12], 5)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 1, 1, 1], 2)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [2, 7, 1, 2, 3, 1, 11, 13, 2, 1, 2, 2], 15)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [2, 3, 5, 13, 13], 18)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [2, 1, 2, 1, 2, 1, 1], 1)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [0, 1, 2, 3, 4, 5, 6, 7, 6], 0)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [4, 10, 11, 18, 18], 11)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [12, 13], 0)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [2, 5, 10, 11, 11, 2, 11], 22)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [2, 3, 5, 8, 13, 13], 18)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [2, 5, 6, 11, 2, 11, 11, 2], 11)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [2, 1, 3, 1, 2], 3)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [7, 1, 2, 3, 1, 2, 1, 2], 9)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [2, 5, 10, 11, 11, 2, 11, 2], 22)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [0, 3, 5, 7, 5, 7], 10)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [2, 1, 2, 6, 2, 1, 1, 1], 1)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [1, 2, 4, 5, 6], 1)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 3, 13, 14, 5, 6], 19)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [10, 2, 3, 13, 5, 6, 2], 8)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [10, 2, 14, 3, 13, 5, 6], 13)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [0, 5, 2, 7, 5, 7, 2], 5)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [2, 5, 10, 11, 11, 2, 11, 2, 11], 33)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [3, 2, 7], 10)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [2, 5, 10, 11, 2, 11, 11, 2], 11)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [0, 1, 0, 0, 0, 1], 0)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [1, 3, 3, 13, 14, 5, 18], 4)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [0, 1, 3, 7, 5], 8)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [2, 4, 5, 13, 5, 5], 10)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [1, 1, 1, 10, 3, 4, 5, 5, 7], 17)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [4, 10, 11, 18, 10], 11)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [0, 3, 5, 7, 5], 10)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [2, 8, 10, 10], 0)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [0, 1, 2, 3, 11, 4, 5, 6, 7], 23)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [2, 2, 5, 10, 11, 11], 16)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, 1, 1, 10, 3, 4, 5, 5, 7, 4], 17)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [2, 4, 7, 8, 10], 7)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [2, 1, 2, 0, 1, 2, 12, 1], 1)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [1, 2, 1, 2, 2, 1, 2], 2)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [1, 2, 10, 2, 2], 1)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [2, 7, 4, 8, 10, 10], 0)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [5, 3, 4, 5], 5)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [0, 1, 3, 2, 7], 10)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [5, 3, 5, 4, 5], 15)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [2, 6, 1, 2, 6, 2, 1, 1, 1, 1], 3)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [1, 2, 3, 4, 5, 6, 7, 6], 16)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [6, 12, 13], 13)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [1, 4, 7, 8, 10], 8)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [2, 5, 10, 11, 11, 11], 11)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [5, 11, 10, 11, 2, 11], 5)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [2, 5, 10, 12, 11, 11, 11, 11], 22)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [0, 10, 0, 1, 0], 0)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [13, 5, 10, 11, 2, 11, 11, 10], 24)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [1, 2, 3, 4, 5, 6, 5], 14)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [0, 10, 0, 1, 0, 1], 0)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [1, 3, 2, 1, 2, 2, 1, 2], 2)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [1, 2, 4, 5, 6, 1, 6], 1)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [2, 5, 10, 11, 2, 11, 11, 10, 5, 5], 16)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [2, 1, 3, 2], 3)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [2, 5, 10, 11, 11, 2], 11)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [0, 0, 0, 13], 0)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [2, 3, 4, 5, 6, 7, 8, 9, 10], 0)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 4, 1, 4, 1, 4, 1, 4], 4)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [2, 2, 2, 1, 1, 1, 5, 5, 5], 11)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [0, 0, 0, 0, 0, 0, 0, 0], 0)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [11, 22, 33, 44, 55, 66, 77, 88, 99], 275)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [1, 1, 1, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [0, 1, 2, 3, 4, 5, 6, 7, 8], 0)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [2, 3, 4, 5, 6, 9, 8, 11, 10], 0)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [31, 42, 53, 64, 75, 86, 97, 108, 119], 375)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 0)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [65, 11, 22, 33, 44, 55, 66, 77, 88, 99], 65)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [0, 2, 3, 4, 5, 6, 7, 8, 9, 10], 24)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1], 8)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [65, 22, 33, 44, 55, 66, 77, 88], 230)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [2, 2, 1, 1, 1, 5, 5, 5], 7)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [2, 3, 4, 6, 9, 8, 11, 10], 20)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [2, 2, 1, 1, 1, 5, 5, 5, 5], 12)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [0, 1, 2, 3, 4, 5, 6, 7, 9, 2], 9)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 2], 0)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [2, 3, 4, 5, 6, 7, 8, 9, 31, 10], 31)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [11, 22, 33, 44, 55, 66, 88, 99], 99)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [2, 1, 1, 1, 5, 5, 5], 11)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [2, 2, 2, 1, 1, 1, 5, 5], 6)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [2, 3, 4, 9, 8, 11, 10], 0)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [2, 3, 4, 4, 6, 9, 8, 11, 10], 0)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [2, 3, 4, 5, 6, 8, 9, 31, 10], 9)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [65, 22, 44, 55, 66, 77], 65)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 4, 1, 1, 4, 1, 4], 2)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [65, 11, 22, 33, 44, 55, 66, 77, 88, 77, 99], 164)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [2, 11, 3, 4, 5, 88, 6, 9, 8, 11, 10, 8], 8)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [2, 3, 4, 4, 6, 9, 8, 11, 10, 8], 0)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [12, 22, 33, 44, 55, 66, 77, 88, 99], 264)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [2, 3, 4, 9, 8, 11], 0)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [2, 11, 3, 4, 4, 6, 9, 8, 11, 10, 8], 23)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [0, 0, 0, 0, 0, 0, 0, 0, 0], 0)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [3, 3, 4, 4, 6, 9, 8, 11, 10, 8], 3)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 2, 2, 1, 1, 1, 5, 5], 7)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [86, 2, 3, 4, 5, 6, 7, 8, 9, 10], 24)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [65, 22, 33, 55, 66, 77, 88], 98)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [1, 11, 1, 1, 4, 1, 4, 1], 2)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8], 14)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [11, 22, 33, 44, 65, 55, 66, 88, 99, 22], 208)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [3, 1, 1, 1, 5, 5, 5], 14)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5], 13)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [75, 1, 2, 3, 4, 5, 6, 7, 9, 2], 84)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [1, 55, 2, 2, 1, 1, 1, 5, 5, 1], 8)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [2, 2, 2, 44, 1, 1, 5, 5, 5], 11)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [99, 1, 4, 1, 4, 1, 4, 1, 4], 99)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [0, 0, 0, 0, 0, 0, 0], 0)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [86, 2, 3, 4, 4, 5, 6, 7, 8, 9, 10], 3)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [11, 12, 22, 33, 44, 55, 66, 77, 88, 99], 11)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [3, 3, 4, 4, 6, 9, 12, 8, 11, 33, 8], 14)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [75, 1, 2, 3, 4, 5, 6, 7, 9, 2, 4], 84)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [86, 2, 3, 4, 4, 6, 7, 8, 9, 10], 19)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [75, 1, 2, 4, 4, 5, 6, 7, 9, 2, 4], 84)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [12, 22, 33, 44, 55, 44, 77, 88, 99, 77], 264)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [2, 11, 3, 4, 5, 88, 6, 9, 8, 55, 11, 10, 8, 8], 19)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [11, 22, 33, 56, 44, 65, 55, 66, 88, 99, 22, 22], 99)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [1, 1, 1, 1, 1, 1, 1, 1], 4)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, 2, 2, 6, 1, 77, 1, 1, 5, 1, 5], 13)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9], 14)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1], 102)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [3, 4, 4, 6, 9, 12, 8, 11, 33, 8], 45)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 9, 8, 10], 23)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [1, 1, 1, 1, 1, 1, 1, 5, 1, 1], 5)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [11, 12, 22, 33, 44, 55, 66, 77, 0, 88, 99], 110)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [86, 2, 3, 4, 5, 6, 7, 8, 53, 9, 10], 68)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [2, 3, 4, 5, 6, 9, 9, 31, 10, 2], 9)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [33, 1, 1, 1, 1, 1, 1, 1, 5, 1, 1, 1], 42)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [0, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1], 5)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [2, 1, 4, 1, 4, 5, 1, 5], 1)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [2, 11, 3, 3, 4, 6, 9, 8, 11, 10, 8], 23)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [3, 3, 4, 4, 6, 9, 7, 11, 10, 44], 10)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [3, 4, 6, 9, 8, 11, 10], 3)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5, 5], 13)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [2, 2, 2, 1, 1, 55, 5], 6)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [0, 1, 2, 3, 5, 6, 7, 8, 9, 10], 21)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [2, 3, 4, 9, 9, 11, 2, 10], 9)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [11, 22, 33, 44, 65, 55, 66, 88, 99, 22, 22], 208)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [11, 22, 33, 55, 66, 88, 99], 143)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [3, 3, 4, 6, 9, 12, 8, 11, 10, 9, 8, 10], 12)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, 11, 1, 1, 4, 1, 4, 1, 1], 3)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [11, 12, 22, 33, 44, 55, 66, 77, 88, 99, 55], 66)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [75, 1, 2, 3, 4, 5, 6, 7, 9, 2, 4, 1], 84)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1], 103)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [0, 1, 2, 3, 3, 4, 5, 6, 7, 9, 2], 15)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [75, 1, 2, 3, 4, 6, 7, 9, 2, 4], 82)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [76, 1, 2, 4, 4, 5, 6, 7, 9, 2, 4], 9)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [2, 3, 4, 6, 8, 9, 31], 31)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1, 1, 1, 2, 1, 1, 1, 1, 97, 1, 1, 1], 102)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [2, 5, 6, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5], 12)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [3, 3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9, 11], 24)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [1, 55, 2, 2, 1, 1, 1, 5, 5, 33, 1], 9)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [75, 1, 2, 4, 5, 6, 7, 9, 2, 4], 87)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [2, 3, 4, 4, 6, 9, 8, 11, 10, 8, 4, 6], 0)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [1, 1, 1, 2, 1, 1, 1, 1, 1, 97, 1, 1, 1], 7)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [86, 2, 2, 4, 4, 5, 6, 7, 8, 9, 10], 0)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [2, 2, 1, 1, 1, 0, 5, 5, 5], 12)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [2, 11, 3, 4, 5, 88, 9, 8, 11, 10], 28)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1, 1], 103)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [11, 22, 33, 44, 6, 65, 55, 66, 88, 99, 22, 22], 99)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [11, 22, 33, 6, 65, 55, 66, 88, 99, 22, 22, 65], 208)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 4, 9], 9)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [56, 11, 3, 4, 5, 88, 9, 8, 55, 11, 10, 8, 8], 72)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [0, 53, 2, 3, 5, 6, 7, 8, 9, 10], 21)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [3, 3, 3, 4, 4, 6, 9, 3, 12, 8, 11, 10, 8, 9, 11], 37)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [31, 42, 53, 64, 5, 76, 86, 97, 108, 119], 89)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12], 14)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [2, 11, 0, 4, 4, 6, 9, 8, 11, 10, 8], 20)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [11, 22, 33, 44, 55, 66, 88, 99, 22], 99)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [3, 3, 3, 4, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11], 24)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 1, 1, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1], 7)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [1, 55, 2, 2, 1, 1, 1, 5, 5, 1, 1], 9)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [2, 11, 3, 4, 5, 88, 5, 9, 8, 55, 11, 8, 8], 24)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [2, 2, 2, 1, 1, 1, 5, 5, 5, 1], 11)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [2, 3, 4, 4, 6, 9, 44, 11, 10], 0)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4, 9], 21)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [12, 22, 33, 44, 55, 44, 77, 88, 99, 77, 77], 341)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [75, 119, 2, 3, 64, 6, 7, 9, 2, 4], 82)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [0, 1, 2, 3, 0, 4, 5, 6, 7, 8, 0], 12)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [99, 1, 4, 1, 1, 4, 1, 4], 101)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [3, 3, 4, 4, 4, 12, 8, 33, 8], 3)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [2, 3, 4, 4, 6, 9, 11, 10, 8, 4, 6], 11)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [2, 1, 1, 1, 4, 5, 5, 5, 5], 11)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [2, 11, 3, 3, 88, 6, 9, 8, 11, 10, 8, 3], 23)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [2, 2, 2, 1, 1, 5, 5, 1, 5], 11)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [2, 3, 4, 6, 65, 8, 11, 10, 8, 4, 6], 76)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, 1, 1, 108, 1, 1, 1, 1, 1, 97, 1, 1, 1], 7)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [2, 10, 3, 4, 5, 6, 7, 8, 9, 31, 10], 24)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1], 6)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [3, 3, 4, 4, 4, 12, 8, 33, 9], 12)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [1, 1, 1, 77, 12, 1, 1, 1, 1, 97, 1, 1, 1], 6)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [11, 22, 33, 44, 65, 55, 66, 88, 99, 22, 22, 33], 208)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 6, 1, 5], 12)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [0, 2, 3, 4, 5, 6, 7, 8, 77, 10], 92)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [99, 1, 4, 1, 4, 1, 4, 22, 1, 4], 100)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [2, 1, 1, 1, 1, 4, 5, 5, 5, 5], 12)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, 4, 1, 4, 1, 4, 1], 4)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [0, 1, 2, 3, 9, 5, 6, 7, 8, 9, 10], 9)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [2, 2, 2, 1, 1, 2, 5, 5, 5], 11)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [2, 11, 3, 4, 5, 88, 5, 9, 8, 11, 8, 66], 13)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [10, 12, 22, 33, 44, 55, 66, 77, 88, 99], 0)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [2, 4, 2, 4, 5, 1, 5], 10)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [3, 4, 4, 6, 9, 12, 8, 11, 32, 8, 8], 12)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [65, 56, 22, 33, 44, 55, 66, 77, 88], 65)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [65, 11, 65, 22, 33, 44, 55, 66, 77, 88, 77, 99, 10], 372)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [0, 1, 2, 3, 4, 6, 7, 8, 9, 10], 16)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [99, 1, 4, 1, 1, 4, 1, 4, 1], 102)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [2, 11, 3, 4, 5, 88, 5, 76, 55, 11, 8, 8], 68)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [2, 2, 1, 1, 1, 5, 5, 5, 5, 5], 12)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9], 0)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [12, 22, 33, 86, 55, 44, 32, 76, 88, 99, 77, 77], 165)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9, 6], 14)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [0, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1], 101)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [11, 22, 33, 44, 65, 55, 66, 88, 99, 22, 65], 273)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [1, 55, 2, 2, 1, 1, 1, 1, 5, 5, 33, 1], 41)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [2, 1, 1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1], 5)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [2, 5, 2, 2, 33, 1, 1, 5, 5, 5, 42, 1, 1, 5, 5], 45)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [2, 3, 4, 9, 9, 11, 2, 2, 10], 9)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [1, 1, 1, 1, 1, 1, 1], 4)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0], 7)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [0, 0, 0, 0, 0, 0], 0)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [1, 4, 1, 1, 4, 1, 4, 1], 2)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1, 1, 1, 1, 1, 1, 1, 22, 1, 1, 1, 1], 6)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [2, 3, 4, 3, 6, 44, 11, 10, 44], 11)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [2, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5], 12)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [1, 1, 44, 1, 44, 1, 1, 1, 1, 1, 97, 1, 1, 1], 101)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [11, 22, 33, 44, 65, 55, 66, 88, 99, 0, 22, 33, 88], 208)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [2, 4, 2, 4, 5, 1, 5, 2], 10)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [1, 1, 1, 108, 1, 1, 1, 1, 1, 97, 1, 1, 119, 1], 125)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [0, 1, 2, 3, 6, 7, 8, 9, 10, 5, 2], 0)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [2, 4, 3, 4, 6, 1, 5, 2], 8)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [75, 119, 2, 3, 64, 6, 9, 7, 9, 2, 4], 93)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [65, 10, 22, 33, 44, 55, 76, 66, 77, 88, 22, 33], 142)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [11, 22, 32, 44, 6, 65, 55, 66, 88, 99, 64, 22, 22], 66)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [3, 3, 4, 4, 42, 7, 11, 10, 32, 44], 14)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1, 1, 1], 104)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0], 7)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [86, 2, 3, 4, 5, 6, 6, 7, 8, 53, 10], 8)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [1, 1, 1, 1, 1, 1, 1, 1, 1, 32, 1], 6)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [11, 21, 33, 44, 65, 55, 89, 66, 88, 99, 22, 65], 198)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [31, 42, 53, 5, 76, 86, 97, 108, 119], 300)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [12, 11, 22, 33, 6, 65, 55, 66, 88, 99, 22, 22, 65, 88], 120)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, 1, 1, 1, 1, 1, 22, 1, 1, 1, 1], 5)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [2, 4, 5, 6, 7, 8, 9, 31, 10], 21)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [2, 4, 2, 4, 6, 1, 5, 2], 5)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [75, 1, 2, 4, 5, 6, 7, 9, 2, 4, 1], 88)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [2, 5, 2, 2, 1, 1, 1, 5, 21, 5, 5, 1], 28)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [31, 42, 53, 5, 86, 97, 108], 84)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [3, 3, 4, 4, 42, 7, 10, 32, 44], 3)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [2, 11, 3, 4, 5, 88, 5, 76, 55, 11, 8, 8, 8], 68)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [1, 4, 1, 4, 2, 1, 4, 1, 4, 4, 4], 2)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [86, 2, 21, 4, 4, 6, 7, 8, 9, 10, 7], 44)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [3, 3, 4, 4, 6, 9, 12, 11, 10, 8, 9], 12)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 9], 97)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [33, 11, 2, 33, 44, 65, 55, 66, 88, 99, 0, 22, 33, 88], 121)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [11, 22, 33, 44, 65, 54, 66, 88, 99, 22, 22, 33, 22], 208)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [2, 3, 4, 6, 44, 11, 10, 44], 0)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [0, 1, 2, 3, 4, 5, 6, 7, 97, 9, 2], 97)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [0, 1, 1, 1, 1, 1, 1, 64, 97, 1, 1, 1, 1], 102)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [0, 53, 2, 3, 6, 5, 75, 7, 8, 9, 10], 75)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [11, 22, 33, 44, 65, 55, 66, 88, 99, 77, 22, 22, 99], 307)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [11, 22, 33, 44, 55, 32, 66, 77, 88, 99], 99)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [65, 11, 65, 22, 33, 44, 55, 66, 77, 88, 77, 99, 10, 77, 88], 372)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [76, 22, 33, 100, 44, 65, 55, 66, 88, 99, 0, 22, 33, 88], 121)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [1, 3, 4, 2, 4, 5, 1, 5], 2)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [22, 33, 100, 65, 55, 66, 56, 99, 21, 0, 22, 33, 88], 76)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [1, 1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1, 2], 6)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [11, 22, 33, 44, 65, 55, 66, 88, 56, 99, 0, 22, 33, 88], 142)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 1, 1, 1, 1, 1, 1, 5, 1, 1, 1], 6)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [0, 1, 2, 3, 5, 7, 7, 8, 9, 10], 21)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [86, 2, 2, 4, 4, 5, 6, 7, 8, 9, 10, 9], 0)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [0, 53, 2, 3, 5, 6, 8, 9, 10], 5)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [1, 1, 1, 1, 1, 1, 1, 5, 1, 8, 108, 1, 1], 6)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [0, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1], 101)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [2, 2, 2, 1, 1, 1, 5, 5, 2], 6)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [0, 1, 2, 3, 100, 5, 6, 7, 8, 9, 10, 4, 9, 7], 9)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [31, 11, 53, 64, 5, 76, 86, 97, 108, 119], 89)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [1, 1, 1, 1, 1, 1, 1, 1, 98, 1, 1, 1, 1], 6)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1, 1], 103)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4], 21)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [100, 2, 3, 3, 6, 44, 11, 10, 44, 100], 14)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 33, 22, 22], 77)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [2, 11, 3, 4, 9, 8, 11, 10], 23)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [86, 2, 3, 65, 5, 6, 42, 53, 77, 9, 10], 85)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [2, 11, 0, 4, 10, 4, 6, 9, 8, 11, 10, 8], 0)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [75, 75, 2, 3, 4, 5, 6, 7, 9, 2], 84)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [76, 3, 1, 2, 4, 4, 5, 6, 10, 9, 1, 4], 7)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [0, 1, 2, 54, 3, 4, 5, 6, 7, 9, 10], 15)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [2, 11, 0, 4, 10, 4, 4, 6, 9, 8, 11, 10, 8], 20)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [0, 2, 3, 4, 5, 6, 7, 8, 10], 15)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [2, 2, 44, 1, 1, 5, 5, 5], 6)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [0, 1, 2, 5, 6, 7, 8, 9, 10, 9], 0)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [2, 2, 1, 31, 2, 5, 5, 5], 6)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [86, 2, 2, 4, 4, 5, 6, 7, 8, 9, 10, 5], 0)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [99, 1, 4, 1, 4, 1, 4, 1, 4, 1], 99)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [2, 3, 4, 6, 6, 7, 8, 9, 10, 6], 0)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [3, 3, 4, 4, 6, 9, 8, 11, 10, 8, 9], 12)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 66, 33, 22, 22, 22, 33], 44)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [11, 22, 33, 44, 55, 66, 77, 88, 99, 77], 275)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [5, 3, 3, 4, 4, 4, 12, 8, 33, 8, 4], 41)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [2, 66, 3, 4, 6, 65, 8, 11, 10, 8, 4, 6, 8], 3)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [2, 3, 4, 4, 45, 6, 9, 44, 11, 10], 65)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [9, 3, 3, 4, 33, 4, 42, 7, 10, 32, 44], 45)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [1, 100, 1, 56, 1, 1, 1, 1, 1, 99, 1], 6)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [11, 21, 33, 44, 65, 89, 66, 88, 86, 99, 22, 65], 109)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 33, 22, 22, 22], 77)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [2, 11, 0, 4, 10, 4, 4, 6, 9, 8, 11, 10, 6, 10], 20)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [3, 1, 1, 1, 5, 100, 5, 5], 14)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 2], 0)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [3, 3, 4, 6, 9, 8, 11, 10, 8, 9], 23)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [2, 11, 3, 4, 5, 88, 6, 9, 8, 11, 10, 8, 4], 8)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [11, 22, 33, 44, 6, 65, 55, 66, 99, 22, 22, 22], 198)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [3, 4, 6, 9, 12, 8, 11, 33, 8, 8], 14)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [3, 3, 4, 4, 6, 9, 12, 8, 11, 33, 8, 12], 14)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1, 2, 1], 5)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [3, 4, 6, 21, 12, 8, 11, 100, 8, 8, 9], 23)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [2, 3, 4, 5, 4, 6, 8, 9, 31, 10], 31)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [1, 1, 1, 1, 1, 53, 1, 1, 1, 1, 32, 1], 5)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [99, 1, 4, 1, 4, 0, 1, 4, 22, 1, 4], 100)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [2, 3, 4, 11, 6, 44, 11, 10, 44], 11)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [2, 3, 4, 4, 6, 9, 8, 11, 10, 2], 0)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [3, 0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4, 2], 7)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [2, 1, 1, 1, 2, 1, 1, 1, 97, 1, 1, 1], 100)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [86, 2, 3, 4, 4, 6, 7, 8, 9, 31, 10], 19)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [98, 1, 2, 4, 5, 6, 7, 9, 2, 4, 1], 13)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [2, 1, 1, 1, 1, 4, 5, 5, 5, 5, 1], 13)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [0, 1, 2, 3, 3, 4, 5, 7, 9, 2, 7], 24)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [2, 11, 3, 3, 88, 6, 9, 8, 11, 10, 8, 3, 2, 2], 23)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [2, 1, 1, 1, 2, 1, 1, 1, 97, 1, 1, 1, 1], 101)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [2, 11, 4, 10, 4, 6, 9, 8, 11, 10, 8, 8], 20)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [31, 11, 53, 64, 5, 76, 86, 97, 108, 119, 31], 120)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [1, 1, 1, 1, 1, 1, 1, 98, 0, 1, 1, 1, 1], 6)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [12, 22, 34, 86, 55, 44, 32, 76, 99, 77, 77], 231)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [3, 4, 4, 6, 9, 108, 8, 11, 33, 8], 45)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [75, 1, 2, 11, 5, 6, 7, 9, 2, 4, 1], 88)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [0, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1], 101)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [86, 2, 3, 4, 5, 6, 7, 9, 10], 15)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [2, 1, 3, 1, 1, 5, 5, 5], 9)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [2, 2, 2, 1, 1, 2, 5, 5, 6, 5], 6)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [65, 1, 4, 1, 4, 0, 1, 4, 22, 1, 4, 1], 66)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [3, 4, 6, 8, 9, 31], 12)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [2, 2, 1, 1, 5, 5, 5, 2], 11)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [11, 22, 32, 44, 6, 64, 55, 66, 88, 99, 64, 22, 22], 66)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [2, 2, 1, 31, 2, 6, 5, 5, 5], 11)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1, 1, 1, 1, 1, 2, 1, 1, 1, 32, 1], 6)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [0, 1, 2, 3, 4, 4, 6, 7, 8], 0)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [1, 0, 1, 2, 54, 3, 4, 5, 6, 7, 9, 10], 11)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [74, 1, 2, 11, 5, 6, 7, 9, 2, 4, 1], 13)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [2, 10, 3, 4, 5, 6, 7, 8, 9, 31, 10, 2], 24)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [12, 11, 22, 33, 6, 65, 55, 98, 66, 88, 22, 22, 65, 88], 120)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [12, 22, 32, 44, 55, 66, 77, 88, 99], 231)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [10, 22, 34, 33, 44, 54, 66, 99, 22, 22, 66, 33, 22, 22, 22, 33], 0)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [2, 1, 2, 5, 5, 5, 2], 5)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [3, 3, 9, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12], 21)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [1, 0, 1, 1, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1], 10)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [0, 1, 2, 3, 4, 6, 7, 97, 9, 2], 16)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [45, 22, 33, 44, 65, 55, 66, 88, 99, 22, 65], 307)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [11, 33, 44, 55, 66, 88, 99, 0, 22, 33, 88], 110)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [0, 2, 3, 0, 6, 8, 9, 10], 12)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [3, 3, 4, 4, 6, 6, 9, 7, 11, 10, 44], 23)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 1], 6)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [2, 2, 2, 1, 1, 2, 5, 5, 6, 5, 2, 5], 6)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [3, 3, 3, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11], 17)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [9, 65, 22, 33, 44, 66, 77, 88], 86)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [2, 5, 2, 2, 1, 1, 1, 5, 5, 6, 1, 1, 5], 13)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [2, 2, 1, 1, 5, 5, 5, 2, 1], 12)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [12, 22, 33, 44, 55, 44, 77, 88, 99, 77, 77, 44], 341)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [2, 3, 4, 9, 9, 11, 2], 9)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [2, 11, 3, 4, 5, 88, 6, 9, 8, 11, 10, 8, 4, 8], 8)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [2, 11, 3, 4, 9, 8, 11, 10, 3], 26)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [11, 22, 33, 100, 55, 66, 77, 88, 99], 275)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [55, 0, 1, 2, 3, 4, 4, 5, 6, 7, 8, 9, 10, 4, 9], 68)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 9, 4, 11], 108)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [2, 11, 3, 4, 5, 88, 6, 9, 77, 8, 55, 11, 10, 8, 9], 149)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 33, 9], 121)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [2, 4, 1, 4, 5, 1, 5, 2, 2], 11)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 32, 9], 9)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [31, 42, 53, 5, 86, 97], 84)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [2, 11, 0, 10, 4, 4, 6, 9, 8, 11, 10, 8], 0)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [12, 11, 22, 65, 6, 65, 55, 66, 88, 99, 22, 22, 65, 88], 120)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 4, 22, 22], 44)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [33, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 38)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [1, 1, 1, 2, 1, 1, 1, 1, 1, 97, 1, 97, 1, 1], 7)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [3, 3, 4, 10, 4, 42, 7, 11, 10, 32, 44], 10)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [22, 33, 44, 66, 88, 99], 0)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [3, 3, 4, 4, 6, 9, 12, 8, 11, 34, 8], 14)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [2, 4, 3, 4, 4, 6, 9, 8, 11, 10, 2, 11], 23)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1, 55, 2, 2, 1, 1, 1, 119, 5, 33, 1, 1], 9)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [2, 2, 2, 1, 1, 1, 5, 45, 2], 6)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [65, 67, 11, 23, 98, 33, 44, 55, 66, 77, 88, 77, 99], 175)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [11, 22, 33, 44, 65, 55, 66, 3, 88, 99, 22, 22], 109)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [31, 42, 53, 5, 87, 97], 171)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [2, 11, 0, 4, 10, 4, 4, 6, 9, 77, 11, 10, 6, 10], 20)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [45, 21, 33, 65, 55, 64, 88, 99, 22, 65], 133)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [2, 2, 31, 2, 5, 5, 5, 5], 41)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [75, 1, 2, 3, 4, 5, 22, 6, 7, 9, 2], 82)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [4, 1, 55, 2, 2, 1, 0, 1, 1, 5, 5, 33, 1], 62)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1, 1, 1], 104)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [65, 67, 11, 23, 98, 33, 44, 55, 66, 77, 88, 77, 99, 67], 175)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [4, 3, 4, 4, 6, 9, 12, 6, 8, 11, 10, 8, 9, 6], 9)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [2, 11, 0, 4, 10, 4, 4, 6, 9, 11, 10, 8], 9)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [12, 11, 22, 33, 6, 65, 55, 98, 66, 89, 88, 22, 23, 65, 88, 88], 78)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [99, 4, 1, 4, 1, 4, 1, 4], 102)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [4, 2, 4, 4, 6, 9, 12, 8, 11, 12, 10, 8], 11)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [11, 12, 32, 56, 44, 6, 64, 55, 66, 88, 99, 64, 22, 22], 110)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [2, 2, 2, 1, 22, 1, 5, 5], 5)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [1, 1, 1, 1, 2, 1, 1, 22, 1, 1, 1, 1, 22], 5)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [1, 11, 1, 1, 4, 1, 4, 1, 1, 1, 1], 4)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [3, 3, 4, 4, 119, 12, 33, 9], 155)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [1, 1, 1, 5, 1, 1, 1, 5, 1, 1], 5)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [3, 4, 4, 6, 9, 8, 11, 10, 8, 9], 23)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 0, 1, 1, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1, 1], 11)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [1, 1, 1, 1, 1, 1, 97, 1, 1, 1], 101)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [86, 2, 3, 65, 5, 6, 42, 53, 77, 2, 9, 10], 94)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [11, 12, 32, 56, 44, 6, 64, 55, 66, 88, 99, 22, 22, 22], 110)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [89, 2, 4, 2, 4, 5, 1, 6, 2], 90)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [2, 1, 3, 1, 119, 5, 5, 5], 127)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [2, 5, 2, 2, 33, 1, 1, 5, 5, 5, 42, 1, 1, 5, 5, 1, 2, 1], 45)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [11, 22, 33, 100, 55, 66, 77, 88, 99, 66], 275)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [2, 5, 2, 2, 33, 1, 5, 5, 5, 42, 1, 1, 5, 5], 49)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [2, 3, 5, 6, 9, 8, 11, 10], 25)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [1, 2, 3, 4, 5, 6, 7, 2], 16)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [2, 2, 1, 1, 1, 5, 5, 98, 2], 7)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [1, 1, 1, 2, 1, 1, 8, 1, 1, 22, 1, 1, 1, 2], 6)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [2, 5, 2, 2, 33, 1, 1, 5, 5, 5, 42, 1, 5, 5], 44)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [23, 2, 3, 65, 5, 6, 42, 53, 77, 2, 9, 10], 117)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [0, 1, 2, 3, 4, 5, 75, 6, 7, 8], 82)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [2, 3, 4, 5, 88, 6, 9, 8, 11, 10, 86], 20)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [11, 22, 9, 33, 100, 55, 66, 77, 88, 99, 66], 20)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [2, 4, 3, 4, 7, 1, 5, 2], 15)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [2, 4, 2, 4, 5, 1, 4, 2, 4], 5)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [0, 1, 2, 2, 3, 4, 5, 6, 7, 9, 2], 15)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [2, 2, 1, 1, 1, 5, 56, 2], 2)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [2, 2, 1, 30, 2, 5, 5, 5], 6)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [2, 2, 1, 1, 1, 5, 5, 98, 2, 2], 7)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [2, 2, 2, 1, 1, 5, 5, 1], 6)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [1, 1, 1, 2, 1, 1, 56, 1, 1, 22, 1, 1, 1, 1, 2], 6)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [2, 1, 3, 1, 119, 5, 5, 23, 5], 132)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1, 1, 1, 1], 104)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [2, 1, 1, 1, 2, 1, 1, 1, 97, 1, 1, 97], 100)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [65, 11, 22, 33, 44, 65, 55, 66, 77, 88, 77, 99], 274)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [33, 1, 1, 1, 1, 1, 1, 1, 1, 1, 99, 1], 136)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [0, 2, 3, 77, 67, 6, 8, 9, 10], 70)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [11, 12, 32, 56, 6, 64, 55, 66, 88, 99, 64, 22, 22], 66)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [108, 0, 1, 2, 3, 3, 4, 5, 6, 7, 9, 2], 13)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [2, 2, 34, 1, 1, 1, 5, 5, 5, 5, 5, 5], 16)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [3, 3, 9, 4, 4, 6, 8, 9, 12, 8, 11, 10, 10, 8, 10, 12], 23)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [2, 11, 0, 4, 10, 56, 4, 6, 8, 11, 10, 8], 0)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [31, 42, 53, 64, 5, 76, 86, 97, 108, 119, 86], 89)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [2, 1, 1, 1, 1, 4, 6, 5, 5, 5, 5, 1], 12)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [1, 1, 1, 2, 1, 1, 1, 1, 1, 86, 1, 0, 1], 7)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [2, 2, 31, 2, 4, 5, 5, 5, 5], 41)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [2, 11, 0, 4, 4, 6, 9, 8, 11, 10, 8, 8, 0, 2], 20)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [2, 75, 56, 4, 11, 6, 44, 11, 10, 44], 11)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [2, 5, 2, 2, 1, 1, 5, 21, 5, 5, 1], 12)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [3, 3, 9, 4, 4, 6, 8, 9, 12, 8, 11, 10, 10, 8, 10, 12, 3], 26)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [2, 1, 3, 1, 1, 5, 5, 5, 1], 10)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [11, 22, 44, 54, 66, 88, 99, 22, 22, 33, 22, 22], 110)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 9, 11], 97)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [55, 3, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12, 3], 69)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [22, 33, 100, 65, 55, 66, 56, 99, 21, 0, 22, 100, 33, 88], 109)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [2, 1, 3, 1, 77, 3, 5, 5], 85)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, 0, 1, 108, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1, 1, 1], 11)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [11, 12, 22, 33, 44, 55, 66, 77, 88, 99, 54, 55], 11)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [2, 10, 3, 5, 5, 6, 7, 8, 9, 31, 10], 24)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [33, 1, 1, 1, 1, 0, 1, 1, 1, 1, 99, 1], 136)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [65, 11, 22, 33, 44, 65, 55, 66, 76, 88, 78, 99], 120)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [11, 33, 44, 55, 66, 88, 99, 0, 22, 33, 88, 33], 110)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [12, 22, 34, 86, 55, 44, 32, 76, 99, 77, 77, 55], 231)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [11, 22, 33, 44, 6, 55, 66, 99, 22, 22, 22, 6], 44)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [2, 11, 3, 5, 88, 9, 8, 1, 10], 3)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [33, 1, 2, 3, 4, 5, 6, 7, 9, 2], 42)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [0, 1, 2, 0, 4, 5, 6, 7, 8, 0], 0)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 1, 10], 1)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [31, 42, 53, 86, 97, 108], 181)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [3, 3, 3, 4, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11, 9, 8], 33)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [11, 11, 22, 33, 44, 55, 66, 77, 88, 99], 11)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1, 2, 1, 1], 6)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [75, 1, 2, 4, 6, 7, 9, 2, 4], 84)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [2, 65, 4, 6, 44, 11, 10, 44], 0)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [2, 7, 11, 4, 4, 6, 9, 7, 8, 11, 10, 8], 20)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [1, 1, 1, 44, 1, 1, 1, 1, 1], 5)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [1, 1, 1, 2, 1, 1, 1, 1, 55, 1, 97, 1, 1, 1], 157)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [3, 4, 6, 8, 11, 10], 14)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [3, 4, 6, 9, 108, 5, 8, 11, 33, 8], 36)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [65, 89, 11, 65, 22, 33, 44, 55, 66, 77, 77, 99, 10, 77, 88], 153)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [99, 1, 4, 1, 1, 5, 4, 99], 100)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [2, 2, 44, 1, 1, 5, 86, 5, 5], 6)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [11, 12, 22, 33, 44, 55, 66, 77, 88, 66, 99, 54, 55], 165)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [11, 53, 22, 33, 44, 65, 55, 66, 88, 56, 99, 0, 22, 33, 88], 165)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [55, 3, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12, 3, 11], 69)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [3, 3, 4, 4, 4, 12, 8, 33, 33, 8], 36)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5, 5, 5], 18)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [2, 4, 2, 4, 5, 1, 5, 30], 10)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [2, 2, 1, 1, 1, 5, 5, 98, 2, 98], 7)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [2, 4, 77, 76, 5, 5, 1, 4, 2, 4], 83)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [1, 1, 1, 1, 1, 2, 1, 1, 1, 32, 1, 1], 6)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [22, 33, 44, 88, 99, 33], 99)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [22, 33, 88, 5, 33, 33], 33)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 66, 33, 22, 22, 22, 33, 99], 143)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [3, 3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9, 12], 24)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [2, 3, 4, 5, 6, 9, 8, 11], 0)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [2, 4, 3, 2, 4, 5, 1, 4, 2, 4], 4)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [1, 55, 2, 86, 1, 1, 1, 5, 5, 1, 1], 9)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [2, 2, 2, 1, 1, 5, 5, 5, 1, 1, 5, 1], 12)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [0, 1, 2, 0, 4, 5, 5, 7, 8, 0], 5)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [3, 3, 9, 4, 4, 6, 7, 9, 12, 8, 11, 10, 10, 10, 8, 10, 12, 8], 30)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [11, 22, 33, 44, 65, 55, 66, 88, 99, 0, 22, 31, 33, 88], 241)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [2, 1, 1, 1, 2, 1, 1, 1, 97, 87, 1, 1, 97], 197)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1], 6)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [86, 2, 21, 4, 65, 6, 7, 8, 9, 10, 7, 10], 109)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [65, 22, 33, 55, 66, 77, 88, 65], 98)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [2, 2, 1, 1, 1, 1, 5, 5, 98, 2], 7)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [1, 1, 1, 2, 2, 1, 1, 1, 97, 1, 1, 1], 101)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [65, 10, 22, 4, 33, 44, 55, 76, 66, 77, 88, 22, 33], 186)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [55, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 10, 12, 3, 55], 121)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [1, 0, 0, 108, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1, 1, 1], 10)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [11, 12, 22, 33, 44, 55, 66, 77, 89, 99, 55, 22], 155)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [2, 11, 0, 4, 10, 4, 6, 9, 8, 11, 10, 8, 8], 0)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [11, 22, 33, 1, 44, 65, 55, 66, 88, 56, 99, 0, 22, 33, 88], 198)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [2, 2, 1, 2, 1, 5, 5, 5, 5], 12)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [0, 1, 2, 3, 4, 5, 6, 8], 0)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [0, 1, 3, 4, 5, 6, 7, 8, 10, 1], 15)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [0, 1, 1, 4, 1, 4, 1, 1, 1, 1], 4)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 4, 1, 4, 2, 1, 4, 1, 4, 4, 4, 1], 2)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [31, 42, 53, 5, 87, 97, 87, 53], 258)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [99, 1, 4, 1, 4, 1, 4, 10, 1, 4], 100)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [3, 3, 3, 5, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11], 24)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [1, 3, 4, 2, 4, 5, 1, 5, 4], 2)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [2, 64, 5, 2, 2, 1, 1, 1, 5, 21, 5, 5, 1], 17)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [12, 33, 1, 2, 4, 3, 5, 6, 7, 9, 2], 13)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [2, 1, 1, 5, 5, 5], 6)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [11, 22, 33, 44, 6, 65, 55, 66, 88, 99, 22], 99)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [31, 42, 53, 31, 76, 86, 97, 108, 119], 300)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [75, 1, 2, 4, 5, 6, 7, 9, 2, 4, 1, 2, 7], 95)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [1, 1, 3, 1, 2, 1, 1, 1, 1, 1, 97, 1, 1, 1], 104)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [1, 1, 1, 1, 1], 3)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [3, 1, 1, 1, 5, 5, 5, 1], 14)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [11, 22, 33, 100, 55, 66, 77, 88], 176)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [2, 10, 3, 5, 5, 6, 7, 8, 9, 31, 10, 31], 24)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [2, 3, 4, 6, 8, 9, 31, 9], 31)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [2, 2, 1, 1, 1, 5, 5, 5, 5, 5, 5, 5], 17)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [0, 74, 53, 2, 3, 5, 6, 8, 9, 10], 65)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [2, 2, 44, 1, 1, 5, 5], 6)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [2, 1, 4, 1, 4, 5, 1, 108], 1)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [3, 3, 4, 4, 6, 9, 75, 12, 8, 11, 34, 8, 3], 81)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1, 1, 1, 1, 1, 1, 1, 97, 108, 1, 1, 0, 1, 1, 1], 7)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [3, 5, 4, 6, 9, 119, 8, 12, 10, 8, 11], 23)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [65, 11, 22, 33, 65, 44, 65, 55, 66, 77, 88, 77, 99, 77, 66], 294)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [2, 3, 4, 5, 6, 8, 9, 31, 98], 9)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [3, 4, 4, 6, 1, 9, 8, 11, 10, 8, 9], 13)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [33, 31, 42, 53, 5, 86, 97], 135)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [2, 1, 1, 1, 4, 6, 5, 5, 5, 5, 1], 12)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [11, 22, 32, 44, 65, 55, 66, 3, 88, 99, 22, 22], 76)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [12, 33, 44, 55, 66, 77, 88, 99], 0)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 32, 9, 9], 9)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [2, 3, 4, 5, 6, 8, 9, 31, 10, 31], 9)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [86, 2, 3, 119, 4, 4, 5, 6, 7, 8, 9, 10], 24)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [3, 3, 4, 4, 7, 6, 6, 9, 11, 10, 44, 44], 21)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [33, 1, 1, 1, 1, 0, 1, 1, 1, 1, 99, 1, 1], 137)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [2, 1, 4, 4, 5, 1, 108, 1], 5)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [86, 33, 1, 2, 4, 3, 5, 6, 7, 9, 2], 13)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [3, 3, 4, 4, 6, 9, 12, 8, 11, 33, 8, 12, 33], 47)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [22, 33, 44, 88, 99, 32], 99)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [3, 3, 3, 4, 6, 9, 12, 8, 12, 10, 8, 9, 9, 11], 15)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [1], 1)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [2, 4, 6], 0)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [2, 4, 6, 1, 3, 5], 3)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [3, 5, 7, 9, 11], 21)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [1, -2, 5, 0, -3], 3)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [2, 5, 4, 6, 8], 0)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 2, 1, 1, 1, 1, 1, 1], 4)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [11, 89, 22, 33, 44, 55, 66, 77, 88, 99], 11)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [11, 89, 22, 33, 44, 55, 66, 88, 99], 110)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [31, 42, 53, 75, 86, 97, 119, 75], 203)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [2, 3, 4, 5, 6, 7, 8, 9, 5], 5)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [31, 42, 53, 64, 76, 75, 86, 97, 108, 119], 84)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 1, 2, 1, 1, 1, 1, 1, 1], 4)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [2, 3, 4, 6, 9, 8, 11, 10, 11], 31)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [31, 42, 53, 75, 86, 97, 120, 75], 84)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [1, 2, 1, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 2, 1, 1, 1, 1, 1], 4)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [2, 3, 5, 6, 6, 44, 8, 8, 5], 10)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [1, 2, 1, 1, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [31, 42, 53, 75, 97, 120, 75], 256)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [1, 1, 1, 1, 1, 1, 2, 1, 1, 1], 4)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [1, 1, 1, 2, 1, 0, 1, 1, 1, 1], 5)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [31, 42, 53, 75, 86, 97, 120, 75, 75], 159)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [1, 2, 1, 2, 1, 0, 1, 1, 1, 1, 1], 6)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [1, 2, 1, 1, 1, 1, 1, 1, 1, 9, 1], 6)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2], 0)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [31, 42, 3, 64, 75, 86, 97, 108, 119], 325)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 2], 4)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 2, 1, 1, 1, 99, 1, 1, 1, 1, 1], 6)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [0, 1, 44, 3, 4, 5, 6, 7, 43, 8], 43)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [31, 42, 53, 86, 97, 118, 75], 256)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [31, 42, 53, 75, 86, 97, 52, 119, 75], 159)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [31, 42, 53, 87, 97, 118, 75], 256)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [31, 42, 53, 75, 86, 97, 52, 119, 75, 75], 159)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [0, 1, 44, 3, 4, 5, 6, 7, 43], 43)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [31, 42, 53, 64, 76, 75, 86, 97, 7, 108, 119], 210)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [31, 42, 53, 86, 97, 118], 181)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [1, 2, 1, 1, 1, 99, 1, 1, 1, 0], 5)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0], 101)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [31, 42, 53, 87, 97, 118], 181)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [2, 3, 5, 6, 6, 44, 8, 5], 5)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [2, 3, 4, 5, 6, 9, 8, 11, 10, 11], 0)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [31, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75], 397)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [100, 52, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0], 5)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [100, 52, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 1], 6)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [3, 3, 5, 6, 6, 44, 8, 8, 5], 13)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [31, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75], 397)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [0, 1, 2, 3, 4, 5, 6, 7, 42, 1, 2], 0)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [31, 120, 42, 55, 53, 75, 86, 97, 52, 119, 75, 75], 159)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [31, 42, 53, 75, 86, 97, 120, 76, 75, 120], 159)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [31, 42, 42, 53, 75, 86, 97, 120, 75], 278)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [31, 42, 3, 64, 87, 75, 86, 97, 108, 119], 121)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88], 101)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [1, 2, 1, 1, 1, 99, 1, 66, 1, 0], 5)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [31, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 120, 53], 450)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [1, 1, 1, 2, 1, 0, 1, 1, 1], 5)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [31, 42, 53, 75, 86, 96, 120, 76, 75, 120, 75], 234)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88], 4)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [100, 52, 1, 2, 1, 1, 1, 99, 100, 1, 1, 0, 1], 5)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [0, 1, 3, 4, 5, 6, 7, 43, 8], 15)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 1], 103)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [1, 1, 1, 2, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 2], 0)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [31, 4, 42, 42, 53, 75, 97, 120, 75], 256)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [1, 2, 1, 2, 1, 0, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [100, 2, 3, 5, 6, 6, 44, 8, 8, 5], 3)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [1, 2, 1, 89, 1, 99, 1, 1, 1, 1, 1], 6)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [31, 75, 42, 53, 87, 97, 118, 75], 118)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [31, 42, 75, 86, 32, 97, 120, 76, 75, 120], 181)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [4, 2, 3, 4, 6, 7, 8, 9, 5], 8)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [31, 42, 3, 64, 75, 86, 97, 108, 119, 97], 325)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [31, 43, 53, 75, 97, 120, 75], 256)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [31, 42, 53, 75, 97, 120, 75, 75], 256)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [3, 3, 5, 6, 6, 44, 8, 5], 8)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [31, 42, 87, 53, 75, 86, 97, 120, 75, 75], 365)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [1, 2, 1, 1, 1, 88, 1, 1, 1], 5)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, 2, 1, 1, 1, 1, 1, 1, 1, 44, 1], 6)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [31, 42, 53, 64, 75, 86, 97, 108, 119, 53], 375)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [0, 1, 2, 2, 3, 4, 5, 6, 7, 8, 1, 2], 16)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [31, 96, 3, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75], 400)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [0, 0, 0, 0, 0, 75], 0)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [2, 4, 3, 4, 5, 7, 8, 9, 10], 8)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [2, 3, 4, 5, 6, 7, 7, 9, 5], 12)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [31, 42, 53, 75, 86, 97, 75], 159)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [31, 42, 42, 53, 75, 86, 97, 120, 75, 42], 278)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [0, 1, 118, 2, 3, 4, 5, 6, 7, 8], 15)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [2, 3, 5, 75, 32, 9, 8, 11, 10, 11], 5)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 6], 0)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [1, 1, 1, 119, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [1, 2, 1, 1, 119, 88, 1, 1], 122)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [31, 120, 42, 55, 53, 75, 86, 108, 52, 119, 75, 75], 159)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [31, 120, 42, 55, 53, 75, 86, 52, 119, 75, 75], 278)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [100, 2, 3, 5, 6, 6, 53, 44, 8, 8, 53, 5, 44, 44], 109)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [89, 1, 2, 3, 4, 5, 6, 7], 89)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1], 6)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [31, 42, 53, 97, 120, 75, 75], 159)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [1, 2, 1, 0, 1, 1, 1, 1], 4)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [1, 1, 2, 1, -1, 1, 1, 1, 1, 1, 1], 3)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [31, 42, 42, 53, 75, 86, 97, 97, 119, 75], 322)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [0, 0, 0, 0, -1, 75], -1)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [1, 2, 0, 1, 89, 1, 99, 1, 1, 1, 1, 1, 1], 192)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [1, 2, 1, 1, 119, 88, 1, 1, 119], 241)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [89, 3, 64, 75, 86, 97, 108, 119, 97], 186)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [2, 2, 2, 76, 1, 1, 1, 5, 5, 5, 5], 12)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [1, 1, 10, 1, 1, 1, 1, 1, 0], 3)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [31, 42, 3, 64, 75, 86, 97, 119, 86], 206)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [1, 1, 2, 1, 1, 1, 1, 0, 1], 4)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [0, 1, 2, 3, 10, 4, 5, 6, 7, 8, 1, 2, 2], 13)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 1, 1], 4)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1], 5)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [31, 42, 118, 53, 75, 86, 96, 120, 76, 75, 22, 120, 75, 120], 181)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [0, 1, 118, 2, 3, 4, 5, 10, 8], 8)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [11, 89, 22, 33, 44, 55, 66, 10, 77, 88, 99, 66], 187)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [1, 1, 2, 1, -1, 1, 6, 1, 1, 1, 1], 2)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [0, 1, 118, 2, 3, 4, 5, 10, 8, 1], 8)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [30, 31, 54, 42, 53, 86, 97, 118, 75, 97], 225)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [2, 3, 4, 5, 6, 9, 8, 11, 10, 8], 0)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [31, 42, 53, 75, 86, 43, 97, 120, 75], 256)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [1, 2, 1, 1, 119, 2, 88, 1, 1], 122)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [1, 2, 1, 2, 1, 1, 1, 1, 1, 9, 1], 6)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [31, 42, 42, 53, 75, 86, 98, 120, 75, 42], 181)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [0, 1, 2, 3, 4, 5, 7, 7, 8, 9, 10], 7)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [1, 2, 1, 89, 1, 99, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [89, 1, 2, 3, 4, 6, 7], 96)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [31, 120, 42, 53, 75, 86, 97, 52, 89, 119, 75, 75], 367)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 0], 0)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [11, 32, 89, 22, 33, 44, 55, 66, 77, 77, 88, 99, 11], 276)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [86, 42, 3, 64, 75, 86, 97, 108, 66, 97], 175)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [0, 1, 3, 4, 5, 7, 7, 43, 8], 15)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [31, 4, 42, 42, 53, 75, 97, 120, 75, 75], 256)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [1, 1, 2, 1, 0, 1, 0], 1)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [1, 1, 96, 55, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1], 5)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [1, 1, 10, 1, 1, 1, 1, 1, 0, 1], 3)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [1, 1, 2, 1, 0, 1, 1, 1, 0, 1, 1], 3)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [31, 4, 42, 42, 22, 53, 75, 97, 120, 75, 22, 22], 106)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [31, 42, 3, 64, 87, 75, 86, 97, 108, 119, 31], 152)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [0, 1, 2, 3, 5, 6, 7], 12)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [1, 1, 1, 2, 1, 0, 22, 1, 1, 1, 1], 5)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [0, 1, 2, 3, 4, 5, 6, 10, 42, 1, 2], 0)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [1, 1, 2, 1, 0, 1, 89, 1, 1, 0, 1, 1], 92)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [1, 2, 1, 1, 120, 119, 88, 1, 1, 119], 3)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [1, 1, 119, 88, 1, 1], 121)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [31, 43, 7, 53, 75, 86, 97, 120, 75, 75], 285)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [100, 52, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 1, 1], 6)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [31, 75, 10, 53, 87, 97, 118, 75], 118)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [89, 1, 2, 4, 5, 6, 7], 101)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [31, 42, 3, 64, 87, 75, 97, 108, 119], 337)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [1, 2, 1, 1, 120, 119, 1, 1, 119], 122)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [31, 42, 53, 75, 86, 97, 120, 76, 75, 119], 159)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [3, 3, 5, 6, 7, 44, 8, 5], 15)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [1, 2, 1, 0, 1, 1, 1, 1, 1], 5)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [86, 2, 1, 1, 1, 1, 1, 1, 66, 1, 44, 1, 1], 4)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [0, 0, 0, 0, 0, 32, 0], 0)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [31, 120, 2, 42, 55, 54, 53, 75, 86, 52, 119, 75, 75], 333)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [31, 42, 53, 75, 86, 97, 76, 75, 120], 84)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [1, 1, 1, 1, 1, 2, 2, 75, 1, 1, 2], 4)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [2, 31, 42, 53, 75, 86, 97], 172)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [31, 4, 42, 42, 22, 53, 75, 97, 120, 75, 22, 22, 31], 137)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [30, 2, 4, 6, 7], 7)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [65, 89, 3, 64, 75, 86, 97, 108, 119, 98, 97, 75], 456)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [2, 44, 4, 3, 4, 5, 7, 8, 9, 10], 16)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [1, 2, 1, 1, 120, 119, 1, 1, 119, 1], 122)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0], 4)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [76, 31, 42, 53, 75, 86, 97, 120, 76, 75, 120], 172)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [31, 42, 53, 86, 97, 87, 118], 181)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [89, 2, 3, 4, 5, 6, 7], 104)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [86, 2, 1, 1, 1, 1, 1, 1, 4, 1, 44, 1, 1], 4)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [1, 43, 1, 44, 2, 1, 0, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [31, 64, 42, 43, 53, 75, 97, 120, 75], 256)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [2, 2, 2, 1, 1, 0, 5, 5], 6)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [3, 3, 5, 6, 6, 44, 8, 8, 5, 3], 13)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [1, 99, 31, 2, 1, 1, 1, 99, 1, 1, 108, 1, 1], 36)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [89, 3, 33, 64, 75, 86, 97, 108, 119, 97, 75], 488)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [31, 120, 42, 55, 53, 75, 86, 108, 52, 119, 75, 108, 42, 75], 159)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [1, 1, 1, 119, 0, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [30, 42, 3, 64, 87, 75, 86, 97, 108, 119], 90)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [0, 1, 2, 3, 10, 4, 5, 7, 8, 1, 2, 2], 5)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [31, 42, 53, 64, 76, 75, 86, 97, 7, 108, 119, 75], 210)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [31, 42, 53, 75, 86, 97, 76, 75, 120, 31], 84)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 119], 103)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [100, 2, 3, 5, 6, 6, 53, 44, 8, 53, 5, 44, 44], 61)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [0, 7, 1, 2, 4, 5, 6, 7, 8, 1, 2, 0], 1)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [2, 2, 2, 1, 1, 1, 77, 5, 5, 5], 83)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [31, 42, 53, 53, 87, 97, 118, 53], 171)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [89, 1, 1, 3, 4, 5, 6, 7], 90)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [76, 89, 31, 42, 53, 30, 75, 86, 97, 120, 76, 75, 120, 97], 256)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [31, 53, 64, 76, 75, 86, 97, 7, 107, 119, 75, 75], 385)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [1, 1, 1, 120, 119, 1, 1, 119], 122)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [0, 1, 118, 2, 3, 4, 5, 6, 7, 8, 7], 22)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [31, 42, 55, 75, 86, 97, 77, 120, 42], 163)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [86, 42, 118, 53, 75, 86, 96, 120, 76, 75, 22, 120, 75, 120], 150)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [31, 76, 42, 55, 75, 86, 97, 77, 120, 42, 86], 203)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 1], 4)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [1, 1, 119, 88, 1, 0, 1], 122)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [1, 2, 0, 1, 89, 1, 99, 1, 2, 1, 1, 1, 1], 191)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [31, 43, 7, 53, 75, 75, 86, 6, 120, 75, 75], 188)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [31, 75, 10, 53, 87, 97, 118, 75, 31], 149)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [0, 1, 2, 3, 4, 5, 6, 31, 7, 8, 1, 2, 2], 8)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [2, 3, 65, 4, 6, 7, 7, 9, 5], 77)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [77, 52, 1, 2, 1, 1, 1, 99, 33, 1, 1, 1, 0, 1], 114)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [11, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0], 112)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [42, 53, 75, 86, 97, 76, 75, 120], 247)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [3, 3, 6, 44, 8, 22, 5, 3], 8)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [89, 1, 1, 3, 4, 5, 6, 7, 1, 7], 91)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [42, 96, 53, 97, 120, 75, 75, 120], 128)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [31, 120, 42, 53, 75, 86, 97, 76, 75, 75], 278)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [1, 2, 1, 1, 1, 1], 3)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [1, 1, 2, 1, -1, 1, 6, 1, 1, 1, 1, 2], 2)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 1, 2], 4)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [31, 66, 120, 42, 55, 53, 75, 86, 108, 52, 119, 75, 108, 42, 75], 355)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [1, 119, 88, 1, 1], 2)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [1, 1, 2, 1, 1, 1, 1, 1, 1, 1], 4)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [2, 2, 2, 1, 1, 1, 5, 1], 6)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [1, 1, 1, 119, 1, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [1, 2, 1, 1, 119, 88, 1, 1, 119, 1], 241)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [31, 42, 3, 87, 31, 86, 97, 108, 119], 281)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [1, 1, 96, 55, 1, 1, 1, 22, 2, 1, 1, 1, 1, 1, 55], 60)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [31, 42, 75, 86, 32, 97, 120, 76, 99, 120], 205)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [31, 42, 3, 64, 87, 75, 86, 97, 119], 240)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [1, 2, 0, 1, 89, 1, 99, 1, 2, 1, 1, 1, 1, 98], 191)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [1, 1, 1, 119, 2, 1, 119], 121)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [119, 31, 42, 53, 64, 75, 86, 97, 108, 1, 119], 238)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [11, 32, 89, 22, 33, 44, 55, 66, 77, 77, 88, 11], 265)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [97, 52, 1, 2, 1, 0, 1, 0], 100)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [2, 4, 3, 4, 5, 7, 8, 9], 8)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [1, 1, 1, 120, 119, 1, 1, 119, 1], 123)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [1, 2, 1, 0, 1, 1, 1, 1, 1, 1], 5)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [2, 2, 2, 1, 1, 5, 5, 5], 6)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [1, 2, 9, 2, 1, 0, 1, 1, 1, 1, 1, 1], 14)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [0, 0, 0, 0, 0, 32, -1, 0], -1)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [2, 42, 2, 1, 1, 0, 5, 5], 6)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [0, 1, 2, 1, -1, 1, 1, 1, 1, 1, 1, 1], 2)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 53, 1], 104)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [2, 31, 42, 22, 53, 75, 86, 97], 53)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [11, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 53, 1], 114)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [42, 53, 75, 86, 119, 97, 76, 75, 120, 120], 194)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [0, 4, 1, 118, 2, 3, 4, 5, 10, 8], 1)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [89, 1, 2, 3, 4, 6, 7, 4], 96)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [2, 42, 42, 1, 1, 0, 5, 5], 6)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [31, 42, 5, 97, 120, 75, 75, 97], 111)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [31, 41, 3, 87, 31, 86, 97, 108, 119], 281)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [100, 1, 2, 1, 1, 1, 1, 0], 2)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 1], 102)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [0, 1, 118, 2, 3, 4, 5, 6, 7, 8, 8, 118, 1], 16)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [31, 42, 42, 53, 75, 86, 97, 97, 119, 75, 97], 419)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [22, 42, 53, 75, 86, 97, 120, 75], 53)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [1, 2, 1, 1, 120, 64, 88, 1, 1, 119], 3)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [1, 2, 42, 1, 89, 66, 99, 1, 1, 1, 1, 1, 1], 192)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [2, 1, 1, 88, 1, 1, 1], 3)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [100, 2, 3, 5, 6, 6, 44, 8, 75, 5], 78)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 99], 200)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 6], 9)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [89, 1, 2, 3, 4, 5, 7], 96)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [1, 1, 96, 55, 1, 1, 1, 22, 2, 1, 1, 1, 1, 1, 55, 2], 60)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [1, 1, 2, 1, 86, 1, 1, 0, 77, 1, 1], 80)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [42, 53, 75, 86, 97, 120, 75, 75], 247)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [1, 1, 96, 55, 1, 0, 1, 22, 2, 1, 1, 1, 1, 1, 55, 2], 60)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [4, 41, 2, 3, 4, 6, 7, 8, 9, 5], 16)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [30, 31, 54, 42, 53, 86, 97, 118, 75, 97, 118], 225)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [0, 1, 44, 3, 4, 5, 6, 7, 66, 3], 0)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [1, 1, 1, 1, 2, 2, 75, 0, 1, 2], 78)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [42, 3, 64, 75, 86, 97, 119, 86], 119)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [76, 31, 42, 53, 75, 53, 97, 120, 76, 75, 120], 172)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [31, 4, 42, 42, 53, 75, 5, 97, 120, 75, 75], 164)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [31, 75, 10, 52, 87, 97, 118, 3, 75], 193)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [3, 3, 5, 6, 6, 44, 8, 88, 5], 13)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 2, 1], 3)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [0, 1, 2, 3, 4, 5, 6, 1, 10, 42, 1, 2], 1)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [30, 31, 54, 42, 53, 86, 97, 118, 97], 247)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [30, 31, 54, 42, 53, 86, 97, 118, 75, 118], 225)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [31, 42, 32, 75, 86, 32, 97, 120, 76, 75, 120, 42, 76], 128)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [1, 1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1], 4)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [31, 120, 42, 55, 53, 75, 86, 52, 22, 30, 75, 75], 159)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [1, 1, 2, 1, -1, 1, 6, 1, 1, 1], 1)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [11, 89, 22, 33, 44, 66, 88, 99], 11)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [31, 42, 87, 22, 53, 75, 86, 97], 171)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [42, 53, 75, 86, 119, 97, 76, 75, 120], 194)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [31, 42, 53, 86, 97, 87, 118, 42], 181)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [31, 120, 42, 55, 53, 75, 86, 52, 22, 30, 75, 87, 75], 234)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [31, 120, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 75], 234)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [0, 1, 118, 2, 117, 3, 4, 5, 10, 8, 1], 118)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [1, 2, 1, 2, 1, 1, 119, 1, 1, 1, 1, 1], 124)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [0, 1, 4, 5, 7, 7, 43, 8, 8], 50)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [1, 1, 10, 1, 2, 1, 1, 1, 1], 3)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 2, 1, 0], 3)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [11, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 2], 112)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [31, 42, 42, 53, 75, 86, 97, 97, 119, 75, 97, 53], 419)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [31, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75], 234)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [31, 42, 3, 64, 88, 75, 97, 108, 119], 250)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [0, 43, 0, 0, 0, 43, 0, 75], 0)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [89, 1, 2, 4, 4, 6, 7, 1], 96)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [2, 4, 3, 44, 4, 5, 7, 8, 8], 10)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [31, 4, 41, 42, 22, 53, 75, 97, 120, 75, 22], 147)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [1, 2, 1, -1, 1, 6, 1, 1, 1], 5)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [1, 1, 2, 1, 0, 1, 0, 1], 1)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [1, 2, 1, 89, 1, 2, 98, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [1, 31, 2, 1, 1, 1, 99, 1, 1, 41, 1, 1, 53, 1, 2], 156)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [0, 1, 8, 3, 4, 5, 6, 7, 43], 43)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [0, 7, 1, 2, 4, 5, 86, 7, 8, 1, 2, 0], 1)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [0, 1, 2, 2, 4, 5, 6, 7, 8, 1, 2, 0], 0)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [30, 42, 5, 97, 120, 75, 75, 97], 80)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [30, 31, 54, 42, 53, 97, 118, 97], 53)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [1, 1, 2, 1, 1, 0], 2)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [31, 120, 42, 55, 53, 75, 86, 52, 23, 30, 75, 75, 75], 257)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [1, 1, 1, 2, 1, -1, 1, 6, 1, 1, 1, 1, 2, 2], 6)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [31, 42, 53, 75, 86, 97, 52, 119], 84)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [1, 1, 2, 1, -1, 1, 1, 1, 1, 1, 1, 1], 3)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [65, 89, 3, 64, 75, 86, 97, 108, 119, 98, 97, 75, 3, 3], 459)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [1, 2, 1, 1, 1, 1, 1, 1, 1, 44, 1, 1], 6)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [31, 42, 87, 53, 75, 86, 97, 120, 75, 53], 365)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [1, 1, 1, 120, 119, 119, 1, 1, 119, 1], 241)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [1, 2, 1, 44, 2, 1, 0, 119, 1, 1, 9, 1, 1], 13)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [0, 1, 2, 2, 4, 5, 31, 7, 8, 1, 2, 0], 31)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [30, 65, 31, 54, 42, 53, 86, 97, 118, 75, 97], 128)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [1, 2, 1, 1, 0, 99, 1, 1, 1, 0], 4)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [1, 1, 119, 44, 1, 1], 121)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [42, 96, 97, 120, 75, 75, 120], 172)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [2, 3, 4, 5, 6, 9, 8, 11, 10, 8, 6], 0)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [1, 2, 42, 1, 100, 89, 66, 99, 1, 1, 1, 1, 1, 1, 1, 99], 5)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [1, 1, 96, 55, 1, 0, 1, 22, 2, 1, 1, 1, 1, 1, 55, 2, 1], 61)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [31, 120, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 51, 75], 210)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [1, 30, 1, 2, 1, 0, 22, 76, 1, 1, 1, 1], 5)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [0, 2, 3, 4, 6, 7, 8, 9, 10], 3)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 119, 1], 104)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [3, 2, 2, 2, 1, 1, 1, 5, 1], 6)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [76, 89, 31, 42, 53, 30, 75, 86, 97, 120, 76, 75, 120, 97, 120], 256)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [75, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75], 441)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [100, 1, 2, 1, 1, 99, 1, 1, 1, 0, 88, 99, 1], 4)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [1, 1, 2, 1, -1, 1, 1, 1, 1, 1, 1, 1, 1], 4)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [2, 42, 2, 1, 1, 0, 5], 6)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [2, 2, 1, 1, 1, 5, 2, 5], 2)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [1, 1, 1, 120, 119, 119, 1, 2, 1, 119, 1], 124)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [31, 42, 53, 64, 76, 75, 86, 97, 7, 108, 118, 119], 91)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [86, 42, 118, 53, 75, 86, 96, 31, 76, 75, 22, 120, 75, 120], 150)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [30, 2, 4, 6, 7, 4], 7)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [120, 31, 42, 53, 87, 97, 118, 87], 87)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [31, 120, 42, 55, 53, 75, 86, 52, 52, 30, 75, 87, 75, 87], 234)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [30, 65, 31, 54, 64, 42, 53, 86, 97, 118, 75, 97, 75], 331)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [1, 1, 1, 1, 1, 2, 2, 75, 1, 1, 2, 76, 1], 5)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [31, 42, 66, 53, 10, 87, 97, 118, 53], 181)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [1, 0, 2, 1, 1, 1, 99, 1, 1, 1, 0], 102)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [42, 3, 64, 87, 75, 86, 97, 108], 172)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [2, 2, 2, 1, 0, 1, 5, 5], 5)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1], 5)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [41, 1, 3, 4, 5, 7, 7, 43, 8], 56)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [1, 31, 2, 5, 1, 1, 99, 1, 1, 1, 1, 119, 1], 104)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [1, 2, 1, 1, 120, 119, 1, 1, 89, 1], 92)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [1, 1, 1, 44, 120, 119, 1, 1, 119, 1], 122)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [1, 2, 1, 22, 2, 1, 0, 119, 1, 1, 9, 1, 1], 13)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [31, 42, 5, 97, 120, 75, 75, 88], 111)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [31, 42, 3, 64, 88, 75, 97, 108, 31], 162)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [89, 2, 3, 119, 1, 5, 6, 7], 93)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [1, 1, 1, 1, 2, 2, 74, 75, 0, 1, 2], 2)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [118, 96, 53, 97, 120, 75, 75, 120], 128)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [1, 1, 2, 1, -1, 1, 6, 1, 66, 1, 1, 1], 1)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [42, 53, 86, 119, 97, 76, 75, 120], 172)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [1, 1, 2, 1, 86, 1, 1, 0, 77, 1, 1, 86], 80)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [0, 1, 44, 4, 5, 6, 7, 66, 3], 15)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [1, 2, 1, 43, 1, 1, 88, 1, 1, 1, 1], 5)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [31, 120, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 75, 53], 234)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [31, 120, 42, 53, 75, 86, 97, 52, 89, 119, 90, 75, 75], 367)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [31, 4, 42, 42, 53, 75, 97, 120, 75, 75, 53], 309)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [30, 42, 3, 64, 87, 75, 86, 97, 119], 209)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [1, 2, 42, 1, 6, 66, 99, 1, 1, 1, 1, 1, 1], 103)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [1, 2, 1, 1, 120, 76, 119, 1, 1, 119, 1], 123)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [0, 1, 2, 2, 3, 4, 5, 6, 7, 31, 8, 1, 2, 8], 15)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [89, 4, 5, 6, 7, 6], 101)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [89, 3, 52, 64, 75, 86, 97, 108, 119, 97, 75, 89], 455)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [30, 31, 54, 42, 53, 86, 97, 118, 75, 97, 118, 54], 225)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [100, 1, 2, 1, 1, 1, 1, 0, 0], 2)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [100, 52, 1, 2, 1, 1, 1, 99, 1, 2, 1, 1, 0, 1], 5)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [100, 52, 1, 2, 1, 1, 1, 31, 99, 1, 1, 1, 0, 1], 103)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1], 6)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [31, 42, 3, 64, 87, 75, 64, 86, 97, 108, 119, 31], 337)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [1, 2, 1, 1, 1, 88, 1, 1, 1, 1], 5)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [1, 1, 2, 1, 0, 1, 0, 97], 1)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [30, 42, 3, 64, 87, 2, 75, 86, 97, 119, 3], 265)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [1, 2, 1, 89, 1, 99, 10, 1, 1, 1, 1, 1], 5)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [31, 120, 2, 42, 55, 54, 53, 75, 119, 75, 75, 120], 333)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [1, 1, 119, 0, 1, 1, 1, 1, 1, 1], 123)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [4, 3, 4, 5, 7, 8, 9], 16)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [31, 120, 42, 75, 120, 41, 53, 75, 86, 97, 52, 119, 75, 75, 75, 53], 234)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, [1, 2, 1, 43, 1, 1, 88, 1, 1, 1], 4)
    puts "ok 998 HEP_OK_TOKEN"
    check(999, [31, 42, 53, 75, 86, 97, 52, 75, 53], 137)
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, [4, 41, 2, 3, 4, 6, 7, 8, 9, 5, 9], 25)
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, [1, 119, 88, 1, 1, 1], 2)
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, [31, 120, 76, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 51, 75], 513)
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, [30, 42, 3, 64, 87, 75, 86, 108, 119], 209)
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, [86, 2, 2, 1, 1, 1, 1, 1, 1, 4, 107, 44, 1, 1], 111)
    puts "ok 1004 HEP_OK_TOKEN"
  end
end
