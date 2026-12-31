require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, side_a, side_b, side_c, expected)
      got = triangle_area(side_a, side_b, side_c)
      if expected.is_a?(Float)
        ok = (got.is_a?(Integer) || got.is_a?(Float)) &&
             (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
        assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
      else
        assert_equal(expected, got, "case #{c}:")
      end
    end

  def test_0000
    check(0, 3, 4, 5, 6.0)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 1, 2, 10, -1)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 4, 8, 5, 8.18)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 2, 2, 2, 1.73)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 1, 2, 3, -1)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 10, 5, 7, 16.25)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 2, 6, 3, -1)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 1, 1, 1, 0.43)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 2, 2, 10, -1)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 8, 9, 15, 29.93)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 10, 12, 15, 59.81)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 7, 7, 10, 24.49)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 3.6, 4.8, 6.1, 8.63)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 8, 15, 17, 60.0)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 6, 8, 10, 24.0)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 5, 5, 8, 12.0)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 9, 12, 15, 54.0)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 7, 24, 25, 84.0)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 2, 3, 4, 2.9)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 24, 23, 25, 248.55)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 7, 7, 7, 21.22)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 3, 5, 4, 6.0)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 24, 24, 25, 256.1)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 9, 11, 15, 49.16)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 6, 8, 4, 11.62)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 3, 23, 25, 26.78)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 2, 5, 4, 3.8)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 8, 9, 17, -1)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 3, 2, 3, 2.83)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 2, 9, 2, -1)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 5, 8, 8, 19.0)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 8, 15, 2, -1)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 10, 12, 3, 12.18)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 6, 17, 4, -1)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 7, 7, 11, 23.82)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 10, 8, 7, 27.81)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 9, 17, 17, 73.77)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 3, 3, 4, 4.47)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 24, 7, 5, -1)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 7, 23, 17, 35.5)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 6, 5, 10, 11.4)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 3, 22, 25, -1)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 22, 25, 25, 246.95)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 23, 17, 17, 143.98)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 6, 23, 10, -1)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 22, 25, 22, 226.3)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 8, 14, 2, -1)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 6, 24, 23, 68.95)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 4.8, 7.091641840978975, 6.1, 14.43)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 7, 11, 17, 24.44)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 12, 18, 8, 38.25)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 3, 4, 4, 5.56)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 12, 18, 3, -1)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 2, 17, 10, -1)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 24, 7, 6, -1)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 4, 10, 4, -1)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 6, 8, 6, 17.89)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 15, 7, 17, 52.37)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 2, 3, 3, 2.83)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 10, 7, 7, 24.49)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 8, 15, 4, -1)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 24, 25, 24, 256.1)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 2, 4, 7, -1)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 25, 25, 25, 270.63)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 7, 11, 16, 31.94)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 6, 5, 6, 13.64)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 5, 9, 6, 14.14)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 2, 2, 3, 1.98)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 4, 3, 23, -1)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 9, 8, 7, 26.83)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 16, 25, 22, 173.64)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 2, 1, 2, 0.97)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 3, 3, 3, 3.9)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 6, 23, 6, -1)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 1, 17, 4, -1)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 12, 13, 18, 77.95)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 18, 17, 17, 129.8)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 8, 9, 1, -1)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 8, 18, 1, -1)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 13, 9, 12, 52.15)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 7, 15, 15, 51.05)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 10, 8, 8, 31.22)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 9, 15, 15, 64.39)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 12, 8, 15, 47.81)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 10, 5, 5, -1)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 11, 18, 8, 26.99)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 12, 18, 17, 98.29)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 7, 15, 8, -1)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 4.8, 4.8, 4.8, 9.98)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 7, 17, 17, 58.23)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 9, 2, 3, -1)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 1, 1, 1, 0.43)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 8, 17, 8, -1)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 6, 17, 22, 31.95)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 9, 1, 7, -1)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 9, 8, 10, 34.2)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 6, 5, 5, 12.0)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 4, 15, 2, -1)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 25, 11, 15, 44.06)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 15, 1, 15, 7.5)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 5, 5, 10, -1)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 16, 1, 15, -1)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 6, 13, 6, -1)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 5, 5, 5, 10.83)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 3.6, 4.8, 3.961122069986524, 6.99)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 3.961122069986524, 4.8, 4.8, 8.66)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 16, 14, 18, 107.33)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 1, 4, 11, -1)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 15, 2, 15, 14.97)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 1, 1, 3, -1)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 3, 4, 7, -1)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 2, 2, 5, -1)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 1.5, 2.5, 3.5, 1.62)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 10000, 10000, 10000, 43301270.19)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 3, 3, 6, -1)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 10, 10, 20, -1)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 1.5, 2.4, 3.7, 1.11)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 2, 2, 4, -1)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 3, 4, 12, -1)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 1.5, 2.4, 2.4, 1.71)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 1, 20, 20, 10.0)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 1.5, 2.4, 1.5, 1.08)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 6, 10, 20, -1)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 1, 1, 4, -1)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 1.5, 2.243582514020111, 1.5, 1.12)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 1.5, 3.7, 2.4, 1.11)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 2.243582514020111, 3.5, 2.243582514020111, 2.46)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 3, 4, 3, 4.47)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 1.5, 2.5, 2.4, 1.75)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 12, 10, 20, 45.6)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 1.3641985205078329, 1.5, 1.3641985205078329, 0.85)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 10, 6, 20, -1)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 1.642992027072514, 2.4, 2.4, 1.85)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 3, 5, 6, 7.48)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 1.642992027072514, 2.5, 3.5, 1.88)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 12, 1, 3, -1)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 1, 2, 6, -1)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 1.5, 1.5, 1.5, 0.97)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 6, 10, 10, 28.62)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 12, 1, 1, -1)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 2.4, 1.4196153211881317, 2.4, 1.63)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 2.5, 4.195352879634535, 2.5, 2.85)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 10000, 11, 12, -1)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 5, 4, 6, 9.92)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 1, 10, 20, -1)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 4, 3, 10, -1)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 10, 6, 19, -1)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 4, 20, 4, -1)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 3, 5, 10000, -1)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 6, 10, 6, 16.58)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 1.5, 4.0558686746888934, 2.4, -1)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 12, 10, 7, 34.98)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 5, 12, 5, -1)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 4, 4, 20, -1)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 1.5, 3.7, 1.6354243288923729, -1)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 4, 1, 4, 1.98)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 12, 3, 1, -1)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 1, 5, 1, -1)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 20, 19, 6, 57.0)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 1.5, 2.1563641569599024, 4.0558686746888934, -1)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 2, 4, 2, -1)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, 3, 10000, 7, -1)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, 4, 12, 4, -1)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 7, 3, 6, 8.94)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 1.5, 1.642992027072514, 1.5, 1.03)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, 2.1563641569599024, 1.4196153211881317, 2.4, 1.51)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, 12, 10, 1, -1)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, 11, 6, 19, -1)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, 9, 6, 20, -1)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, 12, 12, 3, 17.86)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, 6, 4, 6, 11.31)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, 1.642992027072514, 3.4498437377515523, 3.5, 2.77)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, 6, 20, 20, 59.32)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, 19, 12, 10, 52.39)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, 5, 4, 4, 7.81)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, 4, 10, 6, -1)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, 6, 10, 21, -1)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, 1, 21, 1, -1)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, 1.5, 1.6608803064021642, 3.7, -1)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, 1.5, 4.0558686746888934, 2.1678576332328428, -1)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, 5, 11, 12, 27.5)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, 10000, 11, 20, -1)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, 12, 3, 3, -1)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, 2.262075142531277, 2.1678576332328428, 1.3641985205078329, 1.43)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, 4, 7, 4, 6.78)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, 3, 12, 6, -1)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, 6, 3, 3, -1)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, 1.5, 3.7, 2.148304047537571, -1)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, 4.0558686746888934, 2.4, 4.0558686746888934, 4.65)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, 1.4196153211881317, 2.4, 2.4, 1.63)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, 1.6354243288923729, 2.1563641569599024, 2.560595193053081, 1.75)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, 1.5, 1.642992027072514, 2.1678576332328428, 1.23)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, 10000, 10, 20, -1)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, 6, 11, 12, 32.84)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, 1, 2, 4, -1)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, 2.33812767354038, 0.7033385138748636, 2.4, 0.82)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, 1.5, 1.1510404896538393, 2.243582514020111, 0.78)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, 12, 1, 2, -1)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, 1.5, 2.5, 1.5, 1.04)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, 0.8437220480478858, 4.157230829281458, 2.4, -1)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, 11, 3, 11, 16.35)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, 21, 19, 6, 55.93)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, 1.5, 2.4430443203125956, 2.0977671953307357, 1.56)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, 1.4196153211881317, 1.4196153211881317, 1.4196153211881317, 0.87)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, 6, 4, 9, 9.56)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, 20, 4, 8, -1)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, 21, 5, 10, -1)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, 13, 11, 12, 61.48)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, 18, 6, 21, 50.06)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, 5, 10000, 10000, 25000.0)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, 2, 3, 11, -1)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, 2, 4, 4, 3.87)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, 0.9326237111951746, 2.4, 2.4, 1.1)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, 6, 13, 3, -1)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, 2.262075142531277, 2.1678576332328428, 0.6542952965279305, 0.71)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, 5, 12, 12, 29.34)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, 2.084281061132473, 2.5, 0.9326237111951746, 0.94)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, 17, 6, 21, 41.95)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, 2, 3, 18, -1)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, 2, 1, 4, -1)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, 2.5, 3.4498437377515523, 3.7, 4.17)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, 1.3641985205078329, 2.243582514020111, 1.5, 1.0)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, 4.157230829281458, 4.0558686746888934, 2.4, 4.71)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, 1, 5, 20, -1)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, 20, 20, 6, 59.32)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, 2.4430443203125956, 2.4, 1.9698229422274585, 2.18)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, 10, 20, 18, 89.8)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, 3, 6, 6, 8.71)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, 10, 13, 17, 64.81)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, 12, 13, 6, 35.89)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, 0.622155751870696, 2.084281061132473, 2.5, 0.53)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, 10, 1, 9, -1)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, 10, 6, 10, 28.62)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, 21, 10, 10, -1)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, 11, 3, 4, -1)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, 9, 13, 19, 51.5)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, 1.200314718419552, 1.1926090998134464, 2.7631966786277014, -1)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, 10000, 20, 6, -1)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, 2.243582514020111, 1.5, 1.5, 1.12)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, 3, 10000, 6, -1)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, 10, 3, 2, -1)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, 2.5, 4.442719755691903, 3.7, 4.62)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, 6, 11, 21, -1)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, 12, 3, 8, -1)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, 6, 13, 2, -1)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, 2.5, 4.195352879634535, 2.243582514020111, 2.32)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, 1.3641985205078329, 2.243582514020111, 1.267558555857357, 0.77)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, 2.262075142531277, 2.1678576332328428, 2.262075142531277, 2.15)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, 6, 10000, 6, -1)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, 18, 20, 21, 165.51)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, 12, 4, 6, -1)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, 13, 20, 20, 122.94)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, 11, 4, 4, -1)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, 12, 3, 17, -1)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, 9999, 10000, 7, 34639.28)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, 3.9329677858307948, 2.128791392500959, 1.267558555857357, -1)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, 4.0558686746888934, 0.7033385138748636, 0.7033385138748636, -1)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, 2.4, 2.4, 2.4, 2.49)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, 3, 7, 7, 10.26)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, 21, 3, 10, -1)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, 12, 6, 6, -1)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, 19, 1, 4, -1)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, 10000, 10000, 10001, 43304156.7)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, 7, 6, 5, 14.7)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, 1.8341166265297297, 1.5, 1.5, 1.09)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, 4.0558686746888934, 1.8223871525574837, 4.0558686746888934, 3.6)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, 2.3974882322548865, 2.4, 1.9698229422274585, 2.15)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, 2.128791392500959, 1.6354243288923729, 2.1563641569599024, 1.62)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, 1.3641985205078329, 2.243582514020111, 2.3432505278674434, 1.49)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, 9999, 6, 9999, 29997.0)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, 5, 20, 4, -1)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, 12, 3, 2, -1)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, 19, 6, 19, 56.28)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, 2.4, 2.1647966283290505, 2.038421077762675, 2.07)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, 1.6608803064021642, 0.6542952965279305, 1.6608803064021642, 0.53)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, 6, 4, 12, -1)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, 3.4498437377515523, 3.7, 3.7, 5.65)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, 2.084281061132473, 2.1678576332328428, 0.6542952965279305, 0.68)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, 8, 10000, 6, -1)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, 1, 4, 4, 1.98)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, 4, 12, 12, 23.66)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, 1, 3, 4, -1)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, 1, 5, 2, -1)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, 4.157230829281458, 2.4, 2.4, 2.49)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, 9, 9, 9, 35.07)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, 3, 6, 3, -1)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, 6, 19, 20, 57.0)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, 1, 6, 2, -1)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, 11, 9, 11, 45.17)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, 4, 6, 2, -1)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, 9, 12, 9, 40.25)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, 2.1647966283290505, 2.4, 2.4, 2.32)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, 8, 9999, 10000, 39684.28)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, 10, 5, 9, 22.45)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, 1.3641985205078329, 0.8706143907765709, 2.243582514020111, -1)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, 2, 5, 2, -1)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, 2, 3, 17, -1)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, 2.128791392500959, 2.243582514020111, 1.5, 1.54)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, 6, 2, 7, 5.56)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, 1, 6, 10, -1)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, 8, 9, 9, 32.25)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, 1.8271158639570797, 2.262075142531277, 0.6542952965279305, 0.49)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, 3, 2, 11, -1)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, 7, 13, 2, -1)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, 10, 20, 3, -1)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, 3.4498437377515523, 2.8483563393502944, 2.33812767354038, 3.3)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, 3, 19, 4, -1)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, 2, 10001, 2, -1)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, 1.5, 1.9329103191414176, 2.4430443203125956, 1.45)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, 1.8271158639570797, 2.262075142531277, 0.686661599347447, 0.54)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, 1.3985411647382533, 4.0558686746888934, 2.1678576332328428, -1)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, 1.5, 2.5, 0.8706143907765709, -1)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, 3, 8, 3, -1)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, 8, 3, 2, -1)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, 9, 5, 13, 16.07)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, 21, 6, 10, -1)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, 2.1678576332328428, 2.1678576332328428, 2.1678576332328428, 2.03)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, 0.9426819238709225, 2.33812767354038, 2.33812767354038, 1.08)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, 4, 10001, 13, -1)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, 3, 6, 4, 5.33)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, 4.07628098856003, 4.0558686746888934, 4.07628098856003, 7.17)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, 2.4, 2.2818215819260073, 2.494614380837856, 2.47)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, 10000, 17, 17, -1)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, 4, 18, 19, 35.62)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, 12, 6, 4, -1)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, 17, 3, 17, 25.4)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, 1.5, 1.9329103191414176, 1.9329103191414176, 1.34)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, 1.642992027072514, 3.131397785578148, 3.1721622755476457, 2.5)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, 10, 6, 12, 29.93)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, 13, 21, 13, 80.48)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, 21, 13, 13, 80.48)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, 11, 9, 10, 42.43)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, 18, 6, 10, -1)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, 21, 20, 10, 98.91)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, 20, 10, 4, -1)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, 10001, 12, 10001, 60005.99)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, 12, 6, 7, 14.95)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, 1.200314718419552, 0.9463641485630762, 2.7631966786277014, -1)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, 5, 6, 6, 13.64)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, 9999, 6, 6, -1)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, 11, 13, 9, 48.81)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, 1.5, 2.038421077762675, 1.6354243288923729, 1.21)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, 10000, 1, 21, -1)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, 0.8437220480478858, 4.157230829281458, 1.6629322548740264, -1)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, 12, 3, 12, 17.86)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, 2.2430034847370095, 1.200314718419552, 1.5, 0.84)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, 20, 11, 12, 56.72)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, 11, 13, 8, 43.82)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, 3, 6, 7, 8.94)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, 1.7425763109349286, 2.036174656564886, 2.036174656564886, 1.6)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, 1, 21, 21, 10.5)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, 21, 4, 13, -1)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, 3, 19, 19, 28.41)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, 1, 3, 1, -1)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, 1.6161161492974772, 2.4430443203125956, 1.6161161492974772, 1.29)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, 9, 4, 4, -1)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, 8, 2, 2, -1)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, 2.5, 0.8706143907765709, 2.5, 1.07)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, 17, 12, 12, 72.0)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, 4, 3, 4, 5.56)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, 4.0558686746888934, 0.7033385138748636, 2.262075142531277, -1)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, 1.5, 2.4430443203125956, 1.82003153357376, 1.36)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, 2.1678576332328428, 1.2865323183268573, 2.1678576332328428, 1.33)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, 2.4, 2.2692536905847067, 2.4, 2.4)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, 2.1647966283290505, 3.1362954706820205, 0.7547267194279496, -1)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, 1, 5, 4, -1)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, 0.6542952965279305, 0.6542952965279305, 0.6542952965279305, 0.19)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, 12, 11, 7, 37.95)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, 10000, 5, 10000, 25000.0)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, 2.1647966283290505, 3.1362954706820205, 3.1362954706820205, 3.19)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, 19, 13, 10, 60.79)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, 2.5, 4.195352879634535, 4.195352879634535, 5.01)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, 9, 11, 5, 22.19)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, 4, 3, 8, -1)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, 3.131397785578148, 2.036174656564886, 2.036174656564886, 2.04)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, 1.8942368652837256, 1.5, 3.7, -1)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, 5, 20, 20, 49.61)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, 10001, 2, 12, -1)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, 9999, 6, 3, -1)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, 2.374627814375018, 2.1678576332328428, 1.2865323183268573, 1.38)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, 1.642992027072514, 3.4498437377515523, 1.1926090998134464, -1)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, 10001, 3, 4, -1)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, 19, 19, 19, 156.32)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, 1, 3, 9999, -1)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, 1.6161161492974772, 2.4, 1.6161161492974772, 1.3)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, 10, 4, 10, 19.6)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, 9999, 10000, 9999, 43295496.59)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, 3.0403331185139235, 2.5, 0.9326237111951746, 1.04)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, 10, 10, 4, 19.6)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, 10001, 6, 10000, 29581.88)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, 3, 9, 3, -1)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, 1, 1, 12, -1)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, 1.200314718419552, 2.4, 1.4196153211881317, 0.63)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, 10000, 1, 10000, 5000.0)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, 8, 13, 3, -1)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, 1, 6, 11, -1)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, 1.5, 2.2818215819260073, 2.4430443203125956, 1.67)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, 2.1678576332328428, 2.1678576332328428, 4.0558686746888934, 1.55)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, 1, 20, 11, -1)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, 3.3846415256380586, 2.7631966786277014, 0.7033385138748636, 0.5)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, 12, 3, 10000, -1)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, 9, 3, 3, -1)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, 2.1563641569599024, 1.7425763109349286, 1.8467976059297913, 1.55)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, 10000, 10, 17, -1)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, 1.6951729635583077, 1.5, 1.3641985205078329, 0.98)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, 10000, 1, 11, -1)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, 1.9419930401569185, 1.5, 1.3641985205078329, 1.02)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, 11, 10000, 11, -1)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, 20, 4, 20, 39.8)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, 9999, 10, 9999, 49994.99)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, 4, 4, 13, -1)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, 10000, 9999, 10000, 43298383.2)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, 5, 7, 6, 14.7)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, 1.4196153211881317, 0.9326237111951746, 3.2842576395462033, -1)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, 5, 20, 6, -1)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, 3, 5, 18, -1)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, 0.8437220480478858, 5.3599327367069565, 2.1678576332328428, -1)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, 2.3974882322548865, 2.4, 2.3974882322548865, 2.49)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, 8, 3, 6, 7.64)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, 20, 2, 3, -1)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, 1.3985411647382533, 2.1678576332328428, 2.1678576332328428, 1.43)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, 1.3641985205078329, 2.2818215819260073, 2.4430443203125956, 1.53)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, 3.7, 4.9453223141324845, 1.6354243288923729, 2.25)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, 2.547296836044605, 2.262075142531277, 1.5, 1.68)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, 1.3641985205078329, 1.8942368652837256, 2.4430443203125956, 1.29)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, 10, 5, 17, -1)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, 4, 17, 13, -1)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, 4.0558686746888934, 0.7186421266908659, 0.7033385138748636, -1)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, 2.1678576332328428, 1.6354243288923729, 4.0558686746888934, -1)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, 10000, 17, 10000, 84999.97)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, 3.0403331185139235, 0.9426819238709225, 2.547296836044605, 1.11)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, 1.8617258937082115, 1.5, 1.5, 1.09)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, 12, 7, 6, 14.95)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, 4, 20, 20, 39.8)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, 1, 21, 11, -1)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, 5, 10000, 5, -1)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, 4, 6, 4, 7.94)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, 18, 2, 3, -1)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, 1, 2, 1, -1)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, 2.1678576332328428, 1.2865323183268573, 2.4292543231973256, 1.39)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, 2.4, 2.1647966283290505, 1.9329103191414176, 1.98)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, 2.4, 4.195352879634535, 4.07628098856003, 4.74)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, 2, 10000, 6, -1)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, 4, 3, 5, 6.0)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, 5, 2, 12, -1)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, 2.4292543231973256, 0.6587933722848219, 2.1678576332328428, 0.69)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, 1.5, 4.8599085277703695, 4.8599085277703695, 3.6)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, 3, 6, 1, -1)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, 10001, 2, 10001, 10001.0)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, 1, 5, 19, -1)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, 6, 1, 2, -1)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, 2.33812767354038, 0.8437220480478858, 1.267558555857357, -1)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, 2.084281061132473, 0.6542952965279305, 0.6542952965279305, -1)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, 7, 7, 12, 21.63)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, 2.243154383102723, 2.5, 2.243154383102723, 2.33)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, 2, 2, 12, -1)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, 4.8599085277703695, 2.5, 2.4, 0.76)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, 2.262075142531277, 2.1678576332328428, 2.1678576332328428, 2.09)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, 10, 6, 2, -1)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, 10000, 2, 12, -1)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, 2.5736600105589718, 3.4498437377515523, 3.4498437377515523, 4.12)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, 4.195352879634535, 4.761807742424063, 4.195352879634535, 8.22)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, 7, 7, 6, 18.97)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, 5.121265754105029, 1.5, 1.5, -1)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, 21, 3, 9, -1)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, 3.9329677858307948, 2.128791392500959, 2.128791392500959, 1.6)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, 3.678124396317478, 4.9453223141324845, 1.6354243288923729, 2.19)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, 4.9453223141324845, 1.6354243288923729, 3.678124396317478, 2.19)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, 16, 17, 17, 120.0)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, 1.6354243288923729, 2.8483563393502944, 2.1563641569599024, 1.75)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, 2.4292543231973256, 1.3641985205078329, 1.5, 0.92)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, 12, 10, 10, 48.0)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, 10001, 8, 7, -1)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, 11, 11, 4, 21.63)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, 2.1678576332328428, 3.9329677858307948, 3.9329677858307948, 4.1)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, 1.9329103191414176, 3.7, 3.7, 3.45)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, 12, 12, 10001, -1)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, 1.5, 1.6354243288923729, 1.6354243288923729, 1.09)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, 1.3641985205078329, 2.457557909382755, 2.4430443203125956, 1.61)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, 6, 7, 6, 17.06)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, 3.678124396317478, 1.5, 3.7, 2.71)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, 5.000194727632692, 2.4, 2.2818215819260073, -1)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, 1.5, 1.3641985205078329, 1.3641985205078329, 0.85)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, 14, 19, 10, 68.09)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, 6, 12, 6, -1)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, 3.7, 2.1563641569599024, 4.9453223141324845, 3.68)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, 2, 20, 20, 19.97)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, 7, 18, 18, 61.8)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, 14, 11, 7, 37.95)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, 5.000194727632692, 2.4, 1.4022164083137756, -1)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, 17, 13, 20, 109.54)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, 6, 6, 10000, -1)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, 1.200314718419552, 1.1926090998134464, 2.0977671953307357, 0.6)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, 2.4, 2.3065522317615503, 2.038421077762675, 2.16)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, 5, 6, 5, 12.0)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, 10, 6, 17, -1)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, 21, 17, 12, 101.98)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, 2.243154383102723, 2.243154383102723, 2.5, 2.33)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, 3.794360538667089, 2.4, 2.2818215819260073, 2.6)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, 1.267558555857357, 1.672462725576983, 1.672462725576983, 0.98)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, 12, 4, 20, -1)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, 19, 4, 20, 37.56)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, 1.5, 3.7, 1.5, -1)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, 5, 11, 11, 26.78)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, 12, 10, 12, 54.54)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, 2.457557909382755, 0.6542952965279305, 1.2865323183268573, -1)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, 2, 10000, 10000, 10000.0)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, 17, 17, 3, 25.4)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, 11, 20, 3, -1)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, 5, 8, 3, -1)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, 4, 3, 3, 4.47)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, 0.6542952965279305, 2.1678576332328428, 4.0558686746888934, -1)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, 1.9698229422274585, 1.6608803064021642, 1.6608803064021642, 1.32)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, 10, 1, 12, -1)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, 14, 11, 13, 67.53)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, 12, 12, 6, 34.86)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, 1.3641985205078329, 2.5736600105589718, 2.036174656564886, 1.38)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, 1, 21, 12, -1)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, 10001, 1, 16, -1)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, 11, 12, 12, 58.66)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, 2.3065522317615503, 2.5, 1.4196153211881317, 1.61)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, 16, 11, 11, 60.4)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, 1.5, 4.0558686746888934, 2.084281061132473, -1)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, 1.5806722055724702, 1.3641985205078329, 1.3641985205078329, 0.88)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, 3, 10001, 4, -1)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, 4, 9, 4, -1)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, 2.383272874482817, 2.547296836044605, 2.1678576332328428, 2.39)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, 10, 2, 17, -1)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, 1.31630964374628, 0.7033385138748636, 2.4, -1)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, 10, 3, 10, 14.83)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, 2.084281061132473, 2.5, 0.999057665066928, 1.02)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, 16, 11, 10001, -1)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, 0.8437220480478858, 2.1678576332328428, 0.8437220480478858, -1)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, 2.128791392500959, 4.761807742424063, 4.195352879634535, 4.46)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, 21, 21, 11, 111.47)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, 2.5736600105589718, 2.084281061132473, 2.5, 2.41)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, 8, 9, 10, 34.2)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, 2.33812767354038, 0.5084534820362593, 2.4, 0.59)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, 8, 13, 13, 49.48)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, 4, 2, 2, -1)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, 7, 5, 10001, -1)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, 4.442719755691903, 2.444385575870246, 5.182676183528757, 5.42)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, 2.5, 1.8942368652837256, 2.4430443203125956, 2.16)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, 1.6161161492974772, 2.2818215819260073, 1.6161161492974772, 1.31)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, 5, 11, 2, -1)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, 1.5, 1.6629322548740264, 3.5, -1)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, 6, 19, 6, -1)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, 21, 19, 19, 166.27)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, 1, 12, 1, -1)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, 10, 5, 18, -1)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, 0.7547267194279496, 5.000194727632692, 3.678124396317478, -1)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, 4.195352879634535, 4.761807742424063, 4.379505351125754, 8.48)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, 2.1678576332328428, 0.5084534820362593, 4.0558686746888934, -1)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, 4, 12, 13, 23.89)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, 9, 13, 8, 35.5)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, 1.1172100175191195, 1.5, 1.5, 0.78)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, 8, 12, 6, 21.33)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, 20, 20, 4, 39.8)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, 5, 6, 7, 14.7)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, 1.5, 1.8763617511124884, 1.5, 1.1)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, 12, 11, 8, 42.79)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, 8, 8, 3, 11.79)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, 2.560595193053081, 1.4196153211881317, 1.4196153211881317, 0.79)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, 3, 14, 4, -1)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, 13, 2, 2, -1)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, 10, 10, 10, 43.3)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, 3.2842576395462033, 2.128791392500959, 4.082623609596164, 3.48)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, 1.5, 1.9419930401569185, 1.82003153357376, 1.29)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, 2.6628618810103504, 2.2692536905847067, 2.4, 2.55)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, 1.3641985205078329, 2.384080250520507, 1.3641985205078329, 0.79)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, 4, 15, 14, 27.81)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, 1.5, 1.9329103191414176, 2.3360169223640765, 1.44)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, 2.33812767354038, 2.4, 2.4, 2.45)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, 4, 19, 2, -1)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, 9, 1, 4, -1)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, 0.6287252629258216, 0.7547267194279496, 3.678124396317478, -1)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, 5, 10001, 10000, 24496.12)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, 19, 6, 8, -1)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, 2.383272874482817, 2.5130512703414154, 2.547296836044605, 2.66)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, 7, 5, 7, 16.35)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, 5, 8, 2, -1)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, 3, 15, 4, -1)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, 1.5, 1.201981374203674, 1.5, 0.83)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, 10, 5, 10, 24.21)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, 4.0558686746888934, 2.4, 4.579710571475333, 4.86)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, 2, 4, 5, 3.8)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, 19, 19, 18, 150.6)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, 1, 10001, 2, -1)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, 5, 20, 1, -1)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, 1.4022164083137756, 2.6076642711640567, 1.1805686207244295, -1)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, 7, 22, 21, 73.48)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, 1.3641985205078329, 1.267558555857357, 1.3641985205078329, 0.77)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, 8, 10, 6, 24.0)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, 10001, 1, 4, -1)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, 20, 3, 21, 28.91)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, 1.4196153211881317, 2.4, 1.8617258937082115, 1.32)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, 3.4498437377515523, 3.5, 3.5, 5.25)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, 3.2842576395462033, 3.2842576395462033, 3.2842576395462033, 4.67)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, 10, 20, 19, 93.77)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, 1.3985411647382533, 1.3985411647382533, 1.3985411647382533, 0.85)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, 3, 15, 11, -1)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, 17, 10, 22, 81.61)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, 7, 2, 19, -1)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, 10000, 3, 17, -1)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, 4, 3, 9999, -1)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, 3, 18, 4, -1)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, 5.121265754105029, 1.5, 1.8000031892339765, -1)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, 1.200314718419552, 1.200314718419552, 1.5, 0.7)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, 1, 1, 2, -1)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, 10, 20, 30, -1)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, 2, 3, 6, -1)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, 0.5, 0.5, 0.5, 0.11)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, 0.1, 0.2, 0.3, 0.0)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, 1000, 1000, 1, 500.0)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, 10000000000.0, 10000000000.0, 10000000000.0, 4.330127018922193e+19)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, 10000000000.0, 10000000000.0, 20000000000.0, -1)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, 3, 19, 20, 27.5)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, 10000, 1, 1, -1)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, 2.5775891893369485, 2.4, 3.7, 3.08)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, 19, 20, 19, 161.55)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, 1.5, 1.5, 3.7, -1)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, 10, 10, 3, 14.83)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, 1.5, 0.8664110443033755, 3.7, -1)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, 2.5775891893369485, 2.5775891893369485, 2.5775891893369485, 2.88)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, 3, 2, 1, -1)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, 2, 3, 5, -1)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, 4, 12, 3, -1)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, 3, 3, 2, 2.83)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, 7, 3, 5, 6.5)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, 11, 6, 11, 31.75)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, 10000, 19, 10000, 94999.96)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, 20, 19, 20, 167.2)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, 11, 9, 9, 39.18)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, 9, 3, 5, -1)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, 1.5, 0.503082583107345, 3.7, -1)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, 2, 5, 12, -1)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, 11, 19, 11, 52.68)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, 11, 12, 4, 21.93)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, 1.5, 3.3689705322719385, 3.8779389440890846, 2.5)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, 3.7, 0.503082583107345, 1.5, -1)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, 19, 21, 19, 166.27)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, 3, 3, 9, -1)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, 2.5775891893369485, 0.503082583107345, 3.4328160926834466, -1)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, 2, 3, 1, -1)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, 1.5, 2.5775891893369485, 2.5775891893369485, 1.85)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, 1.5, 0.8664110443033755, 2.5, -1)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, 11, 18, 11, 56.92)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, 3, 1, 2, -1)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, 18, 19, 10000, -1)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, 2.5775891893369485, 3.7, 2.5775891893369485, 3.32)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, 1.5, 1.9960886727799532, 1.9443319502273428, 1.37)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, 20, 2, 4, -1)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, 3.4328160926834466, 1.5, 1.5, -1)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, 1.5, 0.8664110443033755, 1.9938336153289764, 0.6)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, 2, 1, 1, -1)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, 3, 3, 12, -1)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, 4, 9, 3, -1)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, 3.3689705322719385, 0.503082583107345, 3.5, 0.83)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, 4, 3, 12, -1)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, 11, 20, 11, 45.83)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, 3, 21, 20, 28.91)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, 3.5058221358099715, 1.9960886727799532, 2.5775891893369485, 2.54)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, 6, 5, 2, 4.68)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, 3.4328160926834466, 3.6335822420870274, 4.207085238320968, 5.96)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, 4.207085238320968, 0.503082583107345, 3.4328160926834466, -1)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, 1, 2, 5, -1)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, 9, 9, 3, 13.31)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, 1.9960886727799532, 0.8664110443033755, 3.7, -1)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, 2.5775891893369485, 3.5, 2.5775891893369485, 3.31)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, 1.9960886727799532, 4.207085238320968, 3.4328160926834466, 3.39)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, 1, 9, 3, -1)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, 19, 10000, 19, -1)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, 9, 3, 9, 13.31)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, 1.5, 3.5, 4.360176141608689, 2.37)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, 10, 3, 3, -1)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, 19, 9, 4, -1)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, 3.246902781268715, 4.207085238320968, 3.4328160926834466, 5.45)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, 1.7553134534575479, 2.5, 1.7553134534575479, 1.54)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, 4.207085238320968, 2.5775891893369485, 1.9960886727799532, 1.87)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, 1.9960886727799532, 1.5, 1.9443319502273428, 1.37)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, 3, 21, 9, -1)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, 0.503082583107345, 0.8664110443033755, 1.9938336153289764, -1)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, 1, 6, 1, -1)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, 6, 11, 6, 13.19)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, 3.5058221358099715, 0.5309244958084296, 2.5, -1)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, 10, 9, 6, 26.66)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, 2, 10, 5, -1)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, 7, 1, 1, -1)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, 2, 5, 11, -1)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, 3.7, 3.6335822420870274, 4.207085238320968, 6.32)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, 3, 2, 2, 1.98)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, 1.5, 1.9960886727799532, 4.917579198095192, -1)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, 18, 1, 2, -1)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, 3.3689705322719385, 3.246902781268715, 3.246902781268715, 4.68)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, 10, 5, 2, -1)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, 3, 21, 19, 22.3)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, 6, 9, 20, -1)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, 8, 5, 3, -1)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, 1.5, 1.5, 3.4328160926834466, -1)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, 6, 4, 19, -1)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, 4, 4, 12, -1)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, 2, 4, 3, 2.9)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, 0.5373016430540158, 0.789022824347914, 1.5, -1)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, 10001, 9, 3, -1)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, 1, 1, 10, -1)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, 1.0689146796445856, 1.9960886727799532, 4.917579198095192, -1)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, 10, 11, 20, 31.98)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, 10, 7, 10001, -1)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, 1.9960886727799532, 1.5, 3.7, -1)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, 11, 7, 11, 36.5)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, 0.789022824347914, 4.163437455766259, 4.163437455766259, 1.64)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, 4, 7, 11, -1)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, 2.1577955006176532, 2.5775891893369485, 0.5309244958084296, 0.38)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, 4.207085238320968, 0.789022824347914, 1.9960886727799532, -1)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, 10, 3, 6, -1)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, 1, 6, 10000, -1)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, 1, 4, 3, -1)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, 3.3689705322719385, 1.060745627088426, 3.5058221358099715, 1.79)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, 1.5, 2.32075270734248, 1.5, 1.1)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, 9, 9, 10, 37.42)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, 6, 1, 1, -1)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, 1.7804616625202718, 3.6335822420870274, 4.207085238320968, 3.22)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, 20, 3, 19, 27.5)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, 1.0689146796445856, 2.3063784440650927, 4.917579198095192, -1)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, 0.5373016430540158, 1.9960886727799532, 4.917579198095192, -1)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, 1.060745627088426, 0.503082583107345, 3.4328160926834466, -1)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, 9, 4, 9, 17.55)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, 3.367869620967685, 2.5775891893369485, 3.5, 4.1)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, 1.2532845399179122, 2.32075270734248, 1.5, 0.85)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, 2.5775891893369485, 0.5309244958084296, 3.4328160926834466, -1)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, 2.5775891893369485, 0.503082583107345, 3.784199020712859, -1)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, 4.207085238320968, 0.503082583107345, 4.207085238320968, 1.06)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, 10, 10, 8, 36.66)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, 19, 2, 4, -1)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, 2.5775891893369485, 3.5, 3.5, 4.19)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, 1.5, 2.4, 3.459071983029828, 1.5)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, 3.4328160926834466, 2.32075270734248, 1.9960886727799532, 2.24)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, 3.4328160926834466, 2.5, 1.7553134534575479, 2.11)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, 7, 5, 6, 14.7)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, 3, 10, 9, 13.27)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, 2.201886913968485, 3.5, 3.4328160926834466, 3.62)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, 11, 2, 11, 10.95)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, 1.060745627088426, 4.360176141608689, 3.6335822420870274, 1.53)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, 9, 20, 20, 87.69)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, 7, 5, 12, -1)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, 10, 9, 9, 37.42)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, 20, 7, 4, -1)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, 9, 5, 9, 21.61)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, 9, 3, 6, -1)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, 6, 20, 6, -1)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, 20, 19, 19, 161.55)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, 5, 5, 6, 12.0)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, 8, 3, 9, 11.83)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, 3, 10, 3, -1)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, 2, 6, 5, 4.68)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, 3, 3, 21, -1)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, 0.789022824347914, 2.628975182302735, 4.163437455766259, -1)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, 6, 11, 11, 31.75)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, 2.1746667368809547, 0.8664110443033755, 3.7, -1)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, 1, 19, 20, -1)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, 3, 12, 4, -1)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, 2, 2, 19, -1)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, 4, 9999, 2, -1)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, 9, 5, 5, 9.81)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, 1, 11, 1, -1)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, 10000, 4, 4, -1)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, 4.163437455766259, 6.208338272407481, 1.9960886727799532, -1)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, 2.5775891893369485, 3.5740269495384656, 3.5, 4.24)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, 1.5, 2.367970294271218, 3.7, 1.01)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, 3.4328160926834466, 4.207085238320968, 4.207085238320968, 6.59)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, 9, 5, 3, -1)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, 4.207085238320968, 4.64480014813984, 4.207085238320968, 8.15)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, 1, 7, 2, -1)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, 4.917579198095192, 1.5, 0.3411767253815125, -1)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, 2, 11, 11, 10.95)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, 2, 1, 19, -1)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, 7, 8, 10000, -1)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, 10, 20, 10, -1)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, 9, 10000, 10, -1)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, 4, 9999, 4, -1)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, 1.9960886727799532, 1.5, 1.6321291998415466, 1.2)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, 3.5740269495384656, 3.367869620967685, 3.5, 5.24)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, 3.246902781268715, 3.246902781268715, 4.207085238320968, 5.2)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, 9, 4, 12, 13.64)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, 2.5775891893369485, 2.4, 2.8915419464931533, 2.92)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, 18, 10001, 5, -1)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, 1.5, 1.957944137251767, 1.5, 1.11)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, 4, 4, 4, 6.93)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, 12, 18, 11, 64.33)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, 3, 3, 11, -1)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, 2.7339212786584164, 4.917579198095192, 3.5, 4.65)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, 20, 18, 20, 160.75)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, 1, 9, 4, -1)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, 11, 19, 10, 42.43)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, 11, 9, 20, -1)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, 6, 3, 6, 8.71)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, 4, 4, 21, -1)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, 2.32075270734248, 1.8696675963417573, 1.8696675963417573, 1.7)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, 9999, 7, 5, -1)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, 1, 9, 1, -1)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, 9999, 3, 12, -1)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, 2.1746667368809547, 2.628975182302735, 1.5, 1.63)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, 20, 7, 7, -1)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, 10001, 2, 11, -1)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, 20, 3, 1, -1)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, 3.5058221358099715, 2.625974596400467, 1.2452726682226072, 1.32)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, 12, 12, 4, 23.66)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, 2.32075270734248, 1.8696675963417573, 2.32075270734248, 1.99)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, 11, 3, 3, -1)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, 10001, 4, 3, -1)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, 7, 5, 2, -1)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, 8, 6, 3, 7.64)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, 2, 19, 1, -1)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, 10001, 2, 10, -1)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, 3.246902781268715, 4.207085238320968, 3.246902781268715, 5.2)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, 9998, 9999, 3, 14140.01)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, 2.2381102658017995, 3.4328160926834466, 4.207085238320968, 3.83)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, 4, 2, 5, 3.8)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, 9, 21, 6, -1)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, 9, 7, 10001, -1)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, 9, 2, 9, 8.94)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, 10, 4, 20, -1)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, 2.7809171317859325, 2.8915419464931533, 2.8915419464931533, 3.53)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, 11, 9998, 11, -1)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, 11, 11, 11, 52.39)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, 4, 9999, 5, -1)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, 20, 11, 11, 45.83)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, 3, 10001, 21, -1)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, 3.4328160926834466, 2.1577955006176532, 3.030511801987072, 3.23)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, 2.7809171317859325, 0.3411767253815125, 2.8915419464931533, 0.46)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, 9, 8, 10001, -1)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, 5, 11, 6, -1)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, 21, 8, 21, 82.46)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, 1.7804616625202718, 3.6335822420870274, 1.7804616625202718, -1)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, 2.9484977977737055, 3.367869620967685, 3.5, 4.57)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, 3, 1, 1, -1)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, 18, 3, 20, 21.18)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, 3, 10001, 10001, 15001.5)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, 10, 19, 9998, -1)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, 2.3815043434381975, 1.970201770310558, 2.628975182302735, 2.25)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, 18, 12, 1, -1)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, 20, 9998, 21, -1)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, 8, 1, 9, -1)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, 2.7809171317859325, 2.001423133273598, 2.8915419464931533, 2.65)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, 8, 9, 9998, -1)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, 9, 10, 3, 13.27)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, 11, 10, 9, 42.43)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, 1, 1, 9, -1)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, 3, 19, 11, -1)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, 11, 1, 11, 5.49)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, 10000, 11, 11, -1)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, 3, 3, 8, -1)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, 0.37177963614389875, 2.5775891893369485, 3.358804199499412, -1)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, 9, 2, 20, -1)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, 2.4, 1.7804616625202718, 2.4, 1.98)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, 0.789022824347914, 1.482460007714667, 1.9960886727799532, 0.51)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, 3, 21, 12, -1)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, 7, 4, 9, 13.42)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, 3.3689705322719385, 3.5, 3.5, 5.17)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, 3.7, 3.5316349895705246, 4.207085238320968, 6.18)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, 2.9484977977737055, 3.0318420283066305, 3.5661060159465414, 4.28)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, 10, 5, 6, 11.4)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, 5, 6, 19, -1)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, 9999, 9998, 7, 34635.82)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, 2.325585792582476, 3.0318420283066305, 3.4328160926834466, 3.45)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, 2.5775891893369485, 0.40279626268882396, 3.4328160926834466, -1)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, 11, 12, 5, 27.5)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, 2.32075270734248, 0.503082583107345, 3.784199020712859, -1)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, 3.7160244561805635, 2.5775891893369485, 2.5775891893369485, 3.32)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, 4, 19, 4, -1)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, 11, 5, 12, 27.5)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, 3.246902781268715, 3.246902781268715, 2.4579482734138156, 3.69)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, 2.32075270734248, 1.1315109995443282, 1.1315109995443282, -1)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, 7, 1, 7, 3.49)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, 3.5058221358099715, 2.625974596400467, 3.7, 4.39)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, 11, 9, 3, 11.05)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, 11, 11, 3, 16.35)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, 3.5740269495384656, 0.503082583107345, 3.5740269495384656, 0.9)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, 3.3689705322719385, 0.503082583107345, 3.8341243975029715, 0.34)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, 9, 4, 8, 16.0)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, 9, 8, 19, -1)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, 4, 2, 4, 3.87)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, 0.3411767253815125, 2.5775891893369485, 3.5, -1)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, 7, 11, 11, 36.5)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, 0.503082583107345, 0.3411767253815125, 3.784199020712859, -1)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, 3.4328160926834466, 3.316856186690004, 4.207085238320968, 5.55)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, 9, 10, 8, 34.2)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, 2.5775891893369485, 4.917579198095192, 3.5, 4.31)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, 7, 10, 11, 34.29)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, 11, 12, 11, 55.32)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, 9, 9998, 10000, 43870.43)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, 10001, 3, 20, -1)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, 5, 6, 4, 9.92)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, 4, 10, 3, -1)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, 1.8696675963417573, 1.482460007714667, 0.789022824347914, 0.56)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, 2.678861990883893, 3.5058221358099715, 2.678861990883893, 3.55)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, 3.5740269495384656, 2.8915419464931533, 3.5, 4.67)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, 7, 8, 1, -1)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, 6, 7, 7, 18.97)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, 6, 7, 5, 14.7)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, 5, 3, 4, 6.0)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, 2.1577955006176532, 0.5309244958084296, 2.1577955006176532, 0.57)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, 2, 19, 19, 18.97)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, 11, 11, 8, 40.99)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, 7, 6, 7, 18.97)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, 11, 10, 10, 45.93)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, 2.5775891893369485, 0.5309244958084296, 0.5309244958084296, -1)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, 9998, 6, 20, -1)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, 4.917579198095192, 3.5058221358099715, 2.678861990883893, 4.55)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, 21, 6, 7, -1)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, 1.2807265265156114, 1.9960886727799532, 1.957944137251767, 1.2)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, 3.5118964806288524, 0.5309244958084296, 0.5309244958084296, -1)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, 1.1315109995443282, 0.5067302806822526, 3.7, -1)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, 18, 5, 4, -1)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, 3.6736564663845668, 3.4328160926834466, 2.5, 4.14)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, 1.5, 4.917579198095192, 4.917579198095192, 3.65)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, 2.4579482734138156, 2.5775891893369485, 0.5309244958084296, 0.65)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, 10, 11, 11, 48.99)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, 1, 4, 1, -1)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, 10000, 10000, 9999, 43298383.2)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, 19, 21, 10000, -1)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, 20, 6, 20, 59.32)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, 10, 10, 5, 24.21)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, 2.367970294271218, 3.6335822420870274, 4.207085238320968, 4.29)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, 9, 9998, 9, -1)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, 21, 10, 21, 101.98)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, 7, 11, 7, 23.82)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, 18, 20, 20, 160.75)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, 1.5, 3.5259793391344623, 4.958203166262308, 0.93)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, 10, 10, 11, 45.93)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, 1.060745627088426, 0.503082583107345, 2.685971027356751, -1)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, 10001, 5, 5, -1)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, 3.4328160926834466, 3.023833703810185, 1.7553134534575479, 2.65)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, 19, 11, 11, 52.68)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, 2.678861990883893, 1.482460007714667, 2.678861990883893, 1.91)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, 2, 9, 5, -1)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, 8, 4, 9, 16.0)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, 9, 8, 21, -1)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, 10, 3, 5, -1)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, 5, 7, 5, 12.5)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, 2.8915419464931533, 3.8444967857751786, 2.7809171317859325, 4.01)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, 11, 9, 8, 35.5)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, 9999, 18, 2, -1)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, 10, 6, 6, 16.58)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, 2, 10002, 10001, 8661.55)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, 1.8173129323162371, 2.5775891893369485, 3.4328160926834466, 2.3)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, 9999, 6, 12, -1)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, 1.5, 4.360176141608689, 2.5775891893369485, -1)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, 3.5058221358099715, 3.4328160926834466, 0.503082583107345, 0.86)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, 21, 19, 20, 172.34)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, 2.2381102658017995, 2.620487660007657, 6.208338272407481, -1)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, 2.592531646989002, 3.0318420283066305, 3.4328160926834466, 3.79)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, 11, 11, 6, 31.75)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, 21, 19, 10001, -1)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, 0.52105239573242, 3.7, 3.7, 0.96)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, 1.8495977887811454, 2.4, 2.7495530227213765, 2.18)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, 4, 8, 4, -1)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, 2, 3, 7, -1)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, 9999, 2, 5, -1)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, 2.3815043434381975, 3.7, 2.367970294271218, 2.75)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, 3.7, 3.6335822420870274, 3.7, 5.86)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, 10000, 9998, 7, 33537.66)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, 8, 3, 3, -1)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, 3.784199020712859, 4.958203166262308, 3.784199020712859, 7.09)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, 1.8696675963417573, 1.2807265265156114, 1.8696675963417573, 1.12)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, 1, 9, 20, -1)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, 20, 20, 20, 173.21)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, 0.8317897724869179, 3.3689705322719385, 3.8779389440890846, 1.18)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, 0.5309244958084296, 3.529512511196066, 1.9960886727799532, -1)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, 3.4328160926834466, 4.705954992842067, 1.5, 1.59)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, 3, 2, 8, -1)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, 11, 19, 19, 100.03)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, 6, 19, 19, 56.28)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, 20, 21, 10, 98.91)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, 1.2807265265156114, 3.5058221358099715, 3.5058221358099715, 2.21)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, 3.1220118375734565, 4.64480014813984, 4.64480014813984, 6.83)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, 1.475401013148001, 2.3136608539481305, 4.360176141608689, -1)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, 21, 3, 1, -1)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, 7, 3, 7, 10.26)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, 8, 2, 9999, -1)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, 1.9960886727799532, 2.5775891893369485, 2.5775891893369485, 2.37)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, 3, 6, 5, 7.48)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, 4, 9, 8, 16.0)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, 10001, 19, 10001, 95009.46)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, 0.789022824347914, 2.7819271644061514, 1.9960886727799532, 0.08)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, 20, 2, 20, 19.97)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, 7, 1, 10002, -1)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, 9998, 21, 21, -1)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, 4.899278040010196, 4.958203166262308, 3.784199020712859, 8.61)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, 2.5775891893369485, 1.2734979643607847, 2.377135444015496, 1.51)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, 0.3411767253815125, 4.163437455766259, 6.208338272407481, -1)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, 2.1746667368809547, 0.8664110443033755, 0.8664110443033755, -1)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, 4, 1, 5, -1)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, 3.5058221358099715, 2.625974596400467, 1.4996802745331441, 1.81)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, 3.6335822420870274, 1.4996802745331441, 4.207085238320968, 2.67)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, 19, 9999, 13, -1)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, 2.678861990883893, 2.678861990883893, 1.482460007714667, 1.91)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, 6, 18, 11, -1)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, 10000, 3, 7, -1)
    puts "ok 998 HEP_OK_TOKEN"
    check(999, 4, 3, 10002, -1)
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, 11, 10, 8, 38.53)
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, 4.207085238320968, 0.503082583107345, 2.678861990883893, -1)
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, 4.782093300355605, 4.018999343642049, 2.8915419464931533, 5.8)
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, 4, 11, 8, 12.29)
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, 10001, 10002, 5, 24498.57)
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, 3, 11, 11, 16.35)
    puts "ok 1005 HEP_OK_TOKEN"
  end
end
