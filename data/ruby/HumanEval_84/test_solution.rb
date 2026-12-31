require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = solve(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 1000, "1")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 150, "110")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 147, "1100")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 333, "1001")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 963, "10010")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 1, "1")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 10, "1")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 101, "10")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 1111, "100")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 5000, "101")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 9999, "100100")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 819, "10010")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 15, "110")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 75, "1100")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 820, "1010")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 818, "10001")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 16, "111")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 1112, "101")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 17, "1000")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 9998, "100011")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 9997, "100010")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 821, "1011")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 2, "10")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 1110, "11")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 1113, "110")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 74, "1011")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 11, "10")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 14, "101")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 10000, "1")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 100, "1")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 73, "1010")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 27, "1001")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 35, "1000")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 817, "10000")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 1114, "111")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 9996, "100001")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 1115, "1000")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 12, "11")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 18, "1001")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 816, "1111")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 13, "100")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 36, "1001")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 28, "1010")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 1109, "1011")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 96, "1111")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 97, "10000")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 5001, "110")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 76, "1101")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 1116, "1001")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 9, "1001")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 815, "1110")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 822, "1100")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 26, "1000")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 814, "1101")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 72, "1001")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 4999, "11111")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 95, "1110")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 8, "1000")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 102, "11")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 25, "111")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 3, "11")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 9995, "100000")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 1107, "1001")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 33, "110")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 19, "1010")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 4, "100")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 1117, "1010")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 20, "10")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 1118, "1011")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 5, "101")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 24, "110")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 94, "1101")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 23, "101")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 34, "111")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 77, "1110")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 812, "1011")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 4998, "11110")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 6, "110")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 84, "1100")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 4997, "11101")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 813, "1100")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 29, "1011")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 103, "100")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 98, "10001")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 78, "1111")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 37, "1010")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 83, "1011")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 93, "1100")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 21, "11")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 1108, "1010")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 1119, "1100")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 31, "100")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 1120, "100")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 9994, "11111")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 85, "1101")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 79, "10000")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 7, "111")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 30, "11")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 71, "1000")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 9993, "11110")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 32, "101")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 52, "111")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 90, "1001")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 91, "1010")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 8888, "100000")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 7777, "11100")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 6666, "11000")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 5555, "10100")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 4444, "10000")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 3333, "1100")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 2222, "1000")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 1010, "10")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 7776, "11011")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 8889, "100001")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 3332, "1011")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 6667, "11001")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 6668, "11010")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 2223, "1001")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 2224, "1010")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 22, "100")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 7779, "11110")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 3331, "1010")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 7778, "11101")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 5554, "10011")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 6665, "10111")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 6669, "11011")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 2221, "111")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 8887, "11111")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 5553, "10010")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 4443, "1111")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 7780, "10110")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 57, "1100")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 5556, "10101")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 6664, "10110")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 56, "1011")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 5557, "10110")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 5552, "10001")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 3334, "1101")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 6670, "10011")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 4445, "10001")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 2219, "1110")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 2225, "1011")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 60, "110")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 5551, "10000")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 8886, "11110")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 1009, "1010")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 2220, "110")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 1011, "11")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 3330, "1001")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 55, "1010")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 2218, "1101")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 5550, "1111")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 58, "1101")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 1012, "100")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 3329, "10001")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 59, "1110")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 7775, "11010")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 6671, "10100")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 6672, "10101")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 2227, "1101")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 8885, "11101")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, 70, "111")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, 1007, "1000")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 54, "1001")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 1008, "1001")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, 2228, "1110")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, 2226, "1100")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, 5547, "10101")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, 4442, "1110")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, 2230, "111")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, 2231, "1000")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, 1013, "101")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, 5548, "10110")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, 7782, "11000")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, 44, "1000")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, 7783, "11001")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, 3328, "10000")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, 2232, "1001")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, 2233, "1010")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, 6673, "10110")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, 53, "1000")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, 5549, "10111")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, 2234, "1011")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, 69, "1111")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, 6663, "10101")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, 7774, "11001")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, 7773, "11000")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, 7772, "10111")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, 3335, "1110")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, 7771, "10110")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, 8884, "11100")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, 1014, "110")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, 3336, "1111")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, 3337, "10000")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, 4441, "1101")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, 8883, "11011")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, 5558, "10111")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, 3327, "1111")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, 65, "1011")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, 66, "1100")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, 63, "1001")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, 7770, "10101")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, 5559, "11000")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, 5560, "10000")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, 7769, "11101")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, 5561, "10001")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, 8890, "11001")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, 3338, "10001")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, 8882, "11010")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, 8891, "11010")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, 7768, "11100")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, 62, "1000")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, 5562, "10010")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, 8881, "11001")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, 64, "1010")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, 7767, "11011")
    puts "ok 215 HEP_OK_TOKEN"
  end
end
