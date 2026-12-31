require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, side_a, side_b, side_c, expected)
      got = right_angle_triangle?(side_a, side_b, side_c)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, 3, 4, 5, true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 1, 2, 3, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 10, 6, 8, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 2, 2, 2, false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 7, 24, 25, true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 10, 5, 7, false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 5, 12, 13, true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 15, 8, 17, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 48, 55, 73, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 1, 1, 1, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 2, 2, 10, false)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 9, 12, 15, true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 20, 21, 29, true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 7, 9, 12, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 8, 15, 17, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 6, 8, 10, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 4, 7, 8, false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 12, 16, 20, true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 3, 5, 6, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 3, 4, 6, false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 5, 13, 12, true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 15, 17, 6, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 12, 21, 20, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 5, 4, 8, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 12, 21, 21, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 16, 7, 20, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 16, 8, 20, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 3, 5, 3, false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 16, 5, 20, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 12, 10, 20, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 6, 8, 13, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 12, 11, 20, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 16, 6, 6, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 15, 6, 21, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 5, 12, 20, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 3, 8, 7, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 20, 7, 20, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 20, 21, 21, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 21, 21, 21, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 10, 19, 19, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 5, 16, 20, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 20, 21, 30, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 6, 6, 21, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 12, 7, 20, false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 30, 8, 8, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 20, 21, 23, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 13, 16, 20, false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 5, 5, 17, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 12, 4, 21, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 19, 11, 20, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 21, 5, 21, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 21, 20, 21, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 22, 5, 21, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 16, 21, 21, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 19, 11, 11, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 13, 20, 23, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 9, 8, 13, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 12, 10, 10, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 5, 12, 21, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 20, 23, 21, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 5, 12, 30, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 6, 12, 20, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 3, 4, 3, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 5, 13, 21, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 11, 10, 11, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 13, 13, 23, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 21, 17, 21, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 16, 5, 21, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 20, 5, 21, false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 30, 23, 21, false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 21, 21, 20, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 9, 12, 14, false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 20, 5, 20, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 20, 22, 20, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 17, 5, 10, false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 5, 5, 5, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 24, 23, 24, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 11, 12, 11, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 11, 11, 12, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 3, 5, 21, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 16, 9, 6, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 5, 22, 21, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 12, 13, 21, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 20, 22, 5, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 5, 6, 6, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 20, 20, 20, false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 3, 16, 5, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 22, 13, 21, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 16, 8, 19, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 8, 16, 18, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 24, 8, 7, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 20, 22, 31, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 31, 23, 21, false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 21, 20, 20, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 17, 8, 20, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 20, 21, 20, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 7, 24, 6, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 6, 21, 21, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 4, 23, 21, false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 24, 8, 8, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 19, 19, 19, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 12, 13, 12, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 23, 21, 21, false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 20, 11, 20, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 24, 24, 24, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 22, 13, 5, false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 16, 9, 15, false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 22, 9, 5, false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 20, 23, 5, false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 11, 12, 15, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 8, 12, 8, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 10, 120, 240, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 13, 14, 15, false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 25, 60, 65, true)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 12, 35, 37, true)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 10001, 10000, 1, false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 399, 456, 762, false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 383, 226, 495, false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 77, 110, 138, false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 2020, 2021, 1, false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 14, 76, 110, false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 12, 15, 15, false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 10001, 10000, 10000, false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 495, 226, 226, false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 495, 495, 495, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 12, 383, 37, false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 10001, 10001, 10001, false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 11, 383, 37, false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 11, 9, 36, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 10001, 10000, 10001, false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 12, 35, 138, false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 13, 14, 16, false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 2020, 1, 2020, false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 12, 25, 37, false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 495, 60, 495, false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 495, 60, 496, false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 60, 496, 496, false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 11, 456, 9, false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 12, 14, 16, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 13, 14, 13, false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 12, 226, 36, false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 76, 16, 2020, false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 25, 65, 37, false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 10001, 495, 10001, false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 25, 65, 16, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 35, 138, 35, false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 9, 10001, 10001, false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 15, 13, 13, false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 11, 12, 14, false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 12, 14, 60, false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 11, 119, 120, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 120, 12, 15, false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 14, 10001, 2022, false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 65, 10001, 2022, false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 455, 399, 456, false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 16, 76, 2020, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 10, 120, 10, false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 13, 456, 13, false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 2022, 75, 2020, false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 138, 138, 15, false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 119, 120, 240, false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, 12, 2020, 37, false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, 137, 36, 138, false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 496, 495, 495, false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 14, 60, 60, false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, 13, 15, 13, false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, 119, 383, 15, false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, 14, 14, 14, false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, 495, 59, 60, false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, 383, 137, 495, false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, 12, 2020, 12, false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, 496, 10000, 10000, false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, 9, 10000, 10001, false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, 2020, 2019, 2019, false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, 65, 60, 60, false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, 75, 2020, 76, false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, 16, 75, 2020, false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, 35, 12, 35, false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, 11, 12, 456, false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, 65, 37, 37, false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, 35, 240, 138, false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, 137, 36, 455, false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, 10, 76, 2022, false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, 384, 37, 11, false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, 384, 385, 11, false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, 26, 25, 26, false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, 10000, 35, 10000, false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, 10, 384, 13, false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, 2020, 12, 2019, false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, 25, 383, 2019, false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, 25, 24, 65, false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, 65, 10000, 10001, false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, 11, 457, 9, false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, 14, 495, 14, false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, 399, 120, 13, false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, 65, 59, 65, false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, 2019, 138, 138, false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, 10002, 10001, 10002, false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, 226, 65, 60, false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, 10000, 10001, 2022, false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, 495, 496, 226, false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, 1, 14, 14, false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, 2020, 2019, 10000, false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, 762, 120, 120, false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, 2020, 2020, 24, false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, 119, 383, 119, false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, 15, 495, 14, false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, 12, 66, 66, false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, 2019, 2019, 2019, false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, 11, 11, 9, false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, 13, 14, 9999, false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, 14, 10001, 14, false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, 25, 37, 37, false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, 137, 10, 455, false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, 455, 38, 37, false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, 35, 138, 138, false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, 12, 15, 25, false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, 456, 456, 495, false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, 65, 10000, 65, false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, 1, 13, 14, false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, 66, 16, 16, false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, 384, 12, 16, false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, 10, 9, 119, false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, 119, 10, 10, false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, 383, 762, 383, false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, 2019, 138, 139, false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, 137, 455, 455, false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, 14, 60, 14, false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, 16, 10001, 35, false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, 65, 2023, 2023, false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, 65, 2023, 2019, false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, 16, 10001, 10002, false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, 12, 12, 12, false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, 25, 384, 65, false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, 37, 226, 495, false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, 13, 10001, 13, false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, 77, 110, 77, false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, 9, 36, 36, false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, 2023, 120, 120, false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, 15, 14, 14, false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, 16, 16, 75, false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, 37, 385, 37, false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, 61, 65, 60, false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, 15, 2022, 2022, false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, 2020, 1, 1, false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, 34, 139, 138, false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, 66, 37, 36, false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, 13, 16, 13, false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, 10000, 383, 10001, false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, 35, 12, 12, false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, 25, 762, 65, false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, 16, 14, 14, false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, 37, 226, 37, false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, 25, 37, 14, false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, 10, 120, 496, false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, 12, 14, 17, false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, 10, 66, 76, false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, 110, 77, 110, false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, 12, 66, 65, false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, 1, 455, 455, false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, 12, 15, 12, false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, 13, 10001, 10001, false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, 2022, 456, 2020, false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, 383, 119, 119, false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, 384, 15, 66, false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, 25, 12, 15, false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, 14, 24, 60, false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, 456, 456, 10, false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, 138, 138, 384, false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, 10, 16, 120, false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, 14, 15, 65, false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, 10000, 10001, 10000, false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, 2021, 66, 12, false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, 9999, 456, 455, false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, 35, 11, 12, false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, 13, 2020, 12, false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, 10001, 10002, 10001, false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, 60, 60, 60, false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, 9, 2020, 1, false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, 10000, 10000, 10000, false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, 12, 75, 12, false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, 139, 139, 139, false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, 110, 77, 9999, false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, 15, 10001, 15, false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, 17, 2022, 1, false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, 35, 35, 2020, false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, 76, 10000, 10000, false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, 11, 2020, 37, false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, 119, 2021, 66, false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, 2023, 65, 10000, false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, 24, 16, 16, false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, 383, 36, 37, false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, 456, 456, 38, false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, 1, 12, 60, false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, 36, 59, 496, false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, 138, 35, 35, false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, 383, 16, 36, false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, 67, 16, 16, false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, 65, 65, 59, false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, 2023, 67, 10000, false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, 9999, 383, 75, false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, 38, 495, 10000, false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, 399, 59, 65, false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, 495, 59, 67, false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, 11, 13, 456, false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, 2022, 2022, 2020, false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, 76, 26, 26, false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, 119, 66, 66, false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, 10001, 16, 16, false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, 59, 10001, 10001, false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, 16, 14, 15, false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, 8, 10001, 10000, false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, 26, 12, 12, false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, 384, 16, 66, false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, 9, 10000, 10000, false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, 35, 10000, 10000, false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, 10002, 12, 66, false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, 110, 138, 110, false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, 10000, 65, 10000, false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, 10001, 26, 10002, false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, 11, 383, 383, false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, 10, 240, 10, false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, 495, 12, 495, false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, 456, 456, 385, false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, 9999, 110, 75, false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, 61, 12, 12, false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, 240, 67, 16, false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, 17, 10000, 10001, false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, 11, 9, 11, false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, 13, 14, 14, false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, 10002, 10001, 16, false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, 11, 2020, 11, false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, 13, 226, 226, false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, 10001, 10000, 138, false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, 119, 25, 15, false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, 61, 59, 60, false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, 12, 10001, 10001, false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, 12, 37, 37, false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, 10000, 10001, 10001, false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, 399, 120, 398, false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, 75, 12, 12, false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, 456, 455, 385, false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, 2022, 67, 10000, false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, 495, 58, 65, false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, 14, 1, 14, false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, 14, 496, 138, false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, 10000, 495, 383, false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, 10, 2021, 119, false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, 119, 10, 2021, false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, 13, 65, 59, false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, 13, 495, 495, false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, 77, 110, 76, false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, 26, 10000, 26, false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, 37, 37, 37, false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, 16, 495, 60, false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, 9, 9999, 67, false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, 2020, 12, 75, false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, 9, 9, 2020, false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, 10000, 17, 457, false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, 12, 37, 17, false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, 456, 13, 455, false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, 12, 15, 17, false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, 10, 12, 15, false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, 456, 2021, 13, false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, 26, 66, 26, false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, 2022, 399, 2020, false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, 10000, 12, 12, false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, 37, 38, 37, false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, 25, 762, 10002, false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, 13, 35, 35, false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, 24, 10001, 16, false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, 35, 35, 2023, false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, 456, 455, 386, false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, 67, 226, 495, false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, 65, 16, 9, false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, 457, 137, 10, false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, 10001, 16, 10001, false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, 496, 16, 10002, false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, 35, 240, 35, false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, 26, 398, 26, false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, 2021, 399, 139, false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, 226, 35, 226, false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, 383, 137, 137, false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, 61, 226, 65, false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, 14, 14, 10001, false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, 15, 12, 2022, false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, 76, 75, 2020, false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, 16, 16, 120, false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, 9, 2022, 39, false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, 12, 65, 65, false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, 11, 456, 456, false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, 2022, 15, 2022, false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, 494, 495, 495, false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, 119, 383, 14, false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, 58, 61, 66, false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, 11, 494, 11, false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, 13, 65, 67, false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, 10000, 13, 10000, false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, 2019, 11, 11, false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, 110, 8, 2019, false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, 14, 383, 119, false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, 10000, 10, 10000, false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, 65, 383, 10000, false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, 10001, 495, 8, false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, 10001, 383, 10001, false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, 10000, 495, 8, false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, 8, 9, 10000, false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, 35, 35, 2021, false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, 12, 36, 37, false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, 495, 59, 75, false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, 13, 13, 13, false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, 12, 13, 226, false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, 2020, 494, 24, false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, 110, 8, 60, false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, 137, 2021, 137, false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, 384, 457, 12, false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, 13, 15, 15, false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, 10001, 2022, 13, false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, 11, 11, 11, false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, 36, 59, 10000, false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, 15, 12, 25, false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, 16, 455, 495, false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, 87, 24, 49, false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, 87, 10001, 35, false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, 10001, 37, 495, false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, 38, 120, 38, false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, 399, 399, 37, false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, 226, 66, 457, false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, 61, 65, 65, false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, 399, 119, 13, false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, 12, 15, 61, false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, 9, 12, 2022, false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, 10, 12, 12, false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, 34, 17, 138, false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, 10000, 383, 383, false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, 13, 65, 15, false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, 65, 58, 13, false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, 2021, 13, 49, false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, 37, 58, 35, false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, 10002, 16, 10003, false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, 110, 2019, 110, false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, 59, 65, 59, false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, 9, 2023, 2022, false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, 455, 10, 11, false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, 136, 12, 137, false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, 226, 383, 35, false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, 39, 38, 14, false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, 77, 76, 110, false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, 12, 386, 2023, false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, 110, 2019, 12, false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, 138, 2023, 67, false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, 385, 2022, 10001, false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, 16, 1, 383, false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, 36, 60, 59, false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, 13, 10002, 15, false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, 59, 65, 65, false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, 25, 10001, 25, false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, 10, 11, 10, false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, 58, 226, 383, false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, 495, 120, 67, false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, 119, 120, 120, false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, 75, 10001, 16, false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, 2019, 65, 37, false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, 76, 120, 240, false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, 16, 16, 14, false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, 2021, 49, 13, false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, 10000, 9999, 119, false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, 456, 456, 456, false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, 76, 16, 76, false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, 13, 13, 15, false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, 36, 39, 35, false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, 383, 10, 383, false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, 10002, 10002, 457, false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, 10000, 2023, 10001, false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, 9, 119, 10, false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, 398, 14, 14, false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, 110, 8, 2023, false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, 120, 67, 120, false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, 66, 36, 36, false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, 494, 16, 10002, false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, 38, 65, 37, false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, 35, 65, 15, false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, 59, 11, 65, false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, 16, 49, 66, false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, 76, 75, 11, false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, 12, 16, 15, false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, 76, 240, 120, false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, 24, 65, 136, false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, 137, 2020, 12, false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, 87, 87, 35, false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, 15, 14, 139, false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, 383, 119, 383, false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, 137, 13, 226, false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, 38, 25, 37, false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, 12, 384, 12, false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, 49, 2022, 2022, false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, 77, 2019, 139, false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, 37, 457, 137, false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, 67, 457, 67, false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, 457, 2020, 37, false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, 10002, 457, 457, false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, 2023, 120, 136, false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, 2023, 1, 120, false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, 65, 138, 15, false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, 25, 12, 10, false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, 10, 76, 110, false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, 10000, 65, 66, false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, 398, 24, 65, false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, 17, 75, 26, false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, 10001, 10001, 10000, false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, 2020, 15, 2020, false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, 385, 2020, 12, false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, 15, 12, 2019, false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, 455, 455, 455, false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, 2021, 13, 13, false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, 398, 496, 495, false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, 11, 36, 35, false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, 76, 12, 36, false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, 383, 37, 12, false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, 67, 10, 240, false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, 39, 496, 385, false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, 66, 37, 398, false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, 60, 65, 60, false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, 58, 62, 66, false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, 12, 74, 12, false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, 10002, 10002, 762, false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, 9999, 75, 2020, false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, 495, 60, 75, false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, 10001, 762, 10002, false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, 1, 455, 1, false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, 139, 139, 138, false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, 77, 36, 36, false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, 383, 14, 14, false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, 60, 60, 61, false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, 60, 496, 15, false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, 2023, 49, 2019, false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, 457, 110, 10002, false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, 2022, 65, 383, false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, 398, 12, 15, false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, 35, 35, 36, false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, 119, 384, 15, false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, 77, 77, 110, false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, 2020, 11, 24, false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, 2019, 65, 36, false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, 11, 25, 35, false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, 12, 15, 18, false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, 13, 12, 15, false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, 384, 2021, 12, false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, 26, 25, 25, false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, 11, 383, 11, false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, 37, 37, 138, false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, 77, 26, 139, false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, 384, 11, 384, false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, 2019, 400, 2020, false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, 139, 138, 138, false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, 138, 138, 138, false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, 64, 25, 65, false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, 35, 35, 35, false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, 14, 76, 18, false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, 120, 240, 240, false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, 37, 227, 495, false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, 383, 25, 383, false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, 34, 2020, 74, false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, 398, 59, 65, false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, 457, 39, 457, false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, 384, 14, 75, false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, 399, 39, 496, false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, 35, 34, 17, false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, 25, 65, 25, false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, 110, 2019, 2019, false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, 457, 12, 139, false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, 26, 25, 15, false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, 385, 2021, 12, false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, 762, 65, 25, false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, 73, 12, 12, false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, 13, 12, 385, false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, 139, 60, 61, false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, 120, 13, 120, false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, 110, 138, 111, false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, 2021, 65, 65, false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, 10, 120, 120, false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, 399, 39, 38, false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, 398, 58, 398, false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, 456, 457, 12, false)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, 49, 65, 15, false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, 12, 456, 10, false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, 10001, 399, 10001, false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, 385, 10001, 14, false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, 400, 87, 139, false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, 67, 15, 26, false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, 12, 456, 456, false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, 76, 60, 76, false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, 2022, 2020, 2020, false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, 15, 16, 12, false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, 13, 60, 60, false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, 382, 11, 383, false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, 8, 9, 10001, false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, 65, 37, 36, false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, 15, 15, 15, false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, 87, 138, 138, false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, 37, 24, 37, false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, 10001, 17, 10001, false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, 17, 25, 25, false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, 16, 121, 121, false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, 495, 496, 496, false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, 65, 37, 65, false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, 2018, 2018, 18, false)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, 58, 65, 66, false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, 16, 75, 16, false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, 75, 11, 2020, false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, 14, 139, 10001, false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, 383, 37, 65, false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, 11, 37, 2018, false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, 37, 386, 68, false)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, 2018, 1, 9999, false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, 495, 496, 495, false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, 8, 7, 10, false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, 110, 49, 49, false)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, 456, 457, 456, false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, 495, 17, 496, false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, 1, 1, 2, false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, 3, 4, 7, false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, 5, 3, 4, true)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, 4, 5, 3, true)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, 1, 2, 1, false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, 2, 1, 1, false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, 2, 2, 5, false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, 13, 14, 226, false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, 10001, 1, 1, false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, 60, 10000, 1, false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, 9, 495, 12, false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, 13, 60, 13, false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, 120, 120, 240, false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, 457, 457, 456, false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, 10000, 457, 10000, false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, 13, 2019, 226, false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, 13, 120, 226, false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, 9, 12, 13, false)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, 8, 12, 13, false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, 457, 10000, 10000, false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, 2021, 2, 2, false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, 226, 457, 456, false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, 14, 10000, 10000, false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, 10, 495, 12, false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, 14, 9, 495, false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, 762, 763, 762, false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, 10001, 1, 25, false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, 2021, 456, 2, false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, 9, 9, 12, false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, 10000, 10000, 1, false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, 10001, 1, 457, false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, 2021, 2, 3, false)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, 9, 12, 9, false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, 9, 12, 12, false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, 10000, 1, 1, false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, 77, 13, 226, false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, 10, 495, 25, false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, 226, 240, 120, false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, 10001, 2020, 457, false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, 14, 240, 14, false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, 9, 12, 3, false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, 2020, 225, 1, false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, 77, 138, 77, false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, 8, 456, 762, false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, 457, 77, 456, false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, 10001, 1, 10001, false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, 9, 12, 11, false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, 457, 457, 9, false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, 12, 2, 3, false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, 226, 2, 2, false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, 8, 25, 12, false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, 120, 120, 120, false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, 2020, 1, 60, false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, 383, 227, 495, false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, 457, 12, 37, false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, 763, 763, 12, false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, 8, 495, 12, false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, 763, 457, 456, false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, 10001, 3, 10001, false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, 65, 2, 3, false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, 10001, 14, 77, false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, 15, 226, 12, false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, 14, 12, 15, false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, 13, 13, 226, false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, 11, 13, 14, false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, 10001, 110, 2, false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, 763, 12, 763, false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, 60, 12, 763, false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, 455, 2, 2, false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, 763, 227, 77, false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, 226, 12, 240, false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, 13, 226, 10000, false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, 10002, 65, 2, false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, 10000, 9999, 1, false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, 9999, 9999, 2, false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, 763, 457, 763, false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, 13, 226, 227, false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, 2021, 8, 8, false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, 11, 10000, 456, false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, 226, 9, 240, false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, 1, 2019, 9999, false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, 138, 456, 10001, false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, 457, 10001, 10001, false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, 35, 496, 495, false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, 14, 240, 495, false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, 226, 241, 12, false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, 763, 496, 763, false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, 65, 60, 3, false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, 12, 37, 225, false)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, 457, 457, 457, false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, 65, 2, 65, false)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, 10000, 10001, 1, false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, 225, 12, 225, false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, 2020, 2021, 2020, false)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, 11, 35, 37, false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, 242, 12, 13, false)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, 225, 2020, 2021, false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, 12, 2, 12, false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, 763, 762, 227, false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, 456, 12, 37, false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, 763, 763, 763, false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, 457, 12, 10001, false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, 138, 2020, 10002, false)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, 14, 457, 77, false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, 11, 60, 763, false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, 138, 3, 3, false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, 26.117120159873124, 94.48837938393268, 94.48837938393268, false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, 10000, 10001, 111, false)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, 35, 37, 37, false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, 12, 11, 13, false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, 120, 14, 25, false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, 1, 8, 2, false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, 13, 36, 37, false)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, 10001, 13, 9, false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, 14, 15, 15, false)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, 241, 9, 9, false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, 2021, 2, 36, false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, 2, 2, 2021, false)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, 242, 226, 13, false)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, 138, 137, 1, false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, 10001, 2021, 10002, false)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, 456, 12, 12, false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, 12, 13, 13, false)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, 457, 456, 2022, false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, 383, 13, 13, false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, 763, 496, 764, false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, 10002, 763, 3, false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, 15, 241, 10000, false)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, 36, 36, 36, false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, 120, 2022, 240, false)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, 10, 12, 9, false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, 9999, 2, 2, false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, 1, 15, 227, false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, 94.48837938393268, 26.117120159873124, 93.65019636949225, false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, 60, 13, 763, false)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, 2, 2021, 2021, false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, 496, 227, 495, false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, 15, 495, 9999, false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, 14, 2, 15, false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, 399, 762, 762, false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, 2, 26, 25, false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, 110, 241, 12, false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, 225, 226, 240, false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, 2020, 1, 10, false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, 138, 455, 10002, false)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, 2019, 1, 1, false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, 10000, 10002, 111, false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, 10, 227, 227, false)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, 15, 3, 1, false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, 2021, 13, 3, false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, 15, 496, 9999, false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, 26, 2, 2, false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, 2020, 457, 457, false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, 94.82545294464254, 26.117120159873124, 94.48837938393268, false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, 241, 111, 12, false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, 77, 12, 12, false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, 11, 12, 240, false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, 242, 227, 495, false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, 137, 10000, 240, false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, 10001, 10, 1, false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, 13, 3, 3, false)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, 225, 13, 13, false)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, 137, 240, 137, false)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, 242, 496, 495, false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, 110, 26, 12, false)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, 11, 61, 763, false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, 137, 9999, 240, false)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, 10000, 60, 763, false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, 77, 10002, 111, false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, 13, 456, 456, false)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, 35, 457, 456, false)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, 10, 12, 10001, false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, 13, 10002, 12, false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, 2021, 13, 9999, false)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, 2019, 2019, 457, false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, 457, 456, 457, false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, 240, 9, 9, false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, 457, 225, 3, false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, 94.48837938393268, 26.117120159873124, 26.117120159873124, false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, 10001, 8, 495, false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, 9999, 3, 3, false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, 8, 240, 9, false)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, 65, 60, 65, false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, 11, 15, 240, false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, 226, 120, 226, false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, 2, 25, 25, false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, 10001, 111, 77, false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, 2022, 77, 138, false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, 10000, 64, 10000, false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, 10000, 35, 1, false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, 138, 37, 225, false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, 239, 240, 14, false)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, 457, 456, 456, false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, 138, 2, 36, false)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, 13, 26, 2, false)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, 13, 239, 12, false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, 763, 13, 763, false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, 37, 26, 26, false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, 764, 3, 2, false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, 10001, 8, 10001, false)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, 457, 61, 2022, false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, 64, 66, 64, false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, 60, 12, 3, false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, 10, 10000, 227, false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, 10001, 2022, 10001, false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, 14, 136, 77, false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, 763, 8, 763, false)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, 111, 10002, 13, false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, 35, 457, 457, false)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, 457, 10001, 10000, false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, 2021, 15, 14, false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, 241, 12, 12, false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, 8, 12, 11, false)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, 12, 10, 13, false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, 14, 12, 13, false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, 9, 495, 9, false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, 11, 15, 15, false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, 11, 10002, 111, false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, 14, 36, 36, false)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, 13, 120, 225, false)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, 8, 11, 12, false)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, 457, 10002, 226, false)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, 2, 495, 495, false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, 226, 111, 226, false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, 9998, 2, 9999, false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, 9997, 2, 9999, false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, 458, 10003, 10002, false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, 11, 11, 764, false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, 14, 13, 13, false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, 2019, 1, 2019, false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, 13, 456, 10, false)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, 64, 67, 120, false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, 12, 14, 12, false)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, 11, 12, 13, false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, 2020, 2020, 2020, false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, 120, 3, 2, false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, 14, 3, 14, false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, 35, 35, 13, false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, 10001, 2021, 136, false)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, 764, 3, 3, false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, 10002, 11, 13, false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, 26.117120159873124, 113.29820827740289, 26.117120159873124, false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, 60, 36, 36, false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, 13, 9, 10, false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, 60, 15, 13, false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, 10000, 14, 14, false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, 1, 9998, 227, false)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, 37, 36, 36, false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, 14, 763, 240, false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, 10002, 763, 2, false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, 15, 495, 1, false)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, 137, 762, 458, false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, 9, 455, 12, false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, 457, 10002, 10000, false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, 456, 12, 11, false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, 66, 455, 2, false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, 10000, 25, 10000, false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, 35, 457, 455, false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, 383, 2022, 495, false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, 225, 2020, 2020, false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, 12, 14, 14, false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, 456, 10003, 10002, false)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, 763, 12, 9, false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, 766, 765, 12, false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, 456, 14, 457, false)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, 12, 12, 13, false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, 8, 11, 8, false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, 762, 763, 67, false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, 1, 240, 1, false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, 11, 2, 37, false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, 60, 11, 3, false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, 15, 226, 15, false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, 456, 10, 456, false)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, 12, 10002, 10001, false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, 764, 3, 764, false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, 763, 66, 457, false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, 10002, 10002, 10001, false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, 13, 26, 26, false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, 10, 13, 2, false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, 12, 10001, 13, false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, 2, 239, 3, false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, 137, 496, 458, false)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, 762, 763, 37, false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, 15, 455, 10001, false)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, 496, 35, 495, false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, 11, 8, 8, false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, 36, 61, 763, false)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, 763, 77, 227, false)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, 241, 112, 12, false)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, 10001, 3, 456, false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, 65, 66, 64, false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, 2, 64, 3, false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, 2020, 457, 2020, false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, 226, 10000, 226, false)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, 10, 8, 8, false)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, 9, 13, 15, false)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, 10001, 2, 10001, false)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, 457, 9, 10, false)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, 15, 13, 15, false)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, 457, 239, 12, false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, 2019, 10001, 10001, false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, 9, 10003, 9, false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, 2020, 458, 10001, false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, 77, 241, 241, false)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, 36, 37, 65, false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, 2020, 15, 10000, false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, 11, 7, 8, false)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, 240, 1, 240, false)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, 2022, 75, 138, false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, 2021, 26, 65, false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, 60, 766, 15, false)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, 14, 239, 12, false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, 137, 10000, 112, false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, 457, 227, 10001, false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, 9999, 495, 9999, false)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, 9, 11, 9, false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, 14, 495, 495, false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, 66, 64, 64, false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, 66, 64, 66, false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, 12, 240, 15, false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, 763, 3, 764, false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, 764, 241, 241, false)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, 110, 10002, 13, false)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, 9999, 10000, 239, false)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, 242, 241, 9, false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, 227, 9, 9, false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, 9998, 25, 495, false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, 10001, 14, 383, false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, 239, 457, 1, false)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, 2021, 2, 2020, false)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, 456, 2, 456, false)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, 111, 1, 60, false)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, 94.82545294464254, 94.82545294464254, 26.117120159873124, false)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, 2, 64, 2, false)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, 111, 226, 225, false)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, 111, 1, 111, false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, 11, 25, 3, false)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, 111, 67, 225, false)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, 13, 242, 3, false)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, 35, 35, 14, false)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, 15, 14, 25, false)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, 13, 120, 120, false)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, 494, 766, 495, false)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, 242, 12, 226, false)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, 9, 2019, 13, false)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, 120.27264036217386, 95.48313167066331, 26.117120159873124, false)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, 24.71115668501026, 93.15108572417166, 93.65019636949225, false)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, 24, 457, 65, false)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, 64, 63, 64, false)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, 1, 15, 228, false)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, 240, 10, 10, false)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, 2, 26, 2, false)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, 242, 226, 226, false)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, 9, 77, 12, false)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, 77, 10002, 8, false)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, 10, 10, 10, false)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, 458, 457, 457, false)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, 495, 9999, 495, false)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, 2022, 9, 138, false)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, 12, 226, 226, false)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, 9997, 1, 9999, false)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, 13, 239, 11, false)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, 458, 27, 2, false)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, 27, 26, 2, false)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, 226, 12, 12, false)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, 7, 1, 137, false)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, 66, 762, 763, false)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, 7, 11, 8, false)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, 1, 15, 15, false)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, 136, 240, 137, false)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, 456, 12, 456, false)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, 111, 77, 77, false)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, 226, 8, 225, false)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, 10000, 120, 226, false)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, 13, 457, 457, false)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, 8, 8, 8, false)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, 762, 494, 763, false)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, 25.16373529161418, 94.48837938393268, 94.48837938393268, false)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, 9997, 9999, 9997, false)
    puts "ok 998 HEP_OK_TOKEN"
    check(999, 455, 3, 2, false)
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, 13, 240, 15, false)
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, 457, 77, 14, false)
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, 2, 9, 2020, false)
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, 59, 12, 8, false)
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, 66, 66, 67, false)
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, 12, 3, 12, false)
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, 9, 239, 12, false)
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, 1, 11, 765, false)
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, 138, 138, 456, false)
    puts "ok 1008 HEP_OK_TOKEN"
  end
end
