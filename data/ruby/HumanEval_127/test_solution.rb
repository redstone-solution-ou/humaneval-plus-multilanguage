require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, interval1, interval2, expected)
    got = intersection(interval1, interval2)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [1, 2], [2, 3], "NO")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [-1, 1], [0, 4], "NO")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [-3, -1], [-5, 5], "YES")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [-2, 2], [-4, 0], "YES")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [-11, 2], [-1, -1], "NO")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1, 2], [3, 5], "NO")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [1, 2], [1, 2], "NO")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [-2, -2], [-3, -2], "NO")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [0, 0], [0, 1], "NO")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [10, 20], [15, 25], "YES")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [-15, 15], [-10, 10], "NO")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [0, 5], [6, 10], "NO")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [5, 10], [1, 7], "YES")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [11, 11], [11, 11], "NO")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [1, 5], [3, 7], "YES")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [-6, -2], [-1, 1], "NO")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [7, 13], [10, 23], "YES")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [-10, 0], [-2, 2], "YES")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [-6, -2], [-6, -2], "NO")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [6, 6], [6, 6], "NO")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [0, 1], [0, 0], "NO")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [3, 7], [3, 7], "NO")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [7, 12], [10, 23], "YES")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [-6, -2], [-1, 0], "NO")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [1, 5], [1, 5], "NO")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [5, 6], [5, 6], "NO")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [5, 5], [5, 5], "NO")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [0, 0], [0, 0], "NO")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [3, 13], [3, 13], "NO")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [-2, -2], [-2, -2], "NO")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [2, 3], [2, 3], "NO")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [10, 23], [10, 23], "YES")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [-15, 20], [-15, 20], "NO")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [10, 20], [10, 20], "NO")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [5, 11], [1, 7], "YES")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [7, 12], [7, 12], "YES")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [5, 10], [-1, 7], "YES")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [2, 5], [3, 7], "YES")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [0, 3], [0, 0], "NO")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [5, 10], [5, 10], "YES")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [-10, 0], [-10, 0], "NO")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [2, 2], [2, 2], "NO")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [-15, 12], [-10, 10], "NO")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [-2, 7], [-2, 7], "NO")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [-15, 15], [-15, 15], "NO")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [-10, 10], [-10, 10], "NO")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [11, 15], [11, 15], "NO")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [-15, 6], [-15, 6], "NO")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [-15, 1], [-15, 1], "NO")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [12, 12], [12, 12], "NO")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [-10, 1], [-2, 2], "YES")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [12, 13], [12, 13], "NO")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [1, 1], [1, 1], "NO")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [2, 5], [2, 5], "YES")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [-10, 1], [-10, 1], "YES")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [7, 13], [9, 10], "NO")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [10, 15], [10, 15], "YES")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [6, 10], [6, 10], "NO")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [1, 6], [3, 7], "YES")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [-10, -1], [-10, -1], "NO")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [2, 13], [2, 13], "YES")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [5, 9], [5, 9], "NO")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [10, 21], [10, 21], "YES")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [15, 25], [15, 25], "NO")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [10, 10], [10, 10], "NO")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [-15, 12], [-15, 12], "NO")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [7, 13], [3, 10], "YES")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [1, 5], [-1, 7], "NO")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [-1, 1], [-1, 1], "YES")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [-7, -2], [-7, -2], "YES")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [4, 10], [4, 10], "NO")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [-1, 0], [-1, 0], "NO")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [9, 23], [9, 23], "NO")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [0, 5], [9, 10], "NO")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [2, 7], [2, 7], "YES")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [6, 7], [6, 7], "NO")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [-1, -1], [-1, -1], "NO")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [23, 23], [23, 23], "NO")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [9, 9], [9, 9], "NO")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [1, 7], [1, 7], "NO")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [10, 11], [10, 11], "NO")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [7, 13], [7, 13], "NO")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [0, 5], [0, 5], "YES")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [0, 2], [0, 2], "YES")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [8, 8], [8, 8], "NO")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [-15, 10], [-15, 10], "NO")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [-7, 5], [-7, 5], "NO")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [5, 10], [-1, 6], "NO")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [2, 12], [2, 12], "NO")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [-15, -10], [-15, -10], "YES")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [-7, 4], [-7, 4], "YES")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [-7, 10], [-7, 10], "YES")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [19, 23], [19, 23], "NO")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [0, 1], [0, 1], "NO")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [-10, 10], [-15, 15], "NO")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [2, 4], [2, 4], "YES")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-12, 2], [-12, 2], "NO")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [9, 10], [9, 10], "NO")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [15, 15], [-10, -10], "NO")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-15, 9], [-15, 9], "NO")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [4, 10], [-1, 7], "YES")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [-11, 10], [-15, 15], "NO")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [-11, 3], [-11, 3], "NO")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [1, 12], [1, 12], "YES")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [5, 23], [5, 23], "NO")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 6], [1, 6], "YES")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [0, 5], [3, 10], "YES")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [-10, 10], [-20, 20], "NO")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [-100, 50], [25, 150], "NO")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [-3, 5], [-9, -2], "NO")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [-7, -5], [0, 5], "NO")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [-1000, -999], [-1000, -999], "NO")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [1000000000, 1000000001], [1000000001, 1000000002], "NO")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [-999999999, 1000000000], [-1000000000, 1000000001], "NO")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [7, 11], [13, 19], "NO")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [100000007, 100000009], [100000009, 100000011], "NO")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [-1000000000, 1000000000], [1, 1000000001], "NO")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [-100, 50], [-100, 50], "NO")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [-3, 50], [-3, 50], "YES")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [50, 50], [50, 50], "NO")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1000000000, 1000000002], [1000000001, 1000000002], "NO")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [-10, 1000000001], [-10, 1000000001], "NO")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [1000000001, 1000000002], [1000000000, 1000000002], "NO")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1000000001, 1000000002], [1000000001, 1000000002], "NO")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [-20, 20], [-10, 10], "NO")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1000000000, 1000000001], [1000000000, 1000000001], "NO")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [-4, -4], [0, 5], "NO")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [100000007, 100000009], [100000007, 100000009], "YES")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [1000000000, 1000000001], [1000000001, 1000000001], "NO")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [-20, 20], [-20, 20], "NO")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [-999, -5], [-999, -5], "NO")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [-20, 20], [-4, 10], "NO")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [-100, 49], [-100, 49], "YES")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [-4, 11], [-4, 11], "NO")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1000000001, 1000000001], [1000000001, 1000000001], "NO")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [0, 1000000001], [0, 1000000001], "NO")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [-1000000000, 1000000000], [-1000000000, 1000000000], "NO")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1000000000, 1000000002], [1000000000, 1000000002], "YES")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [-999, 5], [-999, 5], "NO")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [-999, -100], [-999, -100], "NO")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [-100, -100], [-100, -100], "NO")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [-999, -99], [-999, -99], "NO")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [100000009, 100000011], [100000007, 100000009], "NO")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [-4, 5], [-9, -2], "YES")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [-20, 20], [-4, 9], "YES")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [26, 150], [26, 150], "NO")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [19, 19], [19, 19], "NO")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [-999, 0], [-999, 0], "NO")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [7, 11], [7, 11], "NO")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [-9, -9], [-9, -9], "NO")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [9, 11], [13, 19], "NO")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [-4, -4], [-4, -4], "NO")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [-999, 1], [-999, 1], "NO")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [9, 11], [9, 11], "YES")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [-999, 9], [-999, 9], "NO")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1000000000, 1000000003], [1000000001, 1000000002], "NO")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [-4, 1000000000], [-4, 1000000000], "NO")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [-1000000000, 999999999], [-1000000000, 999999999], "NO")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [-20, 20], [-4, 5], "NO")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [26, 27], [26, 27], "NO")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [-100, 11], [-100, 11], "NO")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [-3, -3], [-3, -3], "NO")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [-1000, -5], [-1000, -5], "NO")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [-999, 6], [-999, 6], "NO")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [-999999999, 1000000000], [-999999999, 1000000000], "NO")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [-4, 50], [-4, 50], "NO")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [999999999, 999999999], [999999999, 999999999], "NO")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [-9, 10], [-9, 10], "YES")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [-4, 150], [-4, 150], "NO")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [-4, 5], [-4, 5], "NO")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [-1001, -1000], [-1001, -1000], "NO")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [49, 1000000000], [49, 1000000000], "NO")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [-1000, -1000], [-1000, -1000], "NO")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [-20, 150], [-20, 150], "NO")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [-1000, 7], [-1000, 7], "NO")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [-1001, -1001], [-1001, -1001], "NO")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [25, 25], [25, 25], "NO")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [-999, -999], [-1000, -999], "NO")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [13, 100000009], [13, 100000009], "NO")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [-1000, 0], [-1000, 0], "NO")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [-999, -999], [-999, -999], "NO")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [-999999999, 20], [-4, 9], "YES")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [-100, -99], [-100, -99], "NO")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [-10, 50], [-10, 50], "NO")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [-1000, -1], [-1000, -1], "NO")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [-999, 25], [-999, 25], "NO")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [13, 1000000000], [1, 1000000001], "NO")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [150, 150], [150, 150], "NO")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [1000000002, 1000000002], [1000000002, 1000000002], "NO")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [-20, 20], [-4, -4], "NO")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [-1000, -6], [-1000, -6], "NO")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [-1000, 11], [13, 19], "NO")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [19, 150], [19, 150], "YES")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [-3, 999999999], [-3, 999999999], "NO")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [26, 151], [26, 151], "NO")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [-3, 51], [-3, 51], "NO")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [-3, 1000000000], [-3, 1000000000], "NO")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [-4, 0], [-4, 0], "NO")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [-5, 0], [-5, 0], "YES")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [-4, 10], [-4, 10], "NO")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [100000009, 100000011], [100000008, 100000009], "NO")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [-3, 25], [-3, 25], "NO")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [49, 49], [49, 49], "NO")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [-99, -99], [-99, -99], "NO")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [-99, 25], [-99, 25], "NO")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [100000009, 100000011], [100000008, 100000008], "NO")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [-6, 999999999], [-6, 999999999], "NO")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [50, 1000000001], [50, 1000000001], "NO")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [100000008, 100000008], [100000008, 100000008], "NO")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [100000007, 1000000000], [100000007, 1000000000], "NO")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [19, 1000000000], [19, 1000000000], "NO")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [-20, 1], [-4, 10], "YES")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [-3, 0], [-3, 0], "YES")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [50, 1000000002], [50, 1000000002], "NO")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [50, 1000000000], [50, 1000000000], "NO")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [25, 150], [25, 150], "NO")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [-5, -5], [-5, -5], "NO")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [25, 1000000001], [25, 1000000001], "NO")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [-4, 13], [-4, 13], "YES")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [8, 11], [13, 19], "NO")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [-4, 10], [-20, 20], "NO")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [-3, 100000009], [-3, 100000009], "NO")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [13, 19], [9, 11], "NO")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [-3, 100000008], [-3, 100000008], "NO")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [-20, 1], [-20, 1], "NO")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [-4, 19], [-4, 19], "YES")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [-7, 5], [0, 5], "YES")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [-4, 9], [-20, 20], "YES")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [8, 11], [8, 11], "YES")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [-20, 2], [-4, 10], "NO")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [0, 1000000002], [0, 1000000002], "NO")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [11, 1000000000], [11, 1000000000], "NO")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [-1000, -99], [-1000, -99], "NO")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [26, 26], [26, 26], "NO")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [1000000000, 1000000003], [1000000000, 1000000003], "YES")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1000000000, 1000000004], [1000000000, 1000000004], "NO")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [6, 25], [6, 25], "YES")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [-20, 11], [-20, 11], "YES")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [-11, 10], [-11, 10], "NO")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [100000009, 100000011], [100000009, 100000009], "NO")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [0, 11], [0, 11], "YES")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [100000009, 100000011], [100000009, 100000011], "YES")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [14, 100000009], [14, 100000009], "NO")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [-999, -101], [-999, -101], "NO")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [100000008, 100000009], [100000008, 100000009], "NO")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [-10, 151], [-10, 151], "NO")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [-1001, -1], [-1001, -1], "NO")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [-11, 1], [-11, 1], "NO")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [-100, 10], [-100, 10], "NO")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [149, 150], [149, 150], "NO")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [-4, 6], [-4, 6], "NO")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [-1000000000, -4], [-1000000000, -4], "NO")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [-10, -9], [-10, -9], "NO")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [-999, 151], [-999, 151], "NO")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [-100, -4], [-100, -4], "NO")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [26, 149], [26, 149], "NO")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [-4, 7], [-4, 7], "YES")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [13, 1000000000], [13, 1000000000], "NO")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [-2, 10], [-2, 10], "NO")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1000000000, 1000000001], [11, 1000000001], "NO")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [-9, 1], [-9, 1], "NO")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [-100, 0], [-100, 0], "NO")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [1, 1000000002], [1, 1000000002], "NO")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [-7, -5], [-7, -5], "YES")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [151, 1000000001], [151, 1000000001], "NO")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [-9, 11], [-9, 11], "NO")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [100000009, 100000009], [100000009, 100000009], "NO")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [13, 19], [13, 19], "NO")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [11, 50], [11, 50], "NO")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [-1000, 11], [-1000, 11], "NO")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [-100, 150], [-100, 150], "NO")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [1000000001, 1000000001], [1000000000, 1000000001], "NO")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [-7, -6], [-7, -6], "NO")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [100000011, 1000000002], [100000011, 1000000002], "NO")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [8, 1000000004], [8, 1000000004], "NO")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [-6, 50], [-6, 50], "NO")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [-1000, -2], [-1000, -2], "NO")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [-999999999, 1], [-999999999, 1], "NO")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [-19, 150], [-19, 150], "NO")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [-1002, -1000], [-1002, -1000], "YES")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [-9, 1000000001], [-9, 1000000001], "NO")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [-3, 24], [-3, 24], "NO")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [-2, 51], [-2, 51], "YES")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [-999999999, 50], [-999999999, 50], "NO")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [-998, 0], [-998, 0], "NO")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [48, 49], [48, 49], "NO")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [999999999, 1000000002], [999999999, 1000000002], "YES")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [14, 150], [14, 150], "NO")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [48, 999999999], [48, 999999999], "NO")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [100000008, 100000011], [100000008, 100000008], "NO")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [-7, -3], [-7, -3], "NO")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [-1000000000, -998], [-1000000000, -998], "NO")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [-998, -100], [-998, -100], "NO")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [27, 1000000001], [27, 1000000001], "NO")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [999999999, 1000000000], [999999999, 1000000000], "NO")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [-10, 9], [-10, 9], "YES")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [13, 20], [13, 20], "YES")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [-4, 27], [-4, 27], "YES")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [11, 1000000000], [-1000000000, 1000000001], "NO")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [-1, 51], [-1, 51], "NO")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [5, 100000011], [5, 100000011], "NO")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [27, 50], [27, 50], "YES")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [-20, 1000000000], [-20, 1000000000], "NO")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [-1, 11], [-1, 11], "NO")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [-20, 1], [-4, -4], "NO")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [5, 1000000002], [5, 1000000002], "NO")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [-999999999, 51], [-999999999, 51], "NO")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [100000010, 100000011], [100000010, 100000011], "NO")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [-3, 100000008], [-9, -2], "NO")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [999999998, 1000000002], [999999998, 1000000002], "NO")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [-19, 0], [-19, 0], "YES")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [-999, -2], [-999, -2], "YES")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [14, 19], [14, 19], "YES")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [-2, 11], [-2, 11], "YES")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [-999, -1], [-999, -1], "NO")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [-4, 28], [-4, 28], "NO")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [-6, -6], [-6, -6], "NO")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [-7, -4], [0, 5], "NO")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [-999999999, 0], [-999999999, 0], "NO")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [-99, 10], [-99, 10], "YES")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [-3, 2], [-9, -2], "NO")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [10, 13], [10, 13], "YES")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [-1000000000, 1000000001], [-1000000000, 1000000001], "NO")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [-5, 9], [-5, 9], "NO")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [0, 6], [0, 6], "NO")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [1000000000, 1000000000], [1000000000, 1000000000], "NO")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [-21, 2], [-21, 2], "YES")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [-4, 100000007], [-4, 100000007], "NO")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [13, 149], [13, 149], "NO")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [-7, -4], [-6, 5], "YES")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [20, 150], [20, 150], "NO")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [-5, 10], [-5, 10], "NO")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [-999999999, 20], [-999999999, 20], "NO")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [19, 151], [19, 151], "NO")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [48, 48], [48, 48], "NO")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [-21, 50], [-21, 50], "YES")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [-20, 2], [-4, -4], "NO")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [100000011, 100000011], [100000011, 100000011], "NO")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [-11, -10], [-11, -10], "NO")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [10, 27], [10, 27], "YES")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [-4, 10], [-20, 9], "YES")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [-998, 1], [-998, 1], "NO")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [-998, -5], [-998, -5], "NO")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [-999999998, -999999998], [-999999998, -999999998], "NO")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [-999, 24], [-999, 24], "NO")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [-21, 20], [-4, 10], "NO")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [-1001, 7], [-1001, 7], "NO")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [-10, -5], [-3, -1], "NO")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [-10, -5], [-3, 0], "NO")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [-1, 0], [0, 1], "NO")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [0, 1], [2, 3], "NO")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [0, 0], [1, 1], "NO")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [1, 6], [4, 10], "YES")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [0, 4], [-3, -1], "NO")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [-10, 7], [-20, 20], "YES")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [-8, -5], [-8, -5], "YES")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [-999999999, 1000000001], [1000000001, 1000000002], "NO")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [-1000, 7], [-20, 20], "NO")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [-1, 5], [-1, 5], "NO")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [-1001, -999], [-1001, -999], "YES")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [-8, -7], [-8, -7], "NO")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [-19, 20], [-19, 20], "NO")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [-8, -6], [-8, -6], "YES")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [-1001, 100000009], [-1001, 100000009], "NO")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [-1, 150], [-1, 150], "YES")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [-10, -8], [-10, -8], "YES")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [-1000, 1000000001], [-1000, 1000000001], "NO")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [-1001, 100000010], [-1001, 100000010], "NO")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [-999, 1000000000], [1, 1000000001], "NO")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [-6, 25], [-6, 25], "YES")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [-1000000000, 100000010], [-1000000000, 100000010], "NO")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [13, 13], [13, 13], "NO")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [-6, 19], [-6, 19], "NO")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [-1, 1000000002], [-1, 1000000002], "NO")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [-7, 149], [-7, 149], "NO")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [-999999999, 1000000000], [-8, 1000000001], "NO")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [-100, 50], [25, 151], "NO")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [25, 151], [25, 151], "NO")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [-99, 50], [25, 150], "NO")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [151, 151], [151, 151], "NO")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [-8, 1000000002], [-8, 1000000002], "NO")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [-9, 25], [-9, 25], "NO")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [-1, 50], [-1, 50], "NO")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [-999, 1000000000], [1000000000, 1000000001], "NO")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [1, 1000000001], [1, 1000000001], "NO")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [100000007, 100000007], [100000007, 100000007], "NO")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [1, 26], [1, 26], "NO")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [-10, 7], [-10, 7], "YES")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [-19, -19], [-19, -19], "NO")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [-999, 1000000000], [-999, 1000000000], "NO")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [-19, 149], [-19, 149], "NO")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [100000011, 1000000003], [100000011, 1000000003], "NO")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [-19, 25], [-19, 25], "NO")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [-999, 20], [-999, 20], "YES")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1000000001, 1000000002], [-999999999, 1000000001], "NO")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [23, 151], [23, 151], "NO")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [12, 100000007], [12, 100000007], "NO")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [-999999999, 1000000000], [-8, -8], "NO")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [7, 1000000000], [7, 1000000000], "NO")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [-8, 1000000001], [-999999999, 1000000000], "NO")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [0, 5], [-7, -5], "NO")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [-5, 19], [-5, 19], "NO")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [-19, 26], [-19, 26], "NO")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [-1001, 1000000002], [-1001, 1000000002], "NO")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [11, 100000007], [11, 100000007], "NO")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [13, 50], [13, 50], "YES")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [149, 149], [149, 149], "NO")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [-20, 26], [-20, 26], "NO")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [-9, -2], [-9, -2], "YES")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [11, 151], [11, 151], "NO")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [-10, 11], [-10, 11], "NO")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [-9, 24], [-9, 24], "NO")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [7, 7], [7, 7], "NO")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [0, 100000007], [0, 100000007], "YES")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [-999999999, 11], [-999999999, 11], "NO")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [-1002, -1001], [-1002, -1001], "NO")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [-3, 5], [-3, 5], "NO")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [-10, -10], [-10, -10], "NO")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [151, 152], [151, 152], "NO")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [-7, 151], [-7, 151], "NO")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [100000006, 100000007], [100000006, 100000007], "NO")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [-999999999, 1000000001], [-999999999, 1000000001], "NO")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [-2, 1000000002], [-2, 1000000002], "NO")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [8, 1000000000], [8, 1000000000], "NO")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [-2, 151], [-2, 151], "NO")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [-8, -8], [-8, -8], "NO")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [-1000000001, 1000000000], [1, 1000000001], "NO")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [100000010, 1000000002], [100000010, 1000000002], "NO")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [12, 50], [12, 50], "NO")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [100000009, 1000000002], [-999999999, 1000000001], "NO")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [-11, -8], [-11, -8], "YES")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [12, 100000006], [12, 100000006], "NO")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [12, 20], [12, 20], "NO")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [1000000000, 1000000002], [-999999999, 1000000001], "NO")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [-20, 10], [-20, 10], "NO")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [-1000000001, 20], [-1000000001, 20], "YES")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [11, 1000000001], [11, 1000000001], "NO")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1000000001, 1000000002], [1000000000, 1000000001], "NO")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [1000000002, 1000000002], [1000000000, 1000000001], "NO")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [20, 20], [20, 20], "NO")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [-11, -7], [-11, -7], "NO")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [-8, 1000000000], [-999999999, 1000000000], "NO")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [-1000000001, 100000008], [-1000000001, 100000008], "YES")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [-8, 100000011], [-8, 100000011], "NO")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [-10, 8], [-10, 8], "NO")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [-5, -1], [-5, -1], "NO")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [-9, 1000000001], [1000000001, 1000000002], "NO")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [-1000000000, 20], [-1000000000, 20], "NO")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [13, 14], [13, 14], "NO")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [-999999999, 1000000001], [1000000000, 1000000002], "NO")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [-8, 7], [-8, 7], "NO")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [12, 14], [12, 14], "YES")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [-1001, 100000011], [-1001, 100000011], "NO")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [150, 1000000002], [150, 1000000002], "NO")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [-2, 150], [-2, 150], "NO")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [100000007, 100000011], [100000007, 100000011], "NO")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [-2, 19], [-2, 19], "NO")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [-1000000000, -1001], [-1000000000, -1001], "NO")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [23, 50], [23, 50], "NO")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [-1002, -1002], [-1002, -1002], "NO")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [24, 150], [24, 150], "NO")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [999999999, 1000000000], [-8, 1000000001], "NO")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [-11, 1000000000], [-8, -8], "NO")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [-9, 12], [-9, 12], "NO")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [-1003, -1002], [-1003, -1002], "NO")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [-8, 1000000001], [-8, 1000000001], "YES")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [-11, 19], [-11, 19], "NO")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [-1000000000, 1000000000], [-999999999, -20], "NO")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [14, 149], [14, 149], "NO")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [12, 19], [12, 19], "YES")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [100000010, 100000012], [100000010, 100000012], "YES")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [100000009, 100000012], [100000009, 100000012], "YES")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [149, 100000008], [149, 100000008], "NO")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [11, 1000000002], [11, 1000000002], "NO")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [11, 23], [11, 23], "NO")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [14, 100000010], [14, 100000010], "NO")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [20, 21], [20, 21], "NO")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [150, 100000008], [150, 100000008], "NO")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [11, 12], [11, 12], "NO")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [151, 100000008], [151, 100000008], "NO")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [100000010, 1000000003], [100000010, 1000000003], "NO")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [-8, 25], [-8, 25], "NO")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [-7, -7], [-7, -7], "NO")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [-8, 1000000001], [1000000000, 1000000000], "NO")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [-6, 27], [-6, 27], "NO")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [-999, -11], [-999, -11], "NO")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [26, 100000007], [26, 100000007], "NO")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [-20, 50], [-20, 50], "NO")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [-7, 1000000002], [-7, 1000000002], "YES")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [-1000, 1000000000], [-1000, 1000000000], "NO")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [-1000, -999], [-999, -999], "NO")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [-9, 1000000001], [-999999999, 1000000000], "YES")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [-1000, 100000009], [-1000, 100000009], "NO")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [-999, 26], [-999, 26], "NO")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [-1, 19], [-1, 19], "NO")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [-6, 18], [-6, 18], "NO")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [-8, -8], [-999999999, 1000000000], "NO")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [-7, 100000007], [-7, 100000007], "NO")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [-999999999, 1000000001], [13, 1000000002], "NO")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [24, 24], [24, 24], "NO")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [-999, 1000000000], [0, 1000000001], "NO")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [-11, 1000000002], [-11, 1000000002], "NO")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [18, 18], [18, 18], "NO")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [8, 50], [8, 50], "NO")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [-6, -5], [-6, -5], "NO")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [-8, 1000000001], [999999999, 1000000000], "NO")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [-10, 10], [-20, 0], "NO")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [50, 151], [50, 151], "YES")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [-11, 20], [-11, 20], "YES")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [10, 149], [10, 149], "YES")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [-20, 1000000002], [-20, 1000000002], "NO")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [-100, 100000009], [-100, 100000009], "NO")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [-999, 100000011], [-999, 100000011], "NO")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [-1000, 12], [-1000, 12], "NO")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [50, 100000009], [50, 100000009], "YES")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [-5, 14], [-5, 14], "YES")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [-6, 149], [-6, 149], "NO")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [27, 149], [27, 149], "NO")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [150, 1000000000], [150, 1000000000], "NO")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [-2, 12], [-2, 12], "NO")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [-1000, 151], [-1000, 151], "YES")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [-5, 1000000002], [-5, 1000000002], "YES")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [1000000001, 1000000002], [-999999999, 999999999], "NO")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [-1000000000, -999999999], [-1000000000, -999999999], "NO")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [-1000000001, 13], [-1000000001, 13], "NO")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [-7, 11], [-7, 11], "NO")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [-6, 147], [-6, 147], "NO")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [-100, 149], [-100, 149], "NO")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [-1000000001, -3], [-1000000001, -3], "NO")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [-2, 1000000001], [-2, 1000000001], "NO")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [-1003, -7], [-1003, -7], "NO")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [-1000000000, 1000000001], [-999999999, 1000000000], "NO")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [-19, 13], [-19, 13], "NO")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [-8, 1000000000], [-8, 1000000000], "NO")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [-8, 11], [-8, 11], "YES")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [-999, -998], [-999, -998], "NO")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [-1002, -5], [-1002, -5], "YES")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [-11, -11], [-11, -11], "NO")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [-999, 100000007], [-999, 100000007], "NO")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [49, 151], [49, 151], "NO")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [-1000000000, 100000011], [-1000000000, 100000011], "NO")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [-1000000000, 100000008], [-1000000000, 100000008], "NO")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [14, 14], [14, 14], "NO")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [-8, 1000000001], [-1000000000, 1000000000], "NO")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [-9, 1000000000], [-9, 1000000000], "YES")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [11, 22], [11, 22], "YES")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-9, -8], [-9, -8], "NO")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [14, 50], [14, 50], "NO")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [-1000000001, 1000000000], [-1000000001, 1000000000], "NO")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [100000007, 1000000002], [100000007, 1000000002], "NO")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [50, 149], [50, 149], "NO")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [-2, 21], [-2, 21], "YES")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [14, 151], [14, 151], "YES")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [-1000, -998], [-1000, -998], "YES")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [-1000000000, 1000000000], [1, 21], "NO")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [-3, 18], [-3, 18], "NO")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [-999999998, 1000000000], [-8, 1000000001], "NO")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [-3, 21], [-3, 21], "NO")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [-999999999, 19], [-999999999, 19], "NO")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [25, 100000007], [25, 100000007], "NO")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [-999, 21], [-999, 21], "NO")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [4, 5], [4, 5], "NO")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [6, 8], [6, 8], "YES")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [49, 1000000001], [49, 1000000001], "NO")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [100000009, 1000000002], [-999999999, 1000000002], "NO")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [-998, -998], [-998, -998], "NO")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [-1001, 19], [-1001, 19], "NO")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [-1003, 1000000001], [-1003, 1000000001], "NO")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [-999, 19], [-999, 19], "NO")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [100000009, 1000000001], [100000009, 1000000001], "NO")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [-19, 49], [-19, 49], "NO")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [21, 21], [21, 21], "NO")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [-999999999, 1000000002], [-999999999, 1000000002], "NO")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [-1, 151], [-1, 151], "NO")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [4, 1000000001], [999999999, 1000000001], "YES")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [-999999998, -7], [-999999998, -7], "NO")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [-1000000001, 1000000000], [0, 1000000001], "NO")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [-6, 150], [-6, 150], "NO")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [-1000000000, -1000000000], [-1000000000, -1000000000], "NO")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [-1000, 26], [-1000, 26], "NO")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [-99, -1], [-99, -1], "NO")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [-9, 100000012], [-9, 100000012], "NO")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [-11, 27], [-11, 27], "NO")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [21, 23], [21, 23], "YES")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [15, 100000010], [15, 100000010], "NO")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [20, 1000000002], [20, 1000000002], "NO")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [-999, 153], [-999, 153], "NO")
    puts "ok 586 HEP_OK_TOKEN"
  end
end
