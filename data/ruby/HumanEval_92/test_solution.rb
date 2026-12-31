require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, x, y, z, expected)
    got = any_int(x, y, z)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 2, 3, 1, true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 2.5, 2, 3, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 1.5, 5, 3.5, false)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 2, 6, 2, false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 4, 2, 2, true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 2.2, 2.2, 2.2, false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, -4, 6, 2, true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 2, 1, 1, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 3, 4, 7, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 3.0, 4, 7, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, -1, 8, 7, true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, -2, -2, -4, true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 0, 0, 0, true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 1, 1, 1, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, -3, -4, -7, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 50, -20, -30, false)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, -5, 10, -5, false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 7, 1, 8, true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, -2, 5, 7, true)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 4, 5, 9, true)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, -2, -1, -4, false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, -5, 8, 10, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, -2, 1, 7, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, -5, 8, 8, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 7, 11, 11, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 50, -19, -30, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, -3, 8, -3, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, -5, 50, -4, false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 8, 7, 8, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 6, -30, 10, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 6, 10, 6, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 6, 6, 6, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, -3, -4, -6, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 6, 7, 7, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, -3, -4, 9, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, -5, 10, 10, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 5, -4, -7, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 8, 10, 6, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 10, 6, 6, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, -20, -5, 10, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, -1, -4, -7, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 0, 10, 0, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 10, 8, -19, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, -1, -4, -1, false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, -5, 50, 50, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, -20, -4, 10, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 0, 10, -5, false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 6, -6, 6, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 7, 5, 11, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, -4, 49, 50, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, -1, -30, 7, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 8, -30, 8, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 5, -5, -7, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, -2, -1, -31, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, -4, 50, 10, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, -5, -3, -3, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, -1, 9, -5, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, -4, -2, -4, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 50, 50, 10, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 5, -19, 10, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, -2, -30, -30, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, -5, -20, -5, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, -4, -7, 50, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, -5, 4, 4, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, -20, -4, 9, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 11, 11, 10, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, -22, -4, 10, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 50, 50, 11, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, -2, -4, -2, true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 4, 6, -4, false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 50, -30, 49, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 6, 5, -6, false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, -4, 4, 51, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, -4, -4, -6, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 8, -30, -19, false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 5, 51, -3, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 7, 10, -5, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, -5, 6, -4, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, -30, -30, 49, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 50, 11, 11, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 5, -19, 9, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 5, 3, 4, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 9, -5, 10, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, -4, 9, 1, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 7, -5, -5, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 50, 49, 49, false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, -7, -3, -4, true)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, -31, 1, 7, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, -4, 49, -6, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 10, 10, 6, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, -4, 11, -22, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 5, -4, 10, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, -31, 10, 6, false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, -5, 4, -5, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 6, 4, 6, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, -30, 49, 49, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, -1, -31, -1, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 12, -29, 6, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, -7, 50, 11, false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 6, 11, 11, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 1, 0, 1, true)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 5, -3, -20, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 10, -20, -5, false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 5, -4, -8, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, -4, -8, -7, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, -4, -20, 50, false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, -3, 9, -3, false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, -5, -3, 10, false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 3, 6, 3, true)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 7, 12, 12, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, -5, -3, -2, true)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 100, 200, 300, true)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 10, 10, 20, true)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 2, 2, 2, false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 1, 2, 3, true)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, -10, -15, -25, true)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 100000, -50000, 50000, true)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 143.7, -20, -123.7, false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, -999999999, 1000000000, 1, true)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 0, -1, 0, false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 1, 2, 2, false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, -1, 10, 0, false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, -1, 9, 0, false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 100, 9, 298, false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 1000000000, -5, 1000000000, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, -1, 1, -1, false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 10, -10, 20, true)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, -1, 9, -1, false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, -4, 1000000000, -5, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 200, 200, 300, false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, -123.7, -123.7, -123.04588347134523, false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 1, 1, 3, false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, -20, -123.04588347134523, -123.04588347134523, false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 100, 298, 298, false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 1, 300, 2, false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 3, 2, 3, false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, -1, -1, 9, false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, -1, 1, 0, true)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 200, 300, 200, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 298, 100, 300, false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, -5, -3, -5, false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, -122.24385010385771, -123.7, -123.04588347134523, false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 9, 1, 3, false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, -2, -3, -5, true)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 100, 200, -15, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 10, -2, 2, false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 0, 20, -10, false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 2, 0, 2, true)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 3, 3, 2, false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 1, 10, -4, false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 100, 50000, 50000, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 2, 2, 1, false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 1000000000, -5, -5, false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, -1, 11, 0, false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 9, 10, 9, false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, -123.7, -123.7, -123.7, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 20, 200, 300, false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 10, 20, 20, false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 1, 10, 3, false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 10, 9, 298, false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 3, 3, 3, false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, -10, 1, 2, false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, -1, -1, -1, false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 1, 4, 3, true)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 1, 100000, 3, false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, -1, 9, 298, false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, -15, -2, -2, false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, -123.04588347134523, -123.04588347134523, -123.04588347134523, false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, -10, 1, 1, false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, -5, -1, -6, true)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, 1, -4, 100000, false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, 4, -5, 3, false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, 10, 1, 0, false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, -2, -5, -5, false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, 100, -16, 200, false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, 99, 50000, -3, false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, 1, 100, 2, false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, -10, 0, 2, false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, 99, 200, 99, false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, 0, 1, 10, false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, 20, -10, -10, false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, -1, -6, -1, false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, -15, 20, 10, false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, -10, -25, -25, false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, 1, 200, -999999999, false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, 1, 2, 1, true)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, 99999, -50000, 50000, false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, -5, -2, -5, false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, 99, -3, -3, false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, 2, 1, 2, false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, -16, -17, -15, false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, -123.7, -123.04588347134523, -123.7, false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, -26, -25, -26, false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, 10, -2, 20, false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, 0, -2, 0, false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, -122.485440891432, -122.24385010385771, -122.485440891432, false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, 1000000000, 11, 50000, false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, 1, -20, 2, false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, 9, -1, 10, true)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, 100, 99, 99, false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, -1, -3, -3, false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, -3, -3, 298, false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, -20, -123.04588347134523, -122.24385010385771, false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, 2, 0, 50000, false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, 10, 1, -2, false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, 1, -19, -19, false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, 10, 3, 3, false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, -10, -25, 10, false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, 50000, -17, 0, false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, -20, -123.04588347134523, -20, false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, -26, 9, 0, false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, 99, 11, -3, false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, 9, 100000, 1000000000, false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, 3, 4, 4, false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, -3, 3, -3, false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, -3, 4, -3, false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, 1, 300, 3, false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, 98, 98, 99, false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, 20, -11, -9, false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, -1, 11, 99, false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, 100, 1000000000, -5, false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, 3, 200, 300, false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, 9, 2, 3, false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, 1000000000, -50000, -5, false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, -17, -17, -17, false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, 50000, 101, 101, false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, 300, 4, 4, false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, -122.41081028675096, -123.04588347134523, -63.928039388560606, false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, -11, -9, -11, false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, 21, 200, 300, false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, -2, 9, -25, false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, -9, 10, 20, false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, -17, -123.04588347134523, -122.24385010385771, false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, 1000000000, 20, 99, false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, -3, -3, -3, false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, -8, 98, 100000, false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, 9, 1, 9, false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, 99, 200, 98, false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, -16, -25, -16, false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, 0, -11, 0, false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, 1000000000, -50000, -4, false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, 21, 99, 99, false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, -2, 1000000000, -5, false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, -1, 9, 300, false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, 9, 10, -1, true)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, -1, -15, 298, false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, 200, 300, 300, false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, -3, -5, -6, false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, -4, 0, -1, false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, -26, -50000, -5, false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, 9, 10, -5, false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, 50000, 9, 50000, false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, -6, -6, -6, false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, 99, 199, 98, false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, -2, 8, 9, false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, 1, 20, 11, false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, 143.7, 143.7, 143.7, false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, -1, 3, 298, false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, -16, -2, -5, false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, -1, 0, 9, false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, 3, 2, 4, false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, 21, 9, 9, false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, -18, -17, 11, false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, 20, -18, -18, false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, 10, -17, 298, false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, 10, -4, -2, false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, 3, 1, 3, false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, 3, 4, 3, false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, 199, -50000, 50000, false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, 1, 3, 1, false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, 9, 100000, 0, false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, -16, -17, -17, false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, 100, 200, 21, false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, 19, 20, 20, false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, 2, 1, -19, false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, 100, -15, -25, false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, -26, 9, -26, false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, -123.04588347134523, -63.928039388560606, -122.485440891432, false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, 100000, -50000, 99, false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, -123.7, -123.04588347134523, -122.485440891432, false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, -5, -123.04588347134523, -122.24385010385771, false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, 10, -10, 1000000000, false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, 1000000000, -4, -50000, false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, -4, 101, 101, false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, -18, 11, -18, false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, 200, 9, -1, false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, -10, 2, 1, false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, -123.7, -123.79139763762555, -123.7, false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, -15, -3, 1, false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, -2, 1000000000, -50000, false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, -4, -5, -1, true)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, 9, 98, 10, false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, -16, -25, -25, false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, -15, 1, 2, false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, 20, 2, 1, false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, 11, 298, 298, false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, 1, -4, 3, false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, 100, -26, 300, false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, -1, 100, 1, false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, -122.24385010385771, -123.7, -85.81130743495204, false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, 1, -9, -9, false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, -3, -50000, -3, false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, -1, 0, 0, false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, -50000, -50000, -50000, false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, 12, -8, -18, false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, -4, 99999, -3, false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, -26, -25, -25, false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, 98, 4, -3, false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, 101, 200, 21, false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, -5, -123.80980628085806, -122.24385010385771, false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, 100, -16, 100, false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, -10, -1, 2, false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, -4, 0, 0, false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, 101, 9, -2, false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, -25, 100, 2, false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, 1000000000, 11, 11, false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, -8, -25, -25, false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, -26, -25, 8, false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, -10, 50000, 10, false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, -26, -25, -27, false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, 143.7, -20, -123.80980628085806, false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, 21, 0, 2, false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, -1, 298, -1, false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, 101, 3, 2, false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, 100, -5, 100, false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, -5, -5, -5, false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, 99, -25, 99, false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, -10, 3, -1, false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, 19, 297, 298, false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, 9, 1, 2, false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, -2, -3, -50000, false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, -18, -16, 11, false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, 0, -2, -1, false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, 2, 1, 3, true)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, 143.7, -20, -123.79139763762555, false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, 0, 1, 1, true)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, 99999, 9, 99, false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, 3, 4, 5, false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, 0, 1, -15, false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, -50000, 50000, 199, false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, -50000, -3, -50000, false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, -15, -25, -25, false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, -85.81130743495204, -123.80980628085806, -123.04588347134523, false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, 99999, 98, -17, false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, -1, 10, -1, false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, 1000000000, -999999999, -3, false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, 8, 99, 8, false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, 1, -10, -20, false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, 21, 2, -17, false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, 297, 99, 1, false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, 100, 2, 2, false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, 50000, 10, 50000, false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, 0, 0, -27, false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, 1, 3, 0, false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, -26, -10, -26, false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, -17, -18, -17, false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, -9, 3, 99999, false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, 8, 8, 2, false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, 2, 0, -3, false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, 10, 20, 10, true)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, -26, -26, -26, false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, -11, -16, -14, false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, 49999, -3, -3, false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, 101, 10, -2, false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, 1, 19, 2, false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, 9, -2, 20, false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, -20, -123.7, -20, false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, -20, -20, -20, false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, 1, -16, 1, false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, -26.09071999120809, 65.58608597419911, -43.14648859197439, false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, 2, -17, 2, false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, 98, 98, 98, false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, -18, -50000, -5, false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, 5, -17, -3, false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, 199, 2, 10, false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, -2, 1000000000, -1, false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, 100, -21, -20, false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, -9, 3, 1, false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, 20, -11, -11, false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, -85.81130743495204, -123.80980628085806, -63.928039388560606, false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, -1, 10, -21, false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, -5, -19, -5, false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, 4, -6, 4, false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, -85.81130743495204, -123.04588347134523, -123.04588347134523, false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, 50000, -17, -17, false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, -1, 0, 98, false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, -1, -20, -1, false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, -11, -9, -12, false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, 299, 9, 298, false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, -19, -14, -16, false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, -11, 11, 99, false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, -4, -9, -4, false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, -15, 20, 11, false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, 9, -2, 99999, false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, -19, -123.04588347134523, -20, false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, 300, 11, 4, false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, 5, -26, -1, false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, -26.09071999120809, -123.7, -123.04588347134523, false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, -17, 1, 1, false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, 10, 11, 10, false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, 99, -4, 298, false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, -4, -5, 1000000000, false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, -50000, 100000, -50000, false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, -1, -20, -2, false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, -2, -1, -2, false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, 143.7, 65.58608597419911, -20, false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, -26, -10, -10, false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, -16, 1, -16, false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, -3, -21, 100, false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, -2, 8, -2, false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, 1, 19, 0, false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, 19, 298, -8, false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, 9, -8, 10, false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, -16, 1, -18, false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, 1, -17, 1, false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, -10, 2, 100000, false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, 8, 8, 8, false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, 199, 200, 301, false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, -2, 9, 20, false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, 1, 2, 0, false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, -17, -25, -25, false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, 9, 2, 2, false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, 99, -3, 9, false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, 19, 2, 9, false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, -10, -9, -10, false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, 19, 1000000000, -17, false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, -2, -1, 297, false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, 1000000000, -6, -18, false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, 19, 101, 2, false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, -18, -14, -16, false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, 99999, 200, 21, false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, -2, -4, 2, true)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, 19, 18, 0, false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, -8, -5, -1, false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, 2, 20, 19, false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, -8, -6, 0, false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, 200, -27, 200, false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, -50000, -19, -19, false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, -121.05003417314278, -123.7, -122.24385010385771, false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, 20, -11, -2, false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, -3, 0, 0, false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, -9, 50000, 1, false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, -4, 11, 11, false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, 6, 3, 5, false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, 9, 0, 0, false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, 18, 10, 1, false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, -50000, -7, -8, false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, 1, -15, -5, false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, 8, 20, 10, false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, -3, 1, 0, false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, -18, -17, 12, false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, 1, 0, -3, false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, 98, 2, 2, false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, 1, 1, -11, false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, -21, 10, -24, false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, -63.92630339077474, -123.7, -123.7, false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, -11, -1, -1, false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, -17, -17, 50000, false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, 100, 1, 2, false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, 1, -15, 2, false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, -23, 3, -24, false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, 0, 50000, 0, false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, 300, 2, 300, false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, 100, -26, 301, false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, 98, 97, 99, false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, 1, -15, -4, false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, -4, -4, -4, false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, -23, 3, 4, false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, -26, -6, -6, false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, 0, -12, 0, false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, 97, 1, 1, false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, -3, 99, -5, false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, 10, -10, -10, false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, 10, 10, -5, false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, -122.52113657785281, -123.7, -123.7, false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, 100000, 9, -50000, false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, -2, -3, -2, false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, -26, -3, -26, false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, -999999999, -1, 0, false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, -26, -18, -26, false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, 21, 50000, -9, false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, 2, 9, 9, false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, 9, -1, -1, false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, -12, -3, 2, false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, -7, -25, -25, false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, 9, 3, 9, false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, 299, 9, 2, false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, -26, -7, -6, false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, -21, 0, 1, false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, 297, 9, 297, false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, 1, -19, 1, false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, 0, -7, 1, false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, -1, 10, 298, false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, -3, -1, -6, false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, 10, 0, 10, true)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, 50000, 9, 50001, false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, 19, -17, 1000000000, false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, 20, -11, 20, false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, 9, -21, 20, false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, -11, 9, 3, false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, 99, 50000, 50001, false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, -2, 1, -16, false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, 9, -11, -21, false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, 4, 100, -26, false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, -3, 0, -9, false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, -26, -2, 0, false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, -23, 199, 301, false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, -123.80980628085806, -63.928039388560606, -63.928039388560606, false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, -7, -11, -11, false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, 98, 199, 98, false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, -133.05801264464378, -158.77390086318815, -123.7, false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, 11, -4, -2, false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, -1, 10, -20, false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, -17, 8, -2, false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, 1, -999999999, -19, false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, -11, -10, -11, false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, 9, 8, 300, false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, 9, 2, 99, false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, -26, -19, -20, false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, -123.15481051647677, -125.39787417952873, -122.485440891432, false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, -3, 50000, 50000, false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, 100, -5, 99, false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, 1000000000, -10, -9, false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, 9, 299, 298, false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, 13, -4, -8, false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, 1, 301, 300, true)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, 9, 0, 10, false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, 100, -8, 100, false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, 4, -4, -2, false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, 100, -25, 100, false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, -19, -19, -19, false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, 2, 4, 3, false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, -17, -25, -20, false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, 99, -10, 1000000000, false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, -1, 97, -1, false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, -9, 50001, 20, false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, -5, -123.04588347134523, 143.7, false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, -12, 20, 20, false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, -3, 9, 9, false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, -25, 100000, -25, false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, -4, -1, -1, false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, 199, 3, 9, false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, 2, 199, 2, false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, 97, -2, -1, false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, 3, 4, 18, false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, -25, 300, -25, false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, 1000000000, -50000, 1000000000, false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, 9, 9, 20, false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, 99999, 0, 12, false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, -19, -123.04588347134523, -19, false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, -1, -999999999, -3, false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, 1, 3, -12, false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, 4, 2, 3, false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, 4, 4, 2, false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, -2, -999999999, -2, false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, -16, -18, 8, false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, 297, 3, 3, false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, 20, -12, -2, false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, 3, 2, 2, false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, 200, 8, 10, false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, -24, 97, 99, false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, -5, -1, -1, false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, -15, -2, 1, false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, -5, 1000000000, 1000000000, false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, 10, -2, 298, false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, 3, 0, -17, false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, 201, 8, 10, false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, 19, 1000000000, 19, false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, -1, -1, 6, false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, 9, 100000, 1, false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, 13, -2, -4, false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, 11, -1, -1, false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, 50000, 100000, 50000, true)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, 100, 9, 296, false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, 1000000000, 301, 99, false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, 4, 4, 5, false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, -10, 98, 10, false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, 0, 2, 0, false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, -23, 301, 301, false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, 0, 297, -1, false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, 4, 3, 4, false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, -20, -85.81130743495204, -20, false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, -10, -2, -9, false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, -5, -2, -3, true)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, -7, 101, -5, false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, 100000, -50000, 49999, false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, 49999, 49998, 100000, false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, 1, 302, 300, false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, 1000000000, 99, 1000000000, false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, -18, 299, 50000, false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, -1, -1, 0, true)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, -25, 98, 98, false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, -49999, 100000, -49999, false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, -85.81130743495204, -73.00304039697114, -123.7, false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, 300, 1000000000, -17, false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, -123.7, -123.7, 65.58608597419911, false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, -25, -26, -26, false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, -25, -27, -25, false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, 4, -1, -10, false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, -1, -6, -2, false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, 99, -24, 99, false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, 20, -15, -24, false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, -26, 199, -27, false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, -2, -5, 50001, false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, 3, -3, 3, false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, -123.04588347134523, -122.24385010385771, -123.04588347134523, false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, -21, 9, -1, false)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, 0, 1, 0, false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, 1000000000, -18, -18, false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, 301, 300, 301, false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, -27, -25, -25, false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, -2, -5, 50002, false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, 99, 9, 9, false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, -17, -16, 9, false)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, 50001, 50000, 50000, false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, 0, 5, 5, true)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, 5, 0, 5, true)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, 5, 5, 0, true)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, 1, 2, -3, false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, 1.5, 2.5, 3, false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, 1.234567891, 2.345678912, 3.456789123, false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, 9999999999, 9999999999, 19999999998, true)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, 2147483647, -2147483648, 0, false)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, -9223372036854775808, 0, 9223372036854775807, false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, 2, -5, 2, false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, -25, 100, 50000, false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, 2, 50000, -4, false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, -10, 1000000000, -25, false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, -10, 1000000001, 1000000000, false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, 1000000001, 1000000001, 1000000001, false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, -3, -5, -3, false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, 0, 1, 300, false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, -25, 1, 50000, false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, 11, 10, 20, false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, 11, -5, 2, false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, 1000000001, -5, 2, false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, -50000, 99, 2, false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, 1000000000, -50000, -25, false)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, 1000000001, 1000000000, -25, false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, -2, -5, -3, true)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, 100000, 1000000001, 1000000001, false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, 2, 0, 1000000001, false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, 20, 20, 20, false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, 1000000000, 1000000000, -25, false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, -5, -4, -5, false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, -5, -4, -2, false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, 1000000000, 1000000000, 1000000000, false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, -4, -4, -5, false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, 11, -4, 2, false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, 20, 10, 20, false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, -999999999, 1, 1, false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, 1000000001, 1000000001, 1000000000, false)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, 1000000000, 3, 3, false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, -4, 0, 1000000001, false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, -10, -25, 200, false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, 1000000000, 2, 3, false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, 1000000001, -5, 1000000001, false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, -5, -4, -3, false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, -4, -5, -3, false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, 1000000000, 1000000000, -4, false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, -10, -15, 11, false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, -4, 2, 2, false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, 11, 11, -6, false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, 1000000000, 300, -25, false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, 50000, 1000000000, 50000, false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, 100, 50000, 100, false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, 11, 20, 10, false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, 2, 1000000000, 1000000001, false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, 0, 1000000001, 1000000001, true)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, 101, 200, -6, false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, -25, 100, -2, false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, 19, 10, -6, false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, -25, 200, 200, false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, 20, 100, 20, false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, 1000000000, -2, 200, false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, 1, 1000000000, 1000000000, false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, 2, 1, 1000000001, false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, -6, 50000, 1, false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, 1000000000, 0, 1000000000, true)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, 1, 301, 301, false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, 1000000000, 1000000000, 200, false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, 1, 300, 301, true)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, -4, -2, 200, false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, -4, 200, 200, false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, 20, 100, -15, false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, 2, 1000000002, 2, false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, 300, 0, 3, false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, 50000, 300, 50000, false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, -25, 1, 1, false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, 1000000000, -25, -25, false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, -4, -5, -5, false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, -5, -4, -4, false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, 10, -6, 19, false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, 143.7, -50000, 143.7, false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, 100000, 50001, 10, false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, 300, 10, 10, false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, 1000000000, 50000, 1, false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, 11, 2, 11, false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, -20, -2, -25, false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, 2, 100000, -3, false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, 1000000000, -25, 1000000000, false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, 136.0442877868332, -20, -123.7, false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, 11, 10, 300, false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, -2, 1, 0, false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, 100000, -3, 100000, false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, 1000000001, 101, 1000000001, false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, 0, 0, 1000000000, false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, 11, -2, -21, false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, 0, 0, -6, false)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, 100, -24, 100, false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, 200, 200, 200, false)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, 0, 1000000001, 0, false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, 19, 10, 20, false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, 100000, 20, 100000, false)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, 19, 20, 100, false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, -3, -1, 101, false)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, -999999999, 20, 100, false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, 1000000001, 1000000000, 1000000000, false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, -3, -5, -4, false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, 2, -10, -6, false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, 200, 200, -4, false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, 50000, 301, 50000, false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, -5, 20, -2, false)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, 1000000000, -2, 201, false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, 50001, 0, 1000000001, false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, 1000000000, -4, 3, false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, 300, 0, 300, true)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, 200, 200, -24, false)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, 1000000001, 200, 0, false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, 20, 21, 20, false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, -123.7, -20, -123.7, false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, 10, -6, 50001, false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, 11, 2, -4, false)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, 11, -4, 10, false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, -1, 21, 20, true)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, 22, 20, 100, false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, 10, 19, 19, false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, -50000, 2, 2, false)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, -25, -25, -25, false)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, -49999, -50000, 2, false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, -3, 1, 1, false)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, 3, 2, 1, true)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, -24, 100, 100000, false)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, 200, 199, 199, false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, 50001, 1000000001, 1000000001, false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, 2, 3, 2, false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, 50001, 1, 2, false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, -1, 0, -1, true)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, -24, -4, -5, false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, 1000000000, -25, -3, false)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, 200, 198, 199, false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, 20, 100, -1, false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, 10, 1000000002, 10, false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, 1000000001, 300, -4, false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, -25, 100, -1, false)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, 200, 101, -3, false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, 101, 200, 300, false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, -4, 199, -6, false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, 1000000000, 50000, 1000000000, false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, -5, -15, -15, false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, 1000000001, 19, 1000000001, false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, -10, -2, -3, false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, 1000000001, -5, 1000000000, false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, 143.7, 151.59643597863078, 136.0442877868332, false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, 11, 10, 10, false)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, 50001, 99, -6, false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, -999999999, 1000000000, -999999999, false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, -49999, -4, -5, false)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, 10, -7, -6, false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, 19, -6, 19, false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, -2, -4, -3, false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, 21, 21, 20, false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, 10, 20, 200, false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, 200, 200, -20, false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, 1000000000, 0, 0, false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, 11, -1, -21, false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, -20, 136.0442877868332, 136.0442877868332, false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, 201, 50001, 300, false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, 0, 0, 300, false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, 1000000001, 0, -5, false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, 1000000000, -21, -2, false)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, -49999, -5, 2, false)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, 143.7, 100000, 151.59643597863078, false)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, -15, -15, -15, false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, 201, -1, -1, false)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, 143.7, -123.7, -123.7, false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, 101, 198, -49999, false)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, 1000000000, -20, -25, false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, 3, 11, -6, false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, -49999, -6, 2, false)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, 1, 1000000000, 1000000001, true)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, 2, 20, 2, false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, 1000000000, 999999999, 1000000000, false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, -6, -5, -5, false)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, 1000000001, 3, 1000000000, false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, -49999, 22, 2, false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, -4, -4, 198, false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, 11, -15, 10, false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, -2, 200, -2, false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, 3, 2, 1000000000, false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, -25, -7, 200, false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, 1, 0, 300, false)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, 11, -2, 11, false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, 100000, -2, 1000000001, false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, 50001, 10, 11, false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, 1000000000, 50001, 1000000001, false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, 100, 50001, 1000000001, false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, 10, 22, -7, false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, 19, 10, -50000, false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, 20, 19, 20, false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, 10, 20, -21, false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, 1000000002, 1000000001, 0, false)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, -6, 50001, 50001, false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, 50000, -7, 50000, false)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, 1000000002, -4, 1000000002, false)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, 201, 50000, 201, false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, 1000000000, 200, 200, false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, -5, 20, -5, false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, 11, -7, -6, false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, 20, 1, 19, true)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, 20, -24, -7, false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, -14, -15, -15, false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, 1000000000, 1, 0, false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, -5, 99999, -3, false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, 2, -6, -6, false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, 19, -50000, 1000000002, false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, 10, 100, -1, false)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, 1000000002, 101, 1000000001, false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, -27, 201, -4, false)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, 300, 100000, 10, false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, -9, -25, -9, false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, -5, -5, -3, false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, 1, 1000000001, 1, false)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, -4, -5, 2, false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, -3, 10, -4, false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, -20, -3, 0, false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, 1, -10, -6, false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, 151.59643597863078, -124.59665163665338, -20, false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, 20, -2, -2, false)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, 11, -49999, -4, false)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, 1000000000, -3, -2, false)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, 201, 300, -3, false)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, -4, -5, 198, false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, -2, 0, -1, false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, 10, 10, 300, false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, 2, 21, 2, false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, 1, 0, -25, false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, -6, -7, -6, false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, 10, -7, 10, false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, 100000, 50000, -14, false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, 1000000001, -15, -5, false)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, -10, -2, -2, false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, -3, -2, 101, false)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, 1000000000, -20, 198, false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, 50000, 301, -21, false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, 300, 300, -2, false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, -50000, 19, -15, false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, 50000, 99, 2, false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, 100, -2, 100, false)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, -49999, 99, -50000, false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, -24, -14, 300, false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, -9, 200, 0, false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, -6, 50000, 50001, false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, 0, 21, 20, false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, -6, 20, 0, false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, 50001, 1000000002, 1000000001, false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, 1000000001, 1, 0, false)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, -4, 21, -5, false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, 10, -7, -7, false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, -3, -6, -5, false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, -15, -5, 10, true)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, -4, 20, -4, false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, 100000, 100, -15, false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, -6, 50001, 50002, false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, 1000000000, 300, -26, false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, -25, 1000000000, 1000000000, false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, -5, 10, -15, true)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, -20, -7, 200, false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, 20, -6, 20, false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, -21, -5, -2, false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, 20, 100000, 19, false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, 2, 2, 3, false)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, 1000000001, 10, -6, false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, 999999998, 2, 1000000002, false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, 9, 10, 10, false)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, -49999, 21, 2, false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, 1000000001, 1000000002, 1000000001, false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, 11, -3, 10, false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, 20, 19, -7, false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, 50002, -4, -3, false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, 300, 100000, 300, false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, 99, -24, -7, false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, 20, -6, 21, false)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, -24, 21, 100, false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, 100, 300, -3, false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, 201, 201, 300, false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, -3, -20, -20, false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, -50000, -21, -3, false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, 3, 2, 0, false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, 1000000000, 50001, 50002, false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, 101, 200, 100, false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, 201, 100, 201, false)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, -1, 0, -7, false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, 10, 300, 10, false)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, 9, 999999998, -5, false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, -5, -6, -4, false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, 999999998, -2, 200, false)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, 1, 1, -25, false)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, 1, 1, 2, true)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, -4, -3, -4, false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, -27, 1000000001, 0, false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, 1000000002, 19, 1000000002, false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, 11, 11, 11, false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, 1000000002, 1000000001, 19, false)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, -1, 200, -7, false)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, 100, 11, 3, false)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, -14, 999999998, 200, false)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, -49999, -50000, 0, false)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, 50002, 21, -3, false)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, 1000000003, 200, 1000000001, false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, 1000000002, 0, 1000000001, false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, 1, 11, 11, false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, -3, 200, -3, false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, 21, 20, -2, false)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, 0, 300, 301, false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, -24, 2, 2, false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, 143.7, -49999, 143.7, false)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, 19, 100, 100, false)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, 1000000001, 201, -6, false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, 199, -7, -6, false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, -5, 2, -4, false)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, -25, -6, 1, false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, -7, 199, 199, false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, -2, 0, 0, false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, -15, -5, -5, false)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, 143.7, 143.08000353404876, 143.08000353404876, false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, 2, -6, -20, false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, 1000000003, 1000000001, 19, false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, 1, -15, 300, false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, -6, 1000000001, -6, false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, 50001, 50001, 1000000000, false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, 11, 199, 19, false)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, 9, 1000000001, 0, false)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, -2, -1, 1, true)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, 19, 999999998, 200, false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, 300, 50000, 300, false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, 50000, -8, 50000, false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, -14, -4, -5, false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, 20, -2, 20, false)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, 1000000001, -1, 1, false)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, -5, 99999, 100000, false)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, -49999, -49999, -49999, false)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, -2, -25, 50000, false)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, 1, 0, -24, false)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, -50000, 1000000000, -25, false)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, 3, 1000000000, 3, false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, -1, 99, -1, false)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, -4, 21, -4, false)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, 109.64177492880286, 151.59643597863078, 136.0442877868332, false)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, -49999, 10, 10, false)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, -15, 100, -24, false)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, 100, -24, 99, false)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, -14, 50002, -1, false)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, 10, 100, -16, false)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, -24, 11, 2, false)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, -25, 300, 50000, false)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, -21, -20, -9, false)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, 19, 19, 19, false)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, -999999999, 21, 50000, false)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, 1000000000, 200, 199, false)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, 1000000000, 999999999, 1000000001, false)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, 50000, 50000, 50000, false)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, -8, 200, 0, false)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, 1000000001, 2, 3, false)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, 100000, 0, 50000, false)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, 1, 300, 1, false)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, -3, 1, 50001, false)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, 11, 20, 2, false)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, 10, 10, 10, false)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, -3, 11, -5, false)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, 101, -14, 101, false)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, 9, 21, 20, false)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, 1000000001, 50000, 1000000000, false)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, 299, -8, 301, false)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, -2, -25, 50001, false)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, -5, -6, 2, false)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, 1, 2, -4, false)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, -25, 3, 2, false)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, 50000, 2, 2, false)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, -21, 1000000000, 3, false)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, 19, 3, 21, false)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, 201, 201, 201, false)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, -5, -20, -6, false)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, 20, 0, -1, false)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, -4, -1, 100000, false)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, -24, -50000, -5, false)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, 0, -25, 1000000001, false)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, -9, -24, 100, false)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, 0, 0, 198, false)
    puts "ok 998 HEP_OK_TOKEN"
    check(999, -9, 100, -9, false)
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, 301, 50001, 50002, false)
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, 11, -20, 2, false)
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, 101, 101, 101, false)
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, 1000000001, 2, 2, false)
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, -8, 1000000002, 1000000001, false)
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, -999999999, -25, -10, false)
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, 19, 301, -14, false)
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, 101, 300, -15, false)
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, -7, -5, -5, false)
    puts "ok 1008 HEP_OK_TOKEN"
    check(1009, -10, 100, -2, false)
    puts "ok 1009 HEP_OK_TOKEN"
  end
end
