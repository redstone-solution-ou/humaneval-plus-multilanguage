require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = monotonic?(numbers)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [1, 2, 4, 10], true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 2, 4, 20], true)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 20, 4, 10], false)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [4, 1, 0, -10], true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [4, 1, 1, 0], true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1, 2, 3, 2, 5, 60], false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [1, 2, 3, 4, 5, 60], true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [9, 9, 9, 9], true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [10, 9, 8, 7, 6], true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [1, 1, 1, 1, 1], true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [-5, -7, -9, -11], true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [1, 1, 2, 3, 3, 3, 4, 5], true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [5, 4, 3, 3, 3, 2, 1, 1], true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, 1, 1, 2, 1, 1, 1], false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [1, 1, 1, 1], true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, 2, 2, 3], true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [3, 2, 2, 1], true)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [1, 3, 2, 4], false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [3, 4, 4], true)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [2], true)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [5, 1, 1, -7, 1, 5], false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [2, 1, 2], false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 1], true)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [1, 1, 1], true)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [5, 1, -7, -9, 1, 5, 5], false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [5, 1, -7, -9, 1, 5], false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [10, 9, 8, 6], true)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [-5, -7, -9, -9, -11], true)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [-7, -9, 1, 5], false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [10, 9, 8, 7, 7], true)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [5, 4, 3, 3, 3, 2, 1], true)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [5, 1, -9, 1, 5], false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [10, -11, 9, 8, 7, 6, 6], false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [10, 1, 1], true)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [5, 1, -10, -7, -9, 1, 2, 5], false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [1], true)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [-7, -9, 1, 3, -9, 5], false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [1, 1, 1, 2, 1, 1, 1, 1], false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [7, 1, 1, 1], true)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [-7, -9, -11], true)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [5, 4, 3, 3, 2, 1], true)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [10, 9, 8, 7, 7, 7, 7], true)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [5, 1, -10, -9, 1, 2, 5], false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [3, 2, 7, 4, 2], false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [-7, -9, 1], false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [5, 1, -10, 7, -9, 1, 2, 5], false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [3, 2, 6, 7, 2, 6], false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 1, 5, 1, 1, 1], false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [-5, -7, -11, -11], true)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [3, 6, 2, 6, 7, 2], false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [5, 4, 3, 3, 3, 2, 4], false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [10, 9, 8, 7, 7, 7, 7, 7], true)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [3, 2, 6, 1, 7, 2], false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [1, 1, 1, 1, 2, 1, 1], false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [1, 2, 2, 7], true)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [3, -7, -11, -7, -11, -11], false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [1, 1, 1, 2, 2, 1, 1], false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [-5, -9, -11, -11], true)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [5, 5, 1, 1, -7, -7], true)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [-7, -10, -11], true)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [4, 5, 3, 3, 3, 4], false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 0, 1], false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [1, 1, 1, 1, 2, 1, 1, 1], false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 1, 1, 2, 1, 1], false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [2, 5, 4, 3, 3, 3, 2, 1, 1], false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [2, 2], true)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [-7, -9, 1, -9, 5], false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [4, 5, 3, 3, 3, 4, 3], false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [5, 3, 3, 3, 3], true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [9, -7, 1], false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [1, 1, 4, 1], false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [1, 1, 1, 2, 1, 3, 1], false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [1, 8], true)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [3, 1, 3, 2, 3], false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [5, 4, 6, 3, 2, 2, 1], false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [5, 4, 3, 3, 7, 2, 1], false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [], true)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [2, 1, 2, 2, 7, 7], false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [2, 1, 2, 2], false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [5, 4, 3, 1, 1, 3], false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, 1, -7, 1, 1, 2, 1, 1, 1], false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [1, 0, 1, 1, 1], false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [5, 1, -7, -9, 1, 6], false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [5, 4, 6, 3, 2, 2, 5, 5], false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [-11, 2, 7, 4, 2], false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [5, 1, -10, 7, -9, 1, 2, 5, 1], false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [10, 10, 8, 0, 7, 7], false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [65.42404804168314, -27.467401242304092, 1.1695217804835494, -88.22454119231631, -43.03246997899461, 6.289214420714728, 62.246881897996445, -27.613728995144186, -89.64771597158368, 91.94959500461121], false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [-11, -7, -9, -11], false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [-5, -9, -11], true)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [-11, -7, -9, -11, -11], false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [5, 1, 1, 0, 1, 5], false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [-11, 0, 10, 1, 1, 10], false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [10, 9, 8, 7, 11, 6], false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [9, -7, 1, 9], false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [9, -7, 1, 9, 9, -7], false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [2, -7, -11, -11], true)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [11, -7, 1, 1], false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [10, 9, 8, 7, 8, 7, 7, 7], false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [1, 2, 1, -7, 2, 1, 2, 1, 1, 1], false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [1, 1, 1, 1, 1, 1], true)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [1, 2, 3, 4, 5, 4, 3, 2, 1], false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [5, 4, 3, 2, 1, 2, 3, 4, 5], false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [1, 3, 5, 4, 4, 6], false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [2, 2, 2, 1, 1, 1], true)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [10, 2, 5, 3, 2, 6, 9, 7, 5, 4], false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [2, 2, 1, 1, 1, 1, 4, 4, 4], false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [5, 4, 3, 2, 1, 1, 1, 2, 3, 4, 5], false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 1, 3, 3, 2, 2, 4, 4], false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [-2, -1, 0, 1, 2, 1, 0, -1, -2], false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [1, 3, 4, 5, 4, 3, 2, 1], false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [2, 2, 2, 1, -2, 1], false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 1, 3, 3, 2, 2, 4, 5, 4], false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [1, 1, 3, 3, 2, 2, 4, 4, 4], false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [2, 2, 1, 1, 1, 1, 4, 4, 6], false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [2, 2, 1, 1, 2, 1, 1, 4, 4, 4], false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [2, 2, 2, -2, 1], false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [5, 2, 4, 3, 1, 2, 3, 4, 3, 5], false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [2, 2, 1, 1, 2, 1, 1, 4, 4, 4, 1], false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 3, 4, 6, 4, 3, 2, 1, 2], false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 4, 1], false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [5, 4, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 1, 3, 5, 4, 4, 6], false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [2, 2, 1, 1, 2, 0, 1, 4, 4, 4], false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 3, 4, 6, 4, 3, 2, 1, 2, 1], false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [1, 1, 3, 5, 4, 5, 6, 5], false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [1, 3, 5, 4, 4, 6, 4], false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [2, 2, 2, -2, 1, 1], false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [2, 2, 1, 1, 1, 1, 4, 4, 6, 1], false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [2, 2, 2, -2, 1, 0, 1], false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [10, 3, 5, 3, 2, 6, 9, 7, 5, 4], false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [2, 2, 1, 1, 1, 1, 4, 4, 6, 7], false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [2, 2, 2, 1, -2, 1, 3, 2], false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 3, 4, 5, 4, 3, 2, 1, -1, 5], false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [2, 2, 2, -2, 1, 0, 3, 1], false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [5, 4, 10, 2, 1, 1, 1, 2, 3, 4, 2], false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [5, 4, 3, 2, 1, 1, 1, 2, 3, 4, 5, 3], false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [2, 2, 1, 1, 1, 1, 4, 4, 0, 6, 7, 7], false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [1, 2, 3, 3, 2, 2, 4, 4], false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [0, 1, 0, 0, 1, 1, 1], false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [1, 1, 3, 3, 2, 4, 5, 4, 5], false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [2, 2, 1, 1, 2, 1, 1, 4, 4, 6, 7], false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [2, 2, 6, 1, 1, 2, 1, 1, 4, 4, 4], false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [10, 3, 5, 3, 2, 9, 7, 5, 4], false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [1, 1, 3, 5, 4, 5, 0, 5], false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [2, 2, 2, -2, 0, 0, 3, 1], false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [2, 2, 1, 2, 2, 1, 4, 4, 4, 1], false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [2, 2, 2, 1, 1, 1, 1], true)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [5, 4, 10, 2, 1, 1, 3, 1, 2, 3, 4, 5, 2], false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [5, 4, 10, 2, 1, 2, 3, 4, 1, 2, 3, 4, 5, 2], false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [2, 2, 6, 1, 2, 2, 1, 1, 7, 4, 4, 4, 2], false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [10, 3, 5, 3, 2, 6, 9, -1, 5, 4], false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [5, 2, 4, 3, 1, 2, 3, 4, 3, 5, 4], false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [5, 4, 10, 10, 2, 1, 1, 1, 2, 3, 4, 1], false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [2, 2, 1, 0, 1], false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [2, 2, 1, -1, 10, 2], false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [2, 2, 1, 1, 2, 1, 3, 1, 4, 4, 5], false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [5, 2, 4, 3, 1, 2, 3, 4, 3, 5, 3], false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [5, 2, 4, 3, 1, 3, 5, 5, 3, 5, 4], false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [5, 4, 3, 2, 1, 1, 10, 1, 2, 3, -1, 5], false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 4, 1, 3], false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 3, 4, 5, 4, 3, 2, 1, -1, -1, 5], false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [2, 2, 2, -1, -2, 1, 1], false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [2, 9, 9, 4, 0, 0, 3, 1], false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [0, 1, 0, 0, 1, 1, 1, 1], false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [1, 3, 4, 3, 4, 6, 4], false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, 4, 3, 5, 4, 5, 6, 5], false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [0, 1, 0, 1, 1, 1, 1], false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [2, 2, 2, -2, 0, 0, 3, 1, 2], false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [5, 4, 3, 2, 1, 3, 1, 1, 2, 3, 4, 5], false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [5, 4, 3, 2, -2, 1, 1, 1, 2, 3, 4, 5], false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [5, 4, 3, 2, 1, 1, 10, 1, 2, 3, -1, 5, 5], false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [1, 3, 5, 6, 4, 4, 6, 4], false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [2, 2, 1, 2, 1, 1, 10, 4, 4, 1], false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, 1, 3, 5, 4, -2, 0, 5], false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [2, 2, 1, 1, 2, 1, 3, 3, 1, 4, 4, 5], false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [2, 2, 1, -2, 1, 3, 2], false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [2, 2, 1, 1, 1, 4, 4, 6, 4], false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [-2, 2, 9, 1, 1, 9], false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 3, 4, 5, 3, 2, 1, 5], false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [1, 3, 4, 5, 7, 3, 2, 1, -1, 5], false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 11, 4, 5, 2, 4, 1, 3], false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [2, 2, 1, 1, 1, 1, 4, 6, 7], false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [2, 2, 1, 1, 2, 1, 3, 1, 4, 4, 5, 3], false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [2, 2, 1, -2, 1], false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [5, 2, 4, 4, 3, 1, 3, 5, 5, 3, 5, 4], false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [5, 4, 3, 2, -2, 1, 4, 1, 1, 2, 3, 4, 5], false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, 2, 4, 5, 4, 3, 2, 1, -1, 5, 1], false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [2, 2, 2, 1, 1, 2, 1, 1, 1], false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [1, 1, 3, 3, 2, 4, 4], false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [2, 2, 2, 2, -2, 1], false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [5, 4, 3, 10, 2, 1, -2, 2, 3, 4, 5, 2], false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [1, 1, 2, 5, 5, 5, 0, 5], false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [2, 2, 1, 1, 1, 1, 4, 4, 0, 7], false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [2, 2, 2, -2, 0, 3, 1, 2], false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 3, 4, 5, 4, 3, 2, 1, 1], false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [2, 2, -2, 1, 1, 2, 0], false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 3, 4, 5, 4, 0, 3, 2], false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [5, 3, 2, 1, 1, 10, 1, 2, 3, -1, 5, 5], false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [2, 1, 1, 1, 4, 6], false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [5, 4, 3, 10, 2, -2, 1, 1, 1, 2, 3, 4, 5], false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [2, 5, 2, 2, 1, 2, 1], false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [2, 2, 1, 1, 1, 4, 6, 7], false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [1, 3, 1, 4, 5, 3, 2, 1, 5], false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [9, 9, 4, 0, 0, 3, 1, 9], false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [4, 2, 1, 1, 1, 1, 4, 4, 6, 1], false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [2, 2, 1, 1, 1, 1, 4, 4, 6, 5, 2], false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [5, 4, 3, 10, 2, 1, 1, 3, 4, 5, 2], false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [2, -2, 5, 2, 2, 1, 2, 1], false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [0, 1, 0, 1, 1, 1, 1, 1], false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [2, 2, 1, 1, 1, 4, 5, 4, 6, 4], false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [0, 1, 0, 1, 1, 1], false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [2, 2, 2, 1, -2, 1, 2], false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 5], false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [0, 1, 1, 0, 1, 1, 1, 1, 0], false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [6, 5, 2, 2, 1, 2, 1, 2], false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [2, 9, 9, 5, 0, 0, 3, 1], false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [2, 1, 3, 5, -1, 4, 6, -2, 0, 5], false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 1, 3, 5, 4, 7, 0, 5, 4], false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [5, 4, 3, 2, 1, 2, 4, 5], false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [1, 1, 3, 2, 2, 4, 5, 4, 5], false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [2, 2, 1, 1, 1, -2, 4, 4, 6], false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [1, 1, 3, 5, 4, 4, 6, 1], false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [2, 2, 1, 6, 1, 2, 1, 1, 4, 4, 4, 1], false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [2, 2, 4, 5, 4, 3, 2, 1, -1, 1, 5, 4], false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [0, 1, 1, 0, 1, 1, 0, 1, 0, 0], false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, 1, 3, 3, 2, 5, 4, 5, 1], false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [2, 2, 1, -2, 1, 3, 2, -2], false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [2, 9, 9, 4, 0, 0, 3, 11, 9], false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [2, 1, -1, 10, 2, 10], false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [1, 2, 4, 5, 4, 3, 2, 1], false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 5, 2, 5], false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [2, 2, 1, 1, 1, 1, 4, 4, 11], false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1, 1, 3, 3, 2, 4, 5, 4, 5, 5], false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, 3, 4, 5, -2, 3, 2, 1, -1, -1, 5], false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [1, 3, 4, 5, 4, 3, 2, 1, 6, 5, 2, 2], false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [0, 0, 0, 1, 1, 1, 1], true)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [5, 4, 3, 2, -2, 1, 9, 1, 1, 2, 3, 4, 5], false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [2, 2, 1, 1, 1, 4, 4, 11], false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [5, 4, 10, 2, 1, 1, 2, 3, 3, 4, 2], false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [1, 3, 4, 5, 4, 3, 2, 1, 0, -1, 5], false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [5, 4, 3, 10, 2, 0, 1, 2, 3, 4, 5, 2], false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [5, 4, 10, 2, 1, 2, 3, 4, 1, 0, 2, 3, 4, 5, 2], false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [2, 2, -2, 0, 3, 1, 2, 0, 1], false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [2, 2, 1, -2, 3, 2, -2, -2], false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [2, 2, -2, 0, 3, 1, 2], false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [9, 9, 4, 0, 0, 3, 1], false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 5, 2, 5, 2], false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [5, 4, 3, 2, 1, 1, 2, 3, 4, 5, 1], false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [1, 3, 4, 5, 3, 2, 1, 5, 2], false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [1, 1, 3, 5, 4, 7, 0, 5, 4, 4], false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [0, 0, 1, 1, 1, 1, 1, 1, 1], true)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 4, 5], false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [2, 1, 1, 1, 4, 6, 1], false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [5, 4, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 1], false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [2, 2, 1, 1, 1, 4, 5, 4, 6, 4, 2], false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [1, 1, 3, 2, 4, 4], false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [5, 4, 3, 11, 2, 3, -2, 4, 4, 5], false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [1, 3, 4, 5, 0, 4, 3, 2, 1, 6, 5, 2, 2], false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [4, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, -2, 2, 4, 5], false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [9, 9, 4, 0, 0, 3, 1, 9, 1], false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [1, 1, 3, 3, 11, 2, 2, 3, 4, 4], false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [4, 3, 10, 2, 1, -2, 2, 3, 4, 5, 2, 10], false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 1, 3, 3, 11, 2, 2, 3, 4, 4, 2], false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [2, 2, 1, 2, 2, 1, 4, 4, 4, 5], false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [10, 2, 5, 3, 2, 6, 9, 7, 7, 4], false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [5, 2, 4, 3, 3, 5, 5, 3, 5, 4], false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [1, 2, 4, 3, 1, 2, 3, 3, 5], false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [1, 2, 9, 9, 5, 0, 0, 3], false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [2, 2, 1, 1, 1, -2, 7, 4, 6], false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1, 3, 4, 5, 2, 2, 1, 5], false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [1, 3, 4, 5, 0, 4, 3, 2, 1, 1, 6, 5, 2, 2], false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [2, 2, 2, -2, -1, 1], false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [5, 2, 4, 4, 3, 1, 3, 5, 5, 3, 5, 4, 4, 5], false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [1, 3, 5, 4, 4, 5, 4, 3, 2, 1], false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [5, 4, 3, 10, 2, 1, 1, 3, 4, 5, 2, 4], false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 2, 2], false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [2, 2, 1, 1, 1, 4, 5, 4, 4], false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [5, 4, 3, 10, 3, 2, 1, 1, 1, 2, 3, 11, 4, 5, 2, 4, 1, 3], false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [5, 4, 3, 2, 1, 1, 2, 3, 4, 5, 2, 11, 5, 2], false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [5, 2, 4, 3, 5, 5, 3, 5, 4], false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [2, 9, 4, 0, 0, 3, 1], false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [2, 2, 1, -2, 1, 2], false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [2, 2, 1, 1, 1, 1, 1, 4, 4, 6, 7], false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [5, 3, 3, 0, 2, 1, 1, 10, 1, 2, 3, -1, 5, 5], false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [-2, 5, 2, 2, 1, 2, 1], false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [-2, -1, 0, 1, 1, 0, -1, -2], false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1], false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [9, 9, 4, 0, 0, 3, 1, 9, 1, 0], false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [2, 1, -2, 1, 3, 2], false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, 3, 5, 4, 4, 6, 5], false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [0, 1, 1, 0, 1, 1, 1, 1, 0, 1], false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [2, 2, 2, -1, -2, 1, 1, 1], false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [2, 2, 2, 1, -2, 1, 3, 2, 2], false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [1, 1, 3, 5, 5, 4, 7, 5, 4, 6, 4], false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [1, 3, 4, 5, 4, 5, 2, 1], false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [5, 4, 3, 10, 9, 3, 2, 1, 1, 1, 2, 3, 12, 4, 5, 2, 4, 1, 3, 2], false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [2, 1, 1, 1, 4, 6, 1, 1], false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [5, 4, 3, 5, -2, 2, 1, 1, 2, 3, 4, 5, 2, 2], false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [2, -1, 2, 2, -1, -2, 1, 2], false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [5, 4, 3, 10, 2, 0, 1, 3, 3, 4, 5, 2], false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [1, 1, 3, 3, 2, 2, 11, 4, 4, 4], false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [10, 9, 1, 1, 9], false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [9, 9, 4, 9, 0, 3, 1, 9, 1], false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [2, 2, 2, -2, 1, 2], false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [1, 3, -2, 4, 5, 7, 3, 2, 1, 5, -1, 5], false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [1, 3, 4, 3, 4, 4, 3], false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [10, 3, 4, 3, 2, 6, 9, 7, 5, 4, 3], false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [5, 1, 3, 10, 2, 1, 1, 1, 2, 3, 4, 2, 5], false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [1, 1, 5, 5, 5], true)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [2, 2, 1, 1, 1, 1, 4, 3, 4, 0, 6, 7], false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, 3, 4, 5, 4, 3, 2], false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [2, -2, 5, 2, 2, 1, 4, 2, 1, 5], false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, 3, 4, 6, 4, 3, 2, 1, -1, 5], false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [2, 1, 1, 1, 4, 1], false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [5, 4, 10, 2, 1, 1, 1, 2, 3, 4, 2, 1], false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [0, 1, 0, 0, 0, 1, 1, 1, 1, 1], false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [5, 4, 10, 2, 1, 1, 3, 1, 2, 3, 4, 6, 2], false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [5, 2, 0, 4, 4, 3, 1, 3, 5, 5, 3, 5, 4, 4, 5], false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [1, 1, 5, 4, 5, 0, 5], false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [5, 4, 3, 10, 2, -2, 1, 1, 6, 1, 2, 3, 4, 5], false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [5, 4, 3, 2, -2, 6, 0, 1, 2, 3, 4, 5], false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [5, 4, 3, 10, 2, 0, 1, 2, 3, 4, 5, 0], false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [5, 1, 1, 1, -2, 7, 4, 6], false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [1, 1, 3, 3, 2, 4, 5, 4, 5, 1], false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [5, 4, 10, 2, 1, 1, 3, 1, 2, 2, 4, 5, 2], false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [2, 2, 1, 2, 1, 1, 4, 4, 6, 7], false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [2, 2, 1, -2, -2, 1], false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [-1, -1, 0, 1, 1, 0, -1, -2], false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [2, 5, 9, 9, 4, 0, 0, 3, 1, 2, 9], false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [5, 4, 3, 2, -2, 1, 4, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [5, 4, 10, 2, 1, 1, 3, 1, 2, 3, 4, -2, 6, 2, 2, 2], false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [1, 3, 5, 4, 4, 5], false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 5, 2, 5, 1], false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [2, 2, 1, 1, 1, 1, 4, 4, 0, 7, 4], false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [2, 2, 1, 1, 2, 1, 1, 4, 4, 4, 4], false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [2, 2, 1, 2, 2, 1, 4, 4, 1, 1], false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [2, 1, 1, 1, 4, 6, 6, 6], false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [-1, -1, 0, 1, 1, 0, -1], false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [5, 4, 10, 5, 2, 1, 1, 1, 2, 3, 4, 2, 1], false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [5, 4, 10, 2, 1, 1, 1, 2, 2, 4, 5, 2, 4], false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [2, 2, -2, 1, 7, 2, 1, 1, 1], false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 2], false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [2, 2, 1, 1, 2, 0, 1, 4, 4, 4, 1], false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [2, 2, 1, 1, 2, 3, 3, 1, 4, 4, 5, 3, 3], false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [5, 4, 3, 2, 1, 3, 1, 1, 3, 4, 5], false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [5, 4, 10, 2, 1, 9, 2, 3, 4, 1, 0, 2, 3, -2, 4, 5, 2, 1], false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [4, 3, 10, 0, 1, 3, 3, 4, 5, 2, 4], false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [5, 4, 10, 2, 1, 1, 3, 1, 2, 0, 3, 4, 6, 2], false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [1, 1, 3, 3, 2, 4, 5, 4, 5, 1, 3], false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [4, 2, 1, -2, 1, 2], false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [1, 3, 4, 5, 4, 3, 2, 2, 1, -1, 5], false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [5, 3, 2, -2, 1, 1, 1, 2, 3, 4, 5, 1], false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [2, 1, 1, 1, 4, 6, 6, 6, 6], false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [2, -1, 2, 2, -2, 1, 2, 1], false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [2, 6, 1, 2, 2, 1, 1, 7, 4, 4, 4, 2], false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [0, 1, 1, 0, 1, 1, 1, 1, 0, 1, 0], false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [5, 2, 3, 1, 2, 3, -1, 4, 3, 5, 3], false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [5, 4, 10, 5, 2, 1, 1, 1, 2, 3, 4, 2, 1, 4], false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [5, 4, 10, 2, 1, 1, 1, 3, 1, 2, 2, 4, 5, 2], false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [2, 1, 2, 2, 1, 4, 4, 4, 5], false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [1, 1, 3, 2, 5, 4, 5, 1], false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [5, 5, 10, 2, 1, 1, 11, 2, 2, 4, 5, 2, 4], false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [2, -1, -1, 2, 2, -1, -2, 1, 2], false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [1, 3, 5, 4, 4, 5, 4, 3, 2, 5, 1], false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [1, 3, 1, 4, 5, 3, 2, 1, 5, 5], false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [5, 3, 3, 0, 2, 1, 1, 10, 1, 2, 3, 5, 5], false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [0, 0, 1, 1, 1, 0, 1, 1, 1, 1], false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [1, 3, 4, 5, 4, 3, 2, 1, 3], false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [2, 2, -2, 1, 7, 2, -2, 1, 1], false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [5, 4, 10, 2, 1, 1, 3, 1, 2, 2, 4, 5, 2, 1], false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [5, 4, 3, 10, 2, 1, -2, 2, 3, 4, 5, 2, 4], false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [2, 2, 1, 1, 1, 1, 4, 4, 6, 1, 4], false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [5, 4, 3, 10, 3, 1, 1, 1, 2, 3, 4, 5, 2, 4, 5], false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 10, 5, 2, 4, 1, 3], false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 3, 4, 2, 4, 1, 3], false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [7, 4, 0, 0, 3, 1, 9, 1, 1, 9], false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [2, 2, 4, 5, 3, 2, 1, -1, 1, 5, 4, 1], false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [2, 2, 1, 1, 2, 12, 1, 1, 4, 4, 4, 4, 2, 1], false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [2, -1, 2, 2, -2, 1, 0, 1], false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [2, 5, 3, 2, 6, 9, 7, 7, 4], false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [1, 3, 4, 5, 4, 3, 2, 1, 10, -1, 5], false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1], false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [2, 1, 1, 1, 4, 6, 9, 1, 1, 1], false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [3, 1, 4, 5, 3, 2, 1, 5, 5, 1], false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [1, 1, 3, 5, 4, 4, 6, 12, 1, 2], false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [0, 1, 0, 1, 1, 1, 1, 0], false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [0, 3, 4, 5, 0, 4, 3, 2, 1, 6, 5, 2, 2, 4], false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [5, 4, 10, 2, 5, 9, 2, 3, 4, 1, 0, 2, 3, -2, 4, 5, 2, 1], false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [2, 2, 1, 1, 1, 4, 4, 6, 7], false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [2, 2, 1, 1, 1, 4, 5, 4, 4, 5], false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [2, 2, 1, 2, 1, 1, 4, 4, 6, 7, 6], false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1, 3, 4, 5, 4, 3, 2, 2, 1, -1, 5, 3], false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [1, 3, 4, 5, 4, 2, 1, 5, 5], false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [5, 4, 10, 2, 1, 1, 3, 1, 2, 4, -2, 6, 2, 2, 2], false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 11, 4, 5, 2, 4, 1, 3, 4], false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [0, 1, 0, 1, 1, 0, 1, 1, 0], false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [2, 2, 1, 1, 1, 1, 4, 4, 6, 7, 1], false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [2, -2, 0, 3, 1, 6, 2], false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [2, 3, -1, 2, 2, -2, 1, 0, 1], false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [0, 1, 1, 0, 1, 1, 1, 0, 1], false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [5, 4, 10, 2, 1, 1, 3, 1, 2, 4, -2, 6, 2, 2, 2, 2], false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [5, 4, 10, 5, 3, 2, 1, 1, 1, 2, 3, 4, 2, 1, 4], false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [5, 2, 4, 3, 1, 0, 3, 4, 3, 5, 3], false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [5, 4, 3, 2, -2, 1, 4, 1, 1, 2, 3, 4, 12, 5], false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [2, 2, 1, 3, 1, 1, 4, 3, 4, 0, 6, 7], false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [2, 1, 1, 1, 4, 4, 11], false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [4, 4, 3, 10, 2, 1, 1, 1, 5, 2, 9, 4, 5, -2, 2, 4, 5], false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [0, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1], false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [2, 2, 12, 1, 2, 2, 1, 1, 7, 4, 4, 4, 2], false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [2, 2, 2, -1, -2, 2, 1, 1], false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [1, 1, 3, 3, 2, 2, 11, 4, 4, 4, 4], false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 0, 1, 0, 0, 1, 1, 1], false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [10, 5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [5, 2, 3, 1, 2, 3, -1, 4, 3, 5, 3, 5], false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [1, 2, 3, 3, 2, 2, 4, 4, 1], false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [1, 1, 0, 1, 1, 1], false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [5, 6, 2, 1, 2, 3, 4, 1, 2, 3, 4, 5, 2], false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [1, 1, 3, 2, 2, 11, 4, 4], false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [5, 2, 4, 3, 5, 1, 2, 3, 4, 3, 5, 4], false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [5, 1, 3, 5, 4, 4, 6, 1], false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [1, 5, 0, 4, 6, 10, 2, 1, 1, 1, 2, 3, 4, 2], false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [5, 4, 4, 3, 10, 2, 1, 1, 3, 4, 5, 2], false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [2, 2, 1, -2, 3, 2, -2, -2, -2, 3, -2], false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [4, 3, 11, 2, 3, -2, 4, 5, 0, 5], false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [1, 12, 1, 3, 3, 2, 5, 5, 4, 5, 1], false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [3, 2, -2, 0, 3, 1, 2, 0, 1, 7], false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [1, 2, 3, 3, 2, 2, 3, 4, 4], false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [2, 2, 2, 1, -2, 0], false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [1, 2, 4, 5, 3, 3, 2, 1, -1, 5, 4], false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [5, 4, 10, 2, 1, 1, 1, 1, 2, 2, 4, 5, 2, 1], false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [2, 2, 1, 1, 1, 1, 4, 7, 7], false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [-2, 5, 2, 2, 1, 2, 1, 5], false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [2, 2, 1, 1, 4, 5, 4, 6, 4], false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [-2, -1, 0, 1, 1, -1, -1, -2], false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [2, 2, -2, 1, 7, 2, 1, 1, 1, 1], false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [2, 2, 2, 1, -2, 1, 1], false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [2, 2, 1, 1, 1, 1, 4, 4, 1], false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [5, 4, 3, 10, 2, 1, 1, 1, 2, 3, 11, 4, 5, 2, 4, 1, 3, 1], false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, 1, 3, 3, 2, 5, -2, 5, 1], false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [2, 2, 12, 1, 2, 2, 1, 1, 7, 7, 4, 4, 2, 4, 2], false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [1, 3, 5, 4, 4, 3, 5], false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [2, 1, 1, 10, 2, 10], false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [6, 4, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [0, 1, 1, 0, 1, 1, 1, 0, 1, 0], false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [2, 5, 2, 2, 1, 2], false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [-2, 5, 2, 2, 1, 1], false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [3, 1, 1, 1, 4, 6, 6], false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [1, 3, 4, 5, 3, 2, 1, -1, -1, 5], false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [-2, 5, 2, 2, 1, 2, 1, 2], false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [1, 3, 4, 5, 0, 4, 3, 2, 4, 1, 6, 3, 5, 2, 2], false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [2, 2, 1, 1, 1, 1, 4, 4, 6, 5, 2, 6, 2], false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [5, 4, 3, 10, 2, 1, 1, 1, 3, 2, 3, 3, 4, 2, 4, 1, 3, 4], false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [2, -1, 2, 2, -2, 1, 1, 1], false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [1, 1, 5, 5, 4], false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [1, 2, 10, 9, 9, 5, 0, 0, 3], false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [1, 3, 4, 6, 9, 3, 2, 1, 2, 1], false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [0, 3, 4, 5, 0, 7, 3, 2, 1, 6, 5, 2, 2, 4], false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [1, -1, 1, 0, 1, 1, 1], false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 3, 1, 4, 5, 3, 2, 2, 1, 5, 3], false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [5, 2, 4, 3, 1, 2, 4, 3, 5, 4], false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [2, 2, 1, 6, 2, 1, 1, 4, 4, 4, 1], false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [2, 2, 1, 1, 2, 1, 4, 4, 9, 4], false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [2, 2, 1, 1, 1, 1, 4, 1, 4, 6, 1], false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [2, 2, -2, 1, 1, 2], false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [2, 2, 1, 1, 4, 6, 6, 6], false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [5, 4, 3, 2, 4, 1, 3, 1, 1, 3, 4, 5], false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [2, -1, -1, 3, 2, 2, -1, -2, 1, 2, -2], false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [2, 2, 6, 3, 1, 1, 1, 4, 4, 0, 7, 4, 3], false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [3, 2, 5, 4, 5, 1, 1], false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [2, 2, 1, 1, 1, 1, 4, 4, 6, 1, 4, 4], false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [9, 4, 0, 8, 3, 1, 9], false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [2, 1, 2, 9, 1, 4, 4, 4, 5], false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [5, 4, 3, 10, 1, 1, 2, 3, 4, 5, 2, 5, 2], false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [2, 1, 2, 2, -2, 1, 2], false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [2, 2, 1, -2, 3, 2, -2, -2, 3, -2, 1], false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [1, 1, 3, 3, 4, 2, 11, 4, -1, 5, 4, 5], false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [2, 2, 2, -2, 1, 0, 3, 1, 1], false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [2, -2, 5, 2, 2, 2, 1], false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [5, 4, -1, 3, 11, 2, 3, -2, 4, 4, 5], false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [1, 1, 3, 8, 4, 4, 6], false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [10, 2, 5, 3, 2, 6, 9, 7, 7, 4, 10], false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [5, 4, 3, 2, 4, 1, 3, 1, 1, 11, 5], false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [2, 2, 2, -2, 0, 0, 3, 1, 0], false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [2, 2, 2, -2, 0, 0, 1, 1], false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [2, 2, 2, -2, 0, 0, 1, 1, 2], false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [5, 4, 3, 2, -2, 1, 4, 1, 1, 2, 2, 3, 4, 5, 2], false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [2, 2, 1, 2, 1, 1, 4, 4, 4, 4], false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [2, 2, 1, 1, 1, 1, 4, 4, 7, 6, 7], false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [5, 4, 10, 2, 1, 1, 1, 2, 3, 4, 5, 2, 4], false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [4, 2, -2, 4, 2, 2, 2, 1], false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [2, 2, 6, 3, 1, 1, 1, 4, 4, 0, 7, 4, 3, 1], false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [5, 2, 4, 4, 3, 1, 3, 5, 5, 3, 5, 4, 4, 3], false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [2, 0, 2, 9, 1, 4, 3, 4, 5], false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [4, 2, -2, 4, 2, 2, 8, 2, 1, -2], false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [5, 2, 2, -1, 1, 2], false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [2, 2, 1, -2, 0], false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [2, 2, 6, 1, 8, 2, 2, 1, 1, 7, 4, 4, 4, 2, 2], false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [1, 3, 5, 3, 2, 1, -1, -1, 5], false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [2, 6, 1, 8, 2, 2, 1, 1, 6, 4, 4, 4, 2, 2], false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [1, 3, 3, 4, 5, 4, 3, 2, 1, 6, 2, 2], false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [2, 9, 9, 4, 4, 0, -2, 0, 3, 1], false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [2, 2, 1, 3, 1, 1, 1, 4, 4, 4], false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [1, 3, 5, 4, 4, 5, 4, 4, 2, 1], false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [10, 3, 5, 3, 2, 9, 5, 4], false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [5, 5, 10, 2, 1, 1, 11, 2, 2, 4, 5, 2, 4, 5], false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [1, 2, 3, -2, 4, 5, 7, 3, 2, 1, 5, -1, 5], false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [0, 1, 0, 1, 1, 1, 0], false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [5, 4, 2, 2, 1, 1, 1, 2, 3, 4, 5], false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [5, 2, 4, 3, 1, 2, 4, 4, 3, 5, 4], false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [5, 2, -2, 6, 0, 1, 2, 3, 4, 5], false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [5, 3, 11, 2, 3, -2, 4, 4, 5], false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [2, 0, 2, 1, 10, 2], false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [2, 9, 9, 4, 4, 0, -2, 0, 3, 1, 9], false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [5, 2, 4, 4, 5, 3, 5, 4, 4], false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [1, 1, 3, 2, 5, 4, 5, 1, 1, 5], false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [9, 5, 4, 10, 10, 2, 1, 1, 1, 2, 3, 4, 1], false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [2, 2, 1, 1, 2, 4, 4, 6, 4, 1], false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [5, 2, 4, 3, 5, 1, 2, 3, 4, 3, 5], false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [1, 1, 5, 4, 4, 11, 6, 1], false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [1, 1, 3, 5, 5, 0, 5], false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [2, 2, 1, 1, 2, 1, 3, 1, 4, 4, 5, 1], false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [2, 2, 1, 12, 1, 4, 5, 4, 6, 4], false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [2, 2, 0, 2, 1, 1, 4, 4, 4, 5, 2], false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [0, -1, 1, 0, 1, 1, 1], false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [5, 4, 10, 2, 1, 1, 2, 3, 3, 4, 2, 2], false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [1, 3, 5, 4, 0, 3, 2], false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [0, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1], false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [-2, 5, 4, 3, 2, 1, 1, 10, 1, 2, 10, 8, 3, -1, 5, 5], false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [5, 4, 3, 2, 1, 2, 1, 0, 2, 3, 4, 5], false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [2, 1, 6, 2, 1, 1, 4, 4, 4, 1], false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [1, 3, 3, 4, 5, 4, 3, 3, 2, 1, -1, 2, 5], false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [5, 4, 3, 10, 2, 1, 1, 3, 4, 5, 2, 4, 4], false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [-1, 2, 2, -2, 0, 0, 1, 1, 2, 1], false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [0, 0, 1, 0, 1, 0, 1, 1], false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [7, 2, 1, 1, 1, 1, 4, 4, 6, 5, 2], false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, 1, 3, 2, 5, 4, 0, 5, 1], false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [2, 2, -1, 0, 0, 1, 1, 2, 1], false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [1, 1, 3, 3, 11, 2, 2, 3, 4], false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [0, 2, 2, -2, 1, 7, 2, 1, 1, 1, 1], false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [11, 2, 2, 2, 1, -2, 1], false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [5, 4, 3, 11, 2, 3, -2, 4, 5, 3], false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [1, 1, 3, 2, 2, 4, 5, 4, 5, 1, 3], false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [2, -2, 2, 2, 1, 2, 1, 2], false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [1, 3, 5, 3, 2, 1, -1, -1, 5, 2], false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [2, 2, 2, -2, 0, 0, 3, 2, 2], false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1, 3, 4, 5, 4, 2], false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [10, 3, 5, 3, 2, 9, 7, 4, 5, 4], false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [5, 4, 3, 3, 2, 1, 1, 3, 1, 2, 3, 4, 5, 2, 4, 1, 3], false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [5, 4, 3, 10, 2, 1, 1, 2, 3, 4, 5, 1], false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [5, 4, 10, 2, 1, 2, 4, 1, 0, 2, 3, 4, 5, 2], false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [2, 9, 9, 5, 0, 0, 3, 10, 1, 9], false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [2, -1, 2, 2, -2, 1, 2], false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [2, 1, 1, 12, 1, 4, 5, 4, 6, 4], false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [2, 2, 2, 1, 1, -2, 7, 4, 6], false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [3, 2, -2, 5, 4, 5, 4, 3, 2, 1, -1, 1, 5, 4], false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [1, 11, 1, 3, 3, 2, 2, 4, 4], false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 3, 4, 6, 4, 3, 2, 1, 2, 4, 1], false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [1, 1, 3, 8, 4], false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [9, 2, 1, 2, 1, 1, 4, 4, 4, 4, 4], false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [5, 4, 10, 2, 1, 3, 1, 2, 2, 4, 5, 2], false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [5, 4, 10, 2, 1, 10, 1, 3, 1, 0, 2, 5, -2, 6, 2, 2, 2], false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, 12, 2, 3, -2, 4, 5, 7, 3, 2, 1, 5, -1, 5], false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 3, 4, 5, 4, 5, 2, 1, 4], false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [2, 2, 6, 1, 8, 2, 2, 1, 1, 7, 4, 4, 4, 2, 2, 1], false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [0, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0], false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [1, 3, 4, 5, 3, 12, 1, 5, 2, 1], false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [2, 1, 1, 1, 1, 4, 4, 6, 7, 2], false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [6, 5, 2, 2, 1, 2, 1, 2, 2], false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [5, 4, -1, 3, 11, 2, 3, -2, 4, 4, 4, 5], false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [2, 2, 1, 2, 1, 1, 4, 4, 4, 4, 4], false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [2, 1, 0, 1, 0], false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 12, 1, 3, 3, 2, 5, 5, 4, 5], false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [2, 2, 1, -1, 10, 2, 2], false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [1, 1, 3, 3, 2, 5, -2, 5], false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [1, 1, 3, 2, 4, 5, 4, 5], false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [1, 1, 3, 5, 4, 7, 0, 5, 4, 4, 4, 7], false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [2, 2, 1, 1, 2, -2, 0, 0, 1], false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [4, 3, 10, 2, 1, 1, 3, 4, 5, 2], false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [4, 4, 3, 10, 2, 1, 9, 1, 5, 2, 9, 4, 5, 3, 11, 2, 4, 5], false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [2, 3, 1, -2, 5, 1], false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [2, 1, 1, 1, 4, 6, 6, 7], false)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [2, 2, 1, 1, 2, 2, 1, 3, 1, 4, 4, 5, 1], false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [2, 2, 9, 1, 1, 1, 4, 5, 4, 6, 4, 2], false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [2, 2, 1, 1, 2, -2, 4, 0, 1, 2], false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [1, 3, 5, 4, 4], false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [2, 2, 6, 1, 2, 2, 1, 1, 7, 4, 9, 2], false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [4, 3, 10, 2, 1, -2, 2, 3, 4, 5, 2, 10, 5], false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [1, 1, 3, 5, 4, 5, 6, 5, 5], false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [1, 0, 3, 4, 5, 2, 5, 5], false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1], false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, 3, 4, 4, 3, 4, 6, 4, 6, 6], false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [2, -2, 5, 2, 2, 2, 1, 3, 4, 2, 1, 5], false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [2, 2, 1, 1, 7, 1, -2, 9, 4, 6], false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [5, 4, 3, 10, 2, 8, 2, 3, 4, 5, 2, 4, 1], false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1, 1], false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [2, -1, 2, -2, 1, 2], false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [4, 3, 10, 2, 1, -2, 2, 3, 4, 5, 2, 10, 5, 3], false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [2, 2, 6, -1, 1, 2, 1, 1, 4, 4, 4], false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [0], true)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [1, 2, 3, 3], true)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [3, 3, 2, 1], true)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [1, 10, 7, 9, 8], false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [10, 9, 10, 9], false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [5], true)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [1, 2, 2, 2, 3], true)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [5, 5, 5, 5], true)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [2, 2, 1, 0, 1, 1, 4, 4, 4], false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [1, 2, 3, -2, 4, 5, 4, 3, 2, 1], false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [5, 4, 2, 1, 2, 3, 4, 5, 5, 3], false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [2, 2, 1, 1, 1, 4, 4, 4, 4], false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [2, 2, 1, 1, 1, 4, 4, 5, 4], false)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [5, 4, 5, 2, 1, 1, 1, 2, 3, 4, 5], false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [2, 2, 1, 1, 1, 4, 4, 5], false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [-2, -1, 0, 1, 2, 2, 0, -1, -2], false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [4, 2, 1, 2, 3, 4, 5, 5, 3], false)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [2, 2, 1, 1, 1, 1, 4, 4, 4, 4], false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [5, 4, 3, 3, 1, 2, 3, 4, 5], false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [2, 2, 1, 1, 1, 1, 4, -2, 4, 4], false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 2, 3, 4, 5, 4, 3, 2, 1, 4], false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 2, 3, 4, 4, 4, 3, 2, 1, 4], false)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [2, 2, 1, 1, 0, 1, 4, 5, 5], false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [3, 1, 2, 1, 1, 0, 1, 4, 5, 5], false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [2, 2, 1, 1, 1, 4, 4, 5, 4, 1], false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [1, 2, 3, 4, 4, 4, 3, 2, 1, 4, 4], false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 2, 1, 1, 1, 4, 4, -1, 4, 4], false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [1, 2, 3, 4, 5, 4, 3, 2, 1, 4, 4], false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [2, 2, 1, 1, 1, -1, 4, -2, 4], false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [2, 2, 2, 1, 1, 0, 1, 4, 5, 5], false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 2, 3, 4, 5, 4, 3, 2, 1, 4, 4, 1], false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [2, 2, 0, 1, 1, 4, 4, 5], false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [5, 4, 3, -1, 1, 1, 1, 2, 3, 5], false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [2, 2, 1, 0, 2, 1, 4, 4, 4], false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [1, 2, 3, 4, 5, 3, 4, 2, 1], false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [5, 4, 1, 3, 2, 1, 1, 1, 2, 3, 4, 5, 3], false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [-2, -1, 1, 2, 1, 0, -1, 2], false)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [-2, -1, 0, 1, 2, 1, 0, -1, -2, 1], false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [5, 3, 3, 1, 2, 4, 5], false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [-2, 2, -1, 1, 2, 1, 0, -1, 0, 2], false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [-2, -1, 0, 1, 2, 2, 0, -1, -2, -1, -2], false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1, 1, 3, 1, 1, 1], false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 2, 3, 4, 4, 4, 3, -1, 2, 1, 4], false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [2, -2, 1, 1, 1, 4, 0, 4, 4, 4], false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [1, 3, -2, 4, 5, 4, 3, 3, 1], false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [1, 2, 3, 4, 5, 4, 3, 2, 4], false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 3, 3, 2, 2, 4, 4], false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [2, 2, 1, 1, 1, 4, 4, 5, 1], false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [4, 2, 1, 1, 1, 4, 4, 4, 4], false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [2, 2, 2, 1, 1, 1, 2], false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [2, 2, 1, 0, 1, 4, 4, 5, 1], false)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [2, 2, 1, 1, 1, -1, 4, 5, 5], false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [1, 3, -2, 4, 5, 4, 4, 3, 3, 1], false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [5, 4, 1, 4, 1, 1, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [2, 2, 1, 1, 1, 4, 4, 5, 4, 1, 4], false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [2, 2, 2, 1, 1, 0, 1, 2], false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [2, 2, 1, 1, 1, 0, 4, 4, 4], false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [2, 2, 1, 1, 0, 1, 5, 5, 5], false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [1, 2, 3, -2, 4, 0, 4, 3, 2, 1], false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [1, 0, 2, 3, -2, 4, 5, 0, 4, 3, 2, 2, 1], false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [2, 1, 1, 1, 1, 4, 4, 4, 4, 1], false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 2, 3, 4, 10, 4, 3, 2, 2, 1, 4], false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [1, 5, 3, 4, 5, 4, 3, 2, 1, 4, 4, 1], false)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [1, 2, 3, -2, 4, 5, 4, 2, 1, 3], false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [2, 1, 1, 1, 0, 4, 4, 4], false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [2, 1, 1, 1, 1, 4, 4, 5, 1], false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [2, 2, -1, 1, 1, 2, 1, 4, 4, 5, 4, 1, 4, 4], false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [2, 2, 1, 1, 0, 1, 4, 5, 5, 2, 5], false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [1, 2, 3, -2, 4, 5, 4, 3, 2, 4, 2], false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [3, 2, 2, 1, 1, 1, 4, 4, 4], false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [1, 2, 3, 4, 4, 4, 10, 2, 1, 4], false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [-2, -1, 0, 1, 2, 2, 0, -2], false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [1, 2, 3, 4, 5, 3, 4, 0, 2, 1, 3], false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [1, 1, 1, 1, 1, 1, 1], true)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [2, 2, 1, 1, 1, 4, 4, 1], false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [-2, -1, -1, 0, 1, 2, 1, 0, -1, -2, 1], false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [2, 2, 1, 1, 0, 4, 5, 5], false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 2, 5, 3, 4, 4, 4, 3, -1, 2, 1, 6, 4], false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [2, 2, 1, 1, 1, 9, 4, 5, 4], false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [5, 4, 6, 2, 1, 2, 3, 4, 5, 5, 3], false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [2, 1, 1, 1, 1, 1, 4, 4, 4, 4], false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [1, 2, 1, 1, 0, 1, 5], false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [5, 5, 3, 2, 1, 1, 1, 2, 3, 4, -2, 3, 1], false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [5, 2, 4, 1, 4, 1, 1, 5, 1, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [1, 3, -2, 4, 5, 4, 3, 3, 2, 1], false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [2, 2, 3, 0, 1, 1, 4, 4, 5], false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [2, 2, -2, 2, 1, 1, 1], false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [1, 2, 1, 0, 0, 1, 5], false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [1, 2, 3, 4, 5, 4, 3, 2, 1, 3], false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [1, 1, 1, 1, 0, 1], false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [2, 2, 1, 1, 2, 1, 4, 4, 4], false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [1, 2, 3, 4, 5, 3, 4, 2, 1, 3], false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [5, 5, 3, 2, 1, 1, 2, 3, 4, -2, 3, 1], false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [2, 2, 1, 1, 2, 1, 4, 4, 4, 4], false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [2, 2, 1, 1, 2, 1, 4, 4, 5, 4, 1, 4, 4], false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [2, 2, 1, 1, 4, 4, 4], false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [1, 2, 3, 3, 5, 4, 3, 2, 4], false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [1, 1, 1, 10, 1], false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [2, 2, 1, 1, 0, 4, 6, 5], false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [-2, -1, 1, 2, 1, 1, 0, -1, 2, -2], false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [2, 2, 1, 1, -1, 1, 5, 5, 5], false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [2, 2, 1, 1, -1, 1, 5, 6, 5], false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [1, 1, 0, 1], false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [2, 2, 1, 1, 2, 1, 4, 4, 4, 4, 2], false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [1, 3, 3, 1, 2, 2, 4, 4], false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [2, 2, 1, 1, -1, 1, 5, 6], false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [1, 2, 2, 1, 1, 1, 4, 4, 5, 1], false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [2, 2, 2, 1, 1, 1, 4, -2, 4, 4], false)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [2, 2, 0, -2, 1, 1, 4, 4, 5], false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [3, 2, 2, 1, 1, 4, 4, 4], false)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [3, 2, 2, 1, 1, 1, 4, 3, 4, 4], false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [1, 0, 2, 3, -2, 4, 5, 0, 4, 3, 4, 2, 1, 2], false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [-2, -1, 1, 2, 1, 0, -1, 2, 2], false)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [1, 2, 1, 1, 3, 0, 1, 5], false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [2, 3, 4, 5, 6, 3, 2, 1, 9], false)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [5, 4, 1, 4, 1, 1, 0, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [10, 2, 5, 3, 2, 6, 9, 7, 5, 4, 4, 3], false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [3, 2, 1, 1, 1, 4, 4, 1], false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [1, 1, 0, 1, 0], false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [2, 2, -1, 1, 1, 1, 4, 4, 5, 4, 1, 4, 4], false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [2, 2, 1, 1, 0, 4, 5, 5, 2, 5], false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [2, 2, 1, 1, 1, 4, 4, 4, 4, 4], false)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [-2, -1, 0, 1, 2, 1, 3, 0, -1, -2, 1, 0], false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [2, 2, 1, 2, 1, 3, 4, 1], false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [2, 7, 3, 4, 5, 6, 3, 2, 1, 9], false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [-2, -1, 0, 0, 2, 2, 0, -1, -2], false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [5, 4, 1, 4, 1, 0, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [3, 2, 0, 2, 1, 1, 4, 4, 4], false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [3, 2, 2, 1, 1, 4, 4, 4, 4], false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [5, 4, 6, 4, 2, 1, 2, 3, 4, 4, 5, 3], false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [0, 1, 2, 3, 4, 5, 3, 4, 0, 2, 1, 3, 1, 5], false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [2, 2, 1, 1, -1, 4, 5, 5, 1], false)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [1, 2, 3, 4, 10, 4, 3, 2, 2, 1, 4, 1], false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [1, 2, 3, 4, 3, 3, 4, 3, -1, 2, 1, 4], false)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [2, 2, 2, 1, 1, 0, 7, 5, 5], false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [1, 7, 2, 2, 1, 1, 1, 4, 4, 1, 1], false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [2, 2, 0, 5, 1, 1, 4, 4, 5], false)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [2, 1, 1, 2, 1, 4, 4, 4, 4, 1, 1], false)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [2, 1, 1, 0, 4, 6, 5], false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [2, 2, 7, 2, 1, 1, 1, 4, -2, 4, 4], false)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [3, 0, 2, 1, 1, 4, 4, 4], false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [1, 2, 3, 4, 5, 3, 4, 2, 6, 1], false)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, 1, 1, 1, 9, 1], false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [2, 1, 1, 1, 4, 4, 5], false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [-2, -1, 1, 2, 2, 1, 0, -1, 2, 2, 1], false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [5, 2, 4, 1, 4, 1, 1, 5, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [2, 2, 3, 0, 1, 1, 1, 4, 5], false)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [2, 2, 1, 1, 1, 4, 4, 5, 5, 1, 4], false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [2, 1, 1, 1, 4, 4, 5, 0], false)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [2, 1, 1, 1, 1, 10, 1, 4, 4, 4, 4], false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [1, 5, 3, 5, 4, 4, 6], false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [5, 1, 1, 10, 1], false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [1, 2, 3, 5, 4, 3, 2, 1, 4], false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [-2, -1, 0, 1, 2, 1, 0, -1], false)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [5, 5, 3, 1, 1, 3, 4, -2, 3, 1], false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [-2, -2, 0, 1, 2, 1, 0, -1, -2], false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [1, 0, 2, 3, -2, 4, 5, 0, 4, 3, 4, 2, 1, 2, -2], false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [1, 2, 1, -1, 0, 1, 5], false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [-2, -1, 0, 0, 2, 2, 5, 0, 1, -2], false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [-2, -2, 0, 0, 2, 2, 5, 0, 1, -3, -2], false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [2, 1, 1, 4, 4, 5], false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [2, 2, 1, 1, 1, 10, 4, 5, 4, 4], false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [2, 1, 1, 0, 1, 1, 4, 4, 4], false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [5, 5, 3, 2, 1, 1, 1, 2, 3, 4, -2, 3, 1, -2], false)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [1, 2, 3, 4, 10, 4, 3, 2, 1, 3], false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [2, 2, 1, 0, 1, 4, 4, 1], false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [2, 7, 2, 1, 1, 1, 4, -2, 4], false)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [-1, 1, 2, 3, 4, 5, 3, 4, 0, 2, 1, 3, 1, 5], false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [1, 3, 4, 5, 3, 4, 2, 1, 3], false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [2, 2, 1, 1, 1, 4, 4, 5, 4, 1, 4, 2], false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [2, 2, 2, 1, 1, 0, 1, 0, 2], false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [4, 1, 1, 1, 0, 4, 5, 5], false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [1, 2, 3, 3, 5, 2, 3, 2, 4], false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [1, 2, 3, 4, 4, 3, 2, 1, 3, 3], false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [1, 0, 2, 3, -2, 4, 5, 0, 4, 3, 4, 1, 2, -2], false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [2, 7, 3, 4, 5, 6, 3, 2, 0, 1, 9], false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [1, 2, 1, 1, 3, 0, 1], false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [2, 2, 1, 1, -1, 1, 5, 5, 5, 5], false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [1, 2, 3, -2, 4, 5, 4, 3, 2, 4, 2, 2, 2], false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [4, 1, 1, 1, 0, 10, 4, 5, 5], false)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [1, 7, 2, 2, 2, 1, 1, 1, 4, 4, 1, 1], false)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [1, 3, 4, 4, 4, 2, 1, 4], false)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [5, 5, 4, 3, 2, 1, 2, 3, 4, 5, 3], false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [1, 2, 7, 5, 3, 4, 4, 4, 3, -1, 2, 1, 6, 4], false)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [2, 2, 1, 1, 2, 1, 4, 4, 4, 2], false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [2, 2, 1, 1, 1, 2, 1, 4, 4, 5, 4, 1, 4, 4], false)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [4, 2, 1, 1, 1, 4, 4, 1], false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [4, 1, 1, 1, 0, 4, 5, 5, 5], false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [2, 1, 1, 1, 1, 1, 4, 1, 4, 4, 4], false)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [2, 2, -1, 2, 1, 1, 1, 4, 4, 5, 4, 1, 4, 4], false)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [-3, 2, 1, 1, 1, 0, 4, 0, 5, 4], false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [2, 3, 4, 5, 6, 3, 2, 1, 9, 3], false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [1, 9, 2, 3, 4, 4, 4, 3, 2, 1, 4], false)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [4, 1, 1, 1, 0, 4, 5, 5, 1], false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [3, 1, 1, 0, 1, 1, 4, 4, 4], false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [5, 4, 3, 2, 1, 1, 1, 2, 3, 4, 5, 2], false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [2, 2, 0, 2, 1, 1, 1, 4, 4, 5, 4, 4, 4], false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [1, 2, 3, 4, 5, 3, 4, 2, 1, -1, 3], false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [2, 2, 0, 2, 1, 1, 4, 4, 5, 4, 4, 4], false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [2, 2, 0, 1, 1, 4, 5, 5, 2], false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [1, 2, 3, 4, 1, 4, 3, 2, 1, 4, 3], false)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [5, 5, 3, 2, 1, 1, 2, 3, 4, -2, 3, 1, 3], false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [1, 1, 1, 1, 1, 1, 1, 1], true)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [1, 2, 3, 4, 3, 3, 4, 3, -1, 2, 1, 4, 4], false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [2, 2, 2, 1, -1, 1, 0, 1, 2], false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [2, 2, 1, 1, 1, 4, 4, 4, 4, 1], false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [4, 2, 1, 2, 3, 4, 5, 5, 3, 4, 2, 4], false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [1, 2, 3, 4, 4, 3, 1, 3], false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [2, 2, 1, 1, -1, 4, 1, 5, 5, 1], false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [2, 0, -2, 1, 1, 4, 4, 5], false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [2, 2, 1, 1, -1, 1, 5, 5, 5, -1], false)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [1, 1, 0, 1, 1, 0, 1], false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [10, 2, 5, 3, 2, 2, 6, 9, 7, 5, 4, 4, 3], false)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [1, 3, 1, 2, 2, 4, 4], false)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [4, 1, 1, 1, 4, 5, 5], false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [2, 2, 1, 1, 1, 0, 4, 4, 4, 4], false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [2, 1, 1, 1, 1, 4, 4, 4, 1], false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [2, 2, 1, 2, 1, 4, 4, 4], false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [2, 1, 1, 1, 1, 4, 4, 4, 4], false)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [2, 0, -2, 1, 1, 4, 4, 5, 0], false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [-2, -1, 0, 1, 2, 1, 0, -1, 1], false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [2, 1, 0, 2, 1, 4, 4, 4, 4], false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [2, 1, 1, 1, 1, 4, 4, 4, 4, 1, 2], false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [1, 2, 5, 3, 4, 4, 4, 3, -1, 2, 1, 6, 4, 5], false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [5, 4, 1, 4, 2, 1, 1, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [5, 1, 10, 10, 1], false)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [4, 2, 1, 1, 1, 4, 5, 1], false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [1, 2, 1, 4, 1, 3, 0, 1, 5, 1], false)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [2, 2, -3, 1, -3, 1, 4, 4, 4, 4, 1], false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [-2, -2, 0, 1, 2, 1, 0, -1, -2, 0], false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [1, 2, 1, 1, 0, 1, 5, 1], false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [-2, -1, 0, 0, 2, 2, 0, -1, -2, 2], false)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [1, 2, 3, 4, 5, 3, 1, 3], false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [10, 9, 2, 3, 4, 4, 4, 3, 2, 1, 4], false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [10, 9, 2, 5, 3, 2, 6, 9, 7, 5, 4], false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [2, 4, 2, 1, 1, -1, 0, 5, 5, 5, 5], false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [2, 1, 1, 1, 4, 4, 5, 1], false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [2, 2, 2, 1, 1, 1, 4, -2, 4, 4, 2], false)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [2, 2, 1, 1, 1, 4, 4, 4], false)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [1, 2, 3, 3, 5, 2, 3, 2, 4, 3], false)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [5, 5, 3, -3, 2, 1, 1, 1, 2, 3, 4, -2, 3, 1, -2, -2], false)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [2, 2, 1, 0, 1, 4, 1], false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [1, 2, 3, 0, 5, 4, 3, 2, 4], false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [2, 1, 9, 0, 1, 4, 1], false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [-2, -1, 0, 1, 2, 1, 0, -1, 1, 2], false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [2, 2, 0, 1, 4, 4, 5, 1], false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [1, 2, 7, 3, 4, 10, 4, 3, 3, 2, 1, 4], false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [2, 2, 1, 0, 2, 1, 4, 4, 4, 4], false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [6, 2, 2, 1, 10, 1, 4, 4, 5, 5, 1, 4], false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [10, 9, 2, 3, 4, 4, -3, 4, 1, 3, 6, 2, 1, 4], false)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [5, 4, 5, 2, 1, 1, 1, 2, 3, 4, 5, 1, 1], false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [2, 2, 1, 1, 1, 0], true)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [2, 1, 1, 1, 1, 1, 4, 4, 4], false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [5, -1, 4, 3, 2, 1, 1, 1, 2, 3, 4, 5, 3], false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [1, 10, 1, 1, 3, 0, 1, 5], false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [4, 1, 1, 1, 0, 4, 5, 5, 5, 1], false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [-2, -1, 0, 0, 2, 2, 5, 0, 2, -2], false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [1, 2, 3, 4, 5, 4, 3, 2, 1, 3, 3], false)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [3, 1, 2, 2, 4, 4, 2, 2], false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [1, 2, 3, 3, 5, 2, 2, 3, 2, 4], false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [1, 1, 0, 1, 5], false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [-2, 2, -1, 2, 1, 0, -1, 0, 2], false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [1, 2, 2, 3, 5, 3, 4, 2, 1, 1, 3], false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [1, 2, 3, 4, 9, 4, 3, 2, 4], false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [4, 2, 1, 1, 1, 4, 4, 1, 10, 4], false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [1, 5, 3, 4, 5, 4, 6, 2, 1, 4, 4, 1], false)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [2, 1, -1, 1, 5, 5, 5, -1], false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [2, 1, 0, 2, 1, 4, 4, 5, 4, 4], false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [2, 1, 1, 1, 10, 1, 4, 4, 4, 4], false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [4, 2, 1, 1, 1, 1], true)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [-2, -1, 0, 1, 2, 1, 3, 0, -2, 1, 0], false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [1, 2, 3, 3, 5, 2, 3, 2, 4, 3, 4, 3, 3], false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [0, 1, 3, 3, 2, 2, 4, 4], false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [-2, 0, 0, 0, 2, 2, 0, -1, -2], false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [5, 4, 5, 2, 1, 1, 1, 2, -2, 3, 4, 5, 1, 1], false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [5, 1, 1, 10, 5, 10, 1], false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [1, 2, 2, 1, 1, 1, 4, 4, 5, 4, 1, 4, 4], false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [2, 2, 3, 0, 1, 1, 4, 4], false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [1, 2, 1, 1, 1, 4, 4, -1, 4, 2, -1], false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [4, 2, 1, 1, 1, 4, 3, 4, 1, 10, 4], false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [1, 2, 1, 4, 1, 2, 3, 0, 1, 5, 1], false)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [1, 1, 0, 1, 5, 1, 1], false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [1, 2, 3, 4, 5, 3, 2, 1, 3, 3], false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [2, 2, 1, 1, -1, 1, 5, 5, 5, -1, 2], false)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [1, 3, 0, 4, 3, 4, 3, 3, 2, 1, 5, 4], false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [3, 1, 2, 2, 0, 4, 4, 2, -1, 1], false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [2, 2, 1, 2, 1, 3, 4, 4], false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [1, 2, -2, 3, 3, 5, 2, 3, 2, 4, 3], false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [2, 2, 1, 1, 1, 1, 4, -2, 4, -3, 4, 2], false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [5, 5, 3, 2, 1, 1, 1, 1, 2, 3, 4, -2, 3, 1], false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [5, 1, 1, 0, 4, 5, 4, 5], false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [4, 5, 3, 2, 1, 1, 2, 3, 4, -2, 3, 1, 3], false)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [2, 0, -2, 1, 1, 4, 4, 5, 4], false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [2, 2, 2, 1, 1, 0, 1, 2, 0], false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [2, 3, 4, 5, 6, 3, 1, 9, 3], false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [1, 2, 1, 1, 0, 1, 4, 5], false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [1, 1, 1, 2, 1, 9, 1], false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [1, 1, 1, 10, 1, 10], false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [5, 3, 2, 1, 1, 2, 3, 4, -2, 3, 1, 3], false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [0, 1, 2, 3, 4, 5, 3, 4, 2, 6, 1], false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [4, 1, 1, 1, 0, 10, 3, 5, 5], false)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [-2, -1, 0, 1, 2, 2, 0, -1, -2, -1, -2, -1], false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [2, 1, 1, 0, 0, 4, 4, 4], false)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [5, 1, 2, 3, 4, 10, 4, 3, 2, 1, 3], false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [1, 2, 3, 4, 5, 4, 3, 2, 3], false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [3, 2, 0, 2, 1, 1, 4, 4], false)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [1, 7, 2, 2, 2, 1, 1, 1, 4, 4, 1, 1, 2, 2], false)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [5, 2, 4, 1, 4, -3, 1, 1, 5, 1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [5, 1, 10, 1, 10, 2, 1], false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [5, 4, 3, 2, 1, 1, 1, 2, 3, 4, 5, 3, 1, 1], false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [2, 2, 7, 2, 1, 1, 1, 4, -2, 4], false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [1, 1, 7, 1, 0, 1], false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [-2, -1, 0, 1, 2, 1, 0, -2, 1, -1], false)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [-2, -1, 1, 2, 1, 0, -1, 2, 1], false)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [5, 5, 3, 2, 1, 1, 10, 1, 1, 2, 3, 4, -2, 3, 1], false)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [2, 2, 1, 6, 2, 1, 4, 3, 4, 6], false)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [2, 1, 3, 6, 1, 1, 1, 4, 1, 4, 4, 4], false)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [1, 2, 7, 5, 3, 4, 4, 4, 3, -1, 2, 1, 6, 4, 1], false)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [5, 5, 3, 2, 1, 1, 2, 3, -2, 3, 1, 3, 2], false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [1, 2, 3, 4, 5, 3, 1], false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [2, 2, 1, 0, 2, 1, -2, 4, 4, 4, 4], false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [-3, 2, 2, 1, 1, 1, 4, 4, 5], false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [2, 1, 1, 1, 4, 5, 1, 1], false)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [1, 2, 3, 4, 5, 1, 4, 3, 2, 1, 3, 3], false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [2, 2, 1, -1, 1, 0, 4, 5, 5, 2, 5], false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [3, 3, 2, 0, 2, 1, 1, 4, 4, 4], false)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [10, 9, 2, -3, 3, 2, 6, 9, 7, 5, 4, 10], false)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [10, 9, 2, 5, 2, 6, 9, 7, 5, 4], false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [2, 3, 1, 1, 1, 1, 1, 4, 4, 4, 4, 1], false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [1, 2, 3, 2, 10, 4, 3, 2, 2, 1, 4, 1], false)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [1, 1, 1, 9, 1], false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [2, 2, 1, 1, 1, 2], false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [5, 1, 1, 0, 4, 5, 4, 5, 4], false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [1, 0, 2, 3, -2, 4, 5, 0, 4, 3, 4, 1, 2, -2, 2], false)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [1, 2, 3, 4, 4, 4, 4, 3, 2, 1, 4], false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [3, 2, 2, 1, 1, 1, 4, 4, 4, 2], false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [-2, -1, 0, 1, 2, 1, 0, -1, -2, 2], false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [2, 1, 0, 2, 1, 4, 4, 3, 4, 4], false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [1, 0, 2, 3, -2, 4, 5, 0, 4, 3, 4, 1, 10, -2], false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [1, 10, 1, 1, 3, 1, 5], false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [5, 4, 5, 2, 1, 1, 1, 2, 3, 4, 1, 1, 1], false)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [4, 2, 1, 2, 3, 4, 5, 5, 5, 3, 4, 2, 4], false)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [1, 2, 3, 4, 10, 4, 3, 2, 2, 1, 4, 1, 4], false)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [2, 2, -1, 1, 1, 1, 4, 4, 5, 4, 1, 4, 4, 2], false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [3, 1, 2, 1, 1, 4, 4, 4], false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [1, 2, 3, 4, 4, 2, 1, 3, 3], false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [5, 4, 5, 2, 1, 1, 1, 2, 3, 4, 5, 1, 1, 5], false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [2, 7, 3, 4, 5, 6, 3, 2, 0, 6, 1, 1, 9], false)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [4, 2, 1, 1, 1, 3, 5, 1], false)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [2, 0, 2, 2, 1, 1, 1, 4, -2, 4, 4], false)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [2, 3, 4, 5, 6, 3, 2, 3, 1, 9, 3, 1], false)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [-3, 1, 2, 3, 4, 2, 10, 4, 3, 2, 2, 1, 4, 1, 4], false)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [2, 1, 2, 4, 5], false)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [4, 1, 1, 0, 4, 5, 5], false)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [-2, -1, -1, 1, 2, 0, -2], false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [-2, 0, 0, 2, 2, 0, -1, -2], false)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [1, 1, 1, 10, 1, 10, 1], false)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [4, 2, 2, 1, 1, 3, 5, 1], false)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [1, 10, 1, 1, 1, 1], false)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [2, 2, 2, 1, 0, 2, 1, 3, 4, 4, 4, 4], false)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [2, 7, 3, 3, 5, 6, 3, 2, 0, 1, 9], false)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [5, 4, 3, 2, 1, 1, 2, 3, 4], false)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [-2, -1, 2, 1, 0, -1], false)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [0, 1, 2, 3, 4, 5, 3, 4, 0, 2, 1, 1, 5], false)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [2, 2, 1, 1, 5, 0, 4, 5, 5], false)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [2, 2, 1, 4, 1, -1, 1, 5, 5, 5, 5], false)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [2, 1, 1, 1, 0, 4, 0, 5, 4, 2, 1], false)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [2, 2, 1, 1, 0, 2], false)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [1, 2, 3, 4, 4, 4, 11, 2, 1, 4], false)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [2, 2, 1, 0, 2, 1, 9, 4, 4], false)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [5, 3, 2, 1, 1, 2, 3, 4, -2, -1, 1, 3], false)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [1, 2, 7, 5, 3, 4, 4, 4, 3, -1, 5, 2, 1, 6, 4], false)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [2, 2, 1, 0, 1, 9, 4, 5, 1], false)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [2, 4, 2, 1, 1, 1, 4, 4, 4, 4, 4], false)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [3, 1, 2, 2, 0, 4, 10, 2, -1, 1], false)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [2, 2, 1, 1, 2, 1, 4, 4], false)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [1, 1, 1, 0, 1, 5], false)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [1, 1, 3, 4, 5, 3, 4, 2, 1, 3, 1], false)
    puts "ok 978 HEP_OK_TOKEN"
  end
end
