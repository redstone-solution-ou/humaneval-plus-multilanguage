require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, threshold, expected)
    got = below_threshold?(numbers, threshold)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [1, 2, 4, 10], 100, true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 20, 4, 10], 5, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 20, 4, 10], 21, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [1, 20, 4, 10], 22, true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [1, 8, 4, 10], 11, true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1, 8, 4, 10], 10, false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [0, 0, 0, 0], 1, true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [1, 3, 5, 7], 10, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [-1, -2, -3, -4], 0, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [2, 4, 6, 8], 7, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [], 5, true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [1, 2, 3, 4], 4, false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [-4, -3, -2, -1], -5, false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, 2, 4, 10], 0, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [1, 4, 7, 10], 6, false)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [3.5, 2.2, 1.1], 5, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [1, 3, 4], 4, false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [1, 4, 7, 10], -2, false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [1, 4, -4, 7, 10], 6, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [1, 2, 3, -1, 4], 4, false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [1, 3, 5, 7, 5], 10, true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [4, -4, 7, 10], 6, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [-4, -3, -2, -1], -1, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [1, 4, 7, 10, 7], 6, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [-4, -3, -2, 4, -4], -1, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [1, 2, 3, -1, 4], 5, true)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, 3, 5, 7], 11, true)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [0, -1, 0, 0, 0], 0, false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [1, 4, 7, 9], 10, true)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [1, 2, -4, 4], 4, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [1, 0], 5, true)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [-1, -2, -4], 0, true)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [1, 0], 4, true)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [1, 3, 7, 5], 10, true)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [1, 2, 3, -1, 4, 4], 4, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [1, 3, 10, 4], 5, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [3, 1, 4, 7, 10, 7], 6, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [1.1, 3.5, 2.2, 1.1], 5, true)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [-4, -3, 4, -4], -1, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [1, 4, 7, 9, 1], 10, true)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [1, 4, 7, 10, 7], 5, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [3.5, 2.6445924145352944, 2.2, 1.1], 3, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [0, -1, -2, -4], 0, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [1, 3, 7, 5], -3, false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [0, 0, 2, 0, 0], 1, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [-1, -2, -4], -4, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [1, 0, 0], 3, true)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 3, 7, 5], -1, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [4, -4, 7, 10], -2, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [1, 4, 7, 9], 6, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [7, -2, -3, -3, -4], 0, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [1, 0, 0], -4, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [3.5, 2.2, 1.1], -4, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [-4, -3, -2, 4], -1, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [1, 2, 3, 4], 1, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [4, -4, 7, 10], 7, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [0, -1, 0, 0, 0], 8, true)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [1, 2, 5, 3, 4], 4, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [-1, 8, -2, -4, 8], -2, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [1, 3, 7, 5], 8, true)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [-1, -2, -4], -5, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [2, 4, 6, 8], 6, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [-3, -2, 4], -1, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 4, 7, 9, 1], 11, true)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [1, 4, 7, 9, 9], 10, true)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [-2, -4], -4, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [1, 5, 7], 10, true)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [4, -4, 7, 10, -4], 7, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [1, 3, 4], 2, false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [1, -3, 2, 3, 4], 1, false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [6, 4, -4, 7, 10], 7, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [3.5, 2.2, 3.5], 5, true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [1, 2, -5, -4, 4], 4, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [1, 3, 7, 5], 9, true)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [-2, -4], -5, false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [1, 4, 7, 10, 7], 4, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, 0, 0], 5, true)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [1, 3, 7, 11], -3, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [-1, 8, -2, 8], -2, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [1, 0, 2, 0, 0], 2, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [-3, -3, -2, 4], -1, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [3.5, 3.5, 2.2, 3.5, 3.5], 5, true)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [4, -4, -2, 7, 10], 6, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [1, 0, 2, 0, 0], 3, true)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [1, 2, 3, -1, 4, 4], 5, true)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [1, 3, 7, 5, 3], 9, true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, 8, 7, 5], -3, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [-2, -3, -3, -4], 0, true)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [-3, -2, 4, 4, -2], 0, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [-1, 1, 2, 3, -1, 4, 4], 4, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [3, 5, 7], 11, true)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [-4, -3, -2, 4], 0, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [-3, -2, 4], 8, true)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [0, 1, 0], 4, true)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [1, 2, -5, -4, 4], 11, true)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [-4, -3, -2, 4, -2], 1, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [3, 1, 1, 4, 7, 10, 7], 6, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [1, 1, 1], 4, true)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [5.5, 6.2, 7.9, 8.1], 9, true)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [10, 20, -30, 40, -50], 15, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [100, -200, 300, -400, 500, -600], 100, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [1000, 500, 250, 125, 62.5, 31.25], 2000, true)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [10000000, 9000000, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [100, 200, 300, 0.1, 0.2, 0.3], 0, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [], 0, true)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [2000000, 10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [], -1, true)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [10000000, 9000000, 8000001, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [], 1, true)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [10, 20, -30, 40, -50], 20, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [1000, 500, 250, 125, 62.5, 31.25], 125, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [100, -200, 300, -400, 500, -600], 1, false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [5.5, 6.2, 7.9, 8.1], 500, true)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [100, 2000000, 300, -400, 500, -600], 100, false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [10000000, 9000000, 8000000, 7000000, 6000000, -200, 10000000], 10000001, true)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [10, 20, -30, 40, -50], 14, false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [100, -200, -400, 500, -600], 8000001, true)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [5.5, 6.2, 7.9, 8.1], 501, true)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [2000000, 10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000, 7000000], 10000001, true)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [5.5, 6.2, 7.9, 8.1], 10, true)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [2000000, 10000000, 9000000, 10, 8000000, 6000000, 2000000, 8000000], 10000001, true)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [], 7000000, true)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [5.5, 6.2, 7.9, 8.1, 6.2], 10, true)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000], 10000001, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [5.5, 6.2, 7.9, 8.1, 6.2, 6.2], 10, true)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [62.5, 16.953176162073675, 2.9851560365316985], 1, false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [2000000, 8000001, 10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [100, 2000000, 300, -400, 500, -600], -1, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [10000000, 9000000, 8000000, 7000000, 6000000, -200, 10000000], 10000002, true)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [0.1, 5.5, 6.2, 7.9, 8.1], 500, true)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [5.5, 6.2, 7.9, 8.1], 100, true)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000], 10000002, true)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [10000000, 9000000, 8000001, 8000000, 7000000, 6000000, 2000000, 7000000], 125, false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [2000000, 10000000, 9000000, 10, 8000000, 6000000, 2000000, 8000000], 10000002, true)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [100, -200, -400, 500, -600], 8000002, true)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [5.5, 6.2, 7.9, 8.565673083320917], 10, true)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [10, 20, -30, 40, -50], 499, true)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [10, 20, 21, -30, 40, -50], 15, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [100, 2000000, 300, 500, -600], 8000000, true)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [2000000, 10000000, 9000000, 10, 200, 7000000, 6000000, 2000000], 10000000, false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [1000, 500, 250, 125, 62.5, 31.25], 1999, true)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [5.5, 6.2, 8.565673083320917], 10, true)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000], 10, false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [100, 250, 2000000, 300, -400, 500, -600], 100, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [5.5, 6.2, 7.9, 8.1, 5.6573184258702085, 6.2], 10, true)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [5.5, 6.2, 7.9, 6.287047990560678, 8.1], 10000000, true)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [62.5, 16.953176162073675, 2.9851560365316985, 16.953176162073675], 1, false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [2000000, 10000000, 9000000, 10, 8000000, 6000000, 2000000, 8000000], 10000003, true)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000], 10000001, true)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [10, 20, 1, 40, -50], 15, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [2000000, 8000001, 10000000, 9000000, 10, 8000000, 7000000, 2000000, 6000000, 2000000], 10000001, true)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [2000000, 8000001, 10000000, 9000000, 10, 8000000, 7000000, 2000000, 6000000, 2000000, 2000000], 10000001, true)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [], 1000, true)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [2000000, 8000001, 1000, 10000000, 9000000, 10, 8000000, 2000000, 6000000, 2000000, 2000000], 499, false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [10, 20, -30, 40, 499], 14, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [5.5, 7.9, 8.1], 9, true)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [], -2, true)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [10, 20, -30, 40, -50], 19, false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [100, 250, 2000000, 300, -400, 500, -600], 1999, false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [1000, 500, 126, 250, 125, 62.5, 31.25, 31.25, 500], 2000, true)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [7.468707181862638, 5.5, 6.2, 7.9, 8.565673083320917], 10, true)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000], -50, false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000, 10000001], 10, false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [10, 20, -30, 40, -50], 13, false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [100, -200, 300, -400, 500], 1, false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [5.5, 6.2, 8.565673083320917, 6.2], 10, true)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [], 1001, true)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [10000000, 9000000, 8000000, 7000000, 6000000, 2000000], 8000002, false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [10, 20, 21, -30, 40, -50], 14, false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [100, 200, 300, 0.1, 0.2], 0, false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000, 10000001], 0, false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [100, 200, 300, 0.1, 0.2], 9000000, true)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [-200, 10, 20, -30, 40, -50], 8000000, true)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000], 100, false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [5.5, 6.2, 7.9], 11, true)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [16.953176162073675, 2.9851560365316985], 1, false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [100, -200, 300, -400, 500, 300], 1, false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [-200, 300, -400, 500, -600], 100, false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [10, 20, -30, 40, -50, 20], 499, true)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [10, 20, -30, 40, 20, -50], 19, false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [5.5, 2.8, 6.2, 8.1], 9, true)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [0.1, 5.5, 7.9, 8.1], 500, true)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [100, -200, 300, -400, 500, 499, -600], 1, false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [10, 20, 1, 40, 9, -50, -50], 499, true)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [100, -200, 300, 0, 500, 300], 9, false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [2000000, 9000000, 8000000, 6000000, 2000000, 8000000], -51, false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [-200, 300, -400, -600, 300], 100, false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [5.5, 6.2, 7.9, 8.1, 6.2, 6.2], 8000001, true)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000, 10000001], 8000001, false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [5.5, 2.8, 6.2, 8.1], 7000001, true)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [-200, 300, 8000000, -400, -600, 300], 100, false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [5.5, 6.2, 7.9], 13, true)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [1000, 500, 250, 125, 6.635714530100879, 62.5, 31.25], 2000000, true)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [100, 250, 2000000, 300, -400, 500, -600], 1998, false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [10000000, 9000000, 1998, 8000000, 7000000, 6000000, 2000000], 100, false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [100, 2000000, 300, -400, 500, -600], -2, false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [5.5, 6.2, 7.9, 8.1, 5.6573184258702085, 6.2, 7.9], 10, true)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1.5, 1000, 500, 250, 125, 6.635714530100879, 62.5, 31.25], 2000000, true)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [2000000, 10000000, 9000000, 10, 8000000, 7000000, 6000000, 1001, 2000000, 7000000], 10000000, false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [10000000, 8000002, 9000000, 8000001, 8000000, 7000000, 6000000, 2000000, 7000000], 125, false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [10, 20, 1, 40, 9, -50, -50], 500, true)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [2000000, 10000000, 9000000, 10, 8000000, 6000000, 2000, 8000000], -199, false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [-200, 300, 8000000, -400, -600, 300], 1001, false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000, 8000000], 10000001, true)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000], 200, false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [100, -200, 300, -400, 500, 499, -600], 10000001, true)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [10, 20, 21, 300, -30, 40, -50, 10], 10, false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [100, -200, -400, 500, -600], 10, false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [9.263975784000001, 5.5, 6.2, 8.565673083320917, 6.2], 10, true)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [5.5, 2.8, 6.2, 8.1], 10000001, true)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000], 9999999, false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [2000000, 10000000, 9000000, 10, 8000000, 6000000, 2000000, 8000000, 2000000], 10000001, true)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [100, 200, 300, 0.1, 0.2, 0.3, 0.2], -1, false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [5.5, 6.2, 3.18463343128131, 7.9, 8.1, 5.6573184258702085, 6.2], 10, true)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [100, -400, 499, -600], 8000001, true)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [8000001, 10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [2000000, 10000000, 9000000, 10, 8000000, 6000000, 2000, 8000000], 7000001, false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [10, -400, 20, -30, 40, 499], 40, false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [8000001, 9999998, 10000000, 9000000, 10, 9999999, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [5.5, 2.1549458848411773, 6.2, 7.9], 10, true)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [5.5, 2.1549458848411773, 6.2, 7.9], 9, true)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [10000000, 9000000, 8000000, 6000000, -200, 10000000], 10000001, true)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [10, 20, -30, 40, -50], 12, false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [10000000, 9000000, 8000001, 8000000, 7000000, 6000000, 2000000], -200, false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [10000000, 9000000, 1998, 8000000, 7000000, 6000000, 2000000, 6000000], 100, false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [100, 300, 0.1, 0.2], 9000000, true)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [5.5, 6.2, 7.9, 5.5], 11, true)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1000, 500, 250, 125, 6.635714530100879, 62.5, 31.25], 2000001, true)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [9, 20, 2000, 40, -50], 499, false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [10, 20, 21, -30, 40, -50], 7000001, true)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [-200, 10, 20, -30, 40, 8000000, -50], 8000000, false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [2000000, 8000001, 10000000, 9000000, 10, 8000000, 7000000, 2000000, 6000000, 2000000, 2000000], 10000002, true)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [100, -200, 0, 500, 300], 9, false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [100, -200, 300, -400, 500, -600, 500], 19, false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [100, 2000000, 10000002, 500, 8000002], 8000000, false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [2000000, 10000000, 9000000, 10, 8000000, 7000000, 6000000, 2000000, 7000000], 10000000, false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [5.5, 2.8, 8.1], 7000001, true)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [], 999, true)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [-200, 300, 8000000, -400, -600, 300, 300], 125, false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [5.5, 6.2, 8.462009039856612, 8.565673083320917], 10, true)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [2000000, 8000001, 1000, 10000000, 8000001, 10, 8000000, 2000000, 6000000, 2000000, 2000000], 9999998, false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [5.5, 6.2, 7.9, 8.1, 8.855464118192813, 5.6573184258702085, 6.2], 10, true)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000], 10000000, false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [8000001, 9999998, 10000000, 9000000, 10, 9999999, 8000000, 7000000, 6000000, 2000000, 9999998], 20, false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [10000000, 9000000, 8000001, 8000000, 7000000, 6000001, 2000000, 7000000], 125, false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [10, 20, 1000, -30, 40, -50], 15, false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [10, 20, -30, 0, 40, -50], 13, false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [2000000, 10000000, 9000000, 8000000, 6000001, 2000000, 8000000], -50, false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [2000000, 10000000, 10, 200, 7000000, 6000000, 2000000], 10000000, false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [100, -200, 300, 9999998, -400, 500, 499, -600], 10000002, true)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [2000000, 10000000, 9000000, -30, 10, 8000000, 6000000, 2000000, 8000000], -2, false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [100, -200, -400, 500], 6000000, true)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [2000000, 8000001, 10000000, 9000000, 10, 8000000, 7000000, 2000000, 6000000, 10, 2000000, 2000000], 10000001, true)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [100, -200, -400, 500, -600], 40, false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [5.5, 6.2, 7.9, 6.287047990560678, 7.938381848412779, 8.1, 7.9], 10000000, true)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [10, 6000001, -30, 40, -50], 13, false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [5.5, 6.2, 7.9, 8.1], 9999999, true)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [10, 20, -30, 40, -50, 20], 126, true)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [10000000, 9000000, 8000001, 8000000, 7000000, 6000000, 2000001], 10000001, true)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [5.5, 6.2, 7.9, 8.1, 8.855464118192813, 5.6573184258702085, 11.869088428731756, 6.2], 10000001, true)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [100, 9999999, -400, 19], 8000001, false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [8000001, 1000, 9999998, 10000000, 9000000, 10, 9999999, 8000000, 7000000, 6000000, 2000000, 9999998], 20, false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [], 2000, true)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 7999999], 125, false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [-200, 10, 20, -30, 40, -50], 9000000, true)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [-200, 10, -200, 11, -30, 40, -50], 8000000, true)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [5.5, 2.1549458848411773, 6.2, 7.9], 9999999, true)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [10, 20, -30, 40, 500, 20], 126, false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [10000000, 9000000, 8000000, 7000000, 6000000, 2000000, 6000000], 99, false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [2.194922883433771, 6.2, 7.9, 8.1], 9999999, true)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [1, 0, 1, 0, 0, 0, 1, 0, 1, 0], -1, false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1000, 500, 250, 125, 6.635714530100879, 62.5, 31.25, 31.25], 499, false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [2000000, 501, 10000000, 9000000, 8000000, 6000000, 2000000, 8000000, 8000000], 10000001, true)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [10, 20, 14, 40, -50], 12, false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [10, 20, -30, 40, -50, -50], 12, false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000, 10000001], 8000002, false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [5.5, 6.2, 7.9, 8.1, 6.2, 6.2], 1, false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 7999999], 200, false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [100, -200, 300, -400, 500], 12, false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [0.1], 1001, true)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [100, -200, 300, -400, 500, 499, -600], 9000000, true)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [1000, 500, 250, 125, 6.635714530100879, 62.5, 31.25, 31.25, 100], 499, false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [2000000, 10000001, 9000000, 8000000, 6000000, 2000000, 8000000], 10000001, false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [2000000, 10000002, 8000002], 2000, false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [5.5, 6.2, 7.934953681964755, 8.1, 5.6573184258702085, 6.2], 10, true)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [10, 20, -30, 40, -50, -50], -61, false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [2000000, 10000000, 9000000, 8000000, 6000000, 8000000], 9999999, false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [100, 2000000, 300, -400, 500], -1, false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [10, 20, -30, 40, 499, -30], 14, false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [5.5, 2.8, 6.2, 8.1], 2000001, true)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [100, 2000, -200, 0, 500, 300], 13, false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [2000000, 9000000, 8000000, 6000000, 2000001, 8000000], -51, false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [100, 9999999, -400], 8000001, false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [8000001, 9999998, 9000000, 10, 9999999, 8000000, 7000000, 6000000, 2000000], 10000001, true)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [100, -200, 300, -400, 500, -600, 300], 1, false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [2000000, 9000000, 8000000, 6000000, 2000001, 8000000], -52, false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [2000000, 10000000, 200, 7000000, -30, 6000000, 2000000], 10000000, false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [5.5, 6.2, 7.9, 8.565673083320917], 13, true)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [6.2, 7.9, 8.1, 6.2, 6.2], 8000001, true)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [10000000, 9000000, 10000001, 10, 8000000, 6000000, 2000000, 10000001, 10000000], 10, false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [2000000, 10000000, 9000000, 8000000, 6000000, 2000000, 7999999, 2000000], 200, false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [10000000, 9000000, 10000001, 9, 8000000, 6000000, 10000001], -400, false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [10, 20, 21, 300, -30, 40, 11, 10], 10, false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [10, 20, -30, -50, 40], 13, false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [5.5, 2.1549458848411773, 6.2, 7.9], -30, false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [-200, 300, 8000000, -400, -600, 300, -200], 100, false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [10000000, 9000000, 10000001, 2000001, 10, 8000000, 6000000, 2000000], 10, false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [5.5, 6.2, 7.9], -1, false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [9, 20, 40, -50], 499, true)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [-200, 300, 8000000, -600, 300], 100, false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [100, 9999999, -400, 19], 8000000, false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [2.194922883433771, 6.2, 7.9, 8.1], 9999998, true)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [5.5, 2.194922883433771, 6.2, 8.1], 125, true)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [100, 1999999, 2000000, 300, 500, -600], 8000000, true)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [10, 20, -30, 40, -50], 16, false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [5], 5, false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [10], 5, false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [4], 5, true)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [5, 5, 5], 5, false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [1, 2, 3, 4], 5, true)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [10, 20, 30], 5, false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [-5, 10, -3, 1], 0, false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [0, 0, 0, 0], 5, true)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [-5, -4, -3], -6, false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [10000000, 9000000, 8000000, 7000000, 6000000, 2000000], 2000, false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [10, 20, -30, 40, -50], 6000000, true)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [100, 200, 300, 0.1, 0.2, 0.3], 6000000, true)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [10, 20, -30, 40, -50, 20], 6000000, true)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [10000000, 9000000, 8000000, 2000, 6000000, 2000000], 2000, false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [5.5, 6.2, 7.9, 8.1], 300, true)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [6.2, 7.9, 8.1], 300, true)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [100, 200, 300, 0.1, 0.2, 0.3], 40, false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [5.5, 6.2, 7.9], -200, false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [5.5, 6.2, 7.9], 8000000, true)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [5.5, 6.2, 7.9], 300, true)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [100, 200, 300, 0.1, 0.2, 0.3, 0.2], 0, false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [5.5, 6.2, 7.9, 7.9], 300, true)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [6.2, 7.9, 7.9], 300, true)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [10000000, 9000000, 8000000, 2000, 6000000, 2000000], 10000001, true)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [100, 200, 300, 0.1, 0.2, 0.3, 0.2, 100], 0, false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [100, -200, 300, -400, 500, -600], 2000, true)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [6.2, 7.9], -201, false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [1000, 500, 250, 125, 62.5, 30.807804019985152], 2000, true)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [1000, 0.7, 500, 250, 125, 62.5, 31.25], 2000, true)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [6.4133956835438735, 7.9], -200, false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [10, 20, 15, 40, -50, 20], 6000000, true)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [7.9, 7.9, 7.9], 1000, true)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [10, 20, -30, 40, -50, 20], 9, false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [100, 200, 300, 0.06967522411157957, 0.2, 0.3, 0.2, 100], 0, false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [1000, 500, 250, 125, 62.5, 30.807804019985152], 8000000, true)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [10, 20, -30, -51, 40, -50, 20], 6000000, true)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [5.766499924540022, 7.9, 7.9], 300, true)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [5.5, 6.2, 7.9, 6.2], 300, true)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [10, 20, -51, 40, -50, 20], 6000000, true)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [5.5, 6.2, 7.9, 6.2], 301, true)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [100, 200, 300, 0.1, 0.2, 0.3, 0.2], 40, false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [10000000, 9000000, 8000000, 2000, 6000000, 500, 2000000], 2000, false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [10, 20, -51, 40, -50, 200, 20], 6000000, true)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [5.5, 6.2212876393256, 6.2, 7.9, 6.2], 302, true)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [1000, 500, 250, 125, 62.5, 30.807804019985152, 500], 2001, true)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [1000, 500, 250, 62.5, 30.807804019985152], 2000, true)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [5.5, 5.50048632089892, 7.9, 7.9], 300, true)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [1000, 500, 250, 62.5, 30.807804019985152, 62.5], 2000, true)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [5.5, 6.2, 8.8519061638015], 300, true)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [5.5, 5.50048632089892, 7.9], 300, true)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [5.5, 7.9], -200, false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [10000000, 9000000, 8000000, 2000, 6000000, 100, 8000000], 2000, false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [5.5, 7.9], -199, false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [100, 200, 300, 0.1, 0.2, 0.3, 0.2, 100], 9, false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [1000, 500, 250, 62.5, 30.807804019985152], -200, false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [500, 250, 62.5, 30.807804019985152], 2000, true)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [6.576799211228067, 5.5, 5.50048632089892, 6.2212876393256, 7.9, 7.9], 300, true)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [100, 200, 300, 0.1, 0.2, 0.3], 302, true)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [6.2, 7.9], 250, true)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [6.576799211228067, 5.5, 5.50048632089892, 6.2212876393256, 7.9], 300, true)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [10, 20, -30, 39, 40, -50], 6000000, true)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [5.5, 7.9], 2001, true)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [5.871122108907659, 6.2, 7.9, 6.2], 301, true)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [5.5, 6.2212876393256, 6.2, 7.9, 6.2], -200, false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [10, 20, -30, 39, 40, -50], 302, true)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [1000, 500, 250, 6000000, 62.5, 31.25], 2000, false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [10000000, 9000000, 8000000, 2000, 6000000, 2000000], 10000000, false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [5.5, 5.50048632089892, 0.5, 7.9, 7.9], 300, true)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [6.2, 7.9], 299, true)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [1000, 500, 250, 125, 30.807804019985152, 500], 2001, true)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [10, 20, -30, -51, 40, -50, 20], -399, false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [10000000, 9000000, 8000000, 2000, 6000000, 500, 2000000], 15, false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [5.5, 6.6284378542197375, 5.50048632089892, 7.9, 7.9], 300, true)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [6.990844960737688, 5.5, 6.2, 7.9, 8.1], 300, true)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [6.2], -201, false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [100, 200, 0.1, 0.2, 0.3, 0.2], 0, false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [5.5, 6.38359489632532, 8.8519061638015], 300, true)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [6.2, 7.9, 7.9], 299, true)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1.430414675639685, 6.2, 7.9, 0.32055210364227493], 300, true)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [100, 200, 300, 0.2, 0.3], 1, false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [7.9, 7.9, 7.9, 7.9], 1000, true)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [5.5, 6.878384299672373, 7.9], 15, true)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [30, 97, 90, -200, 59], 0, false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [30, 97, 90, 59], 0, false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [5.5, 6.6284378542197375, 5.50048632089892, 7.9, 7.9], 299, true)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [1000, 500, 250, 125, 62.5, 30.807804019985152], 7999999, true)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [6.2, 7.9, 6.2], -201, false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [1000, 500, 250, 62.5, 62.534685136963134, 30.807804019985152, 62.5], 2000, true)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [10000000, 9000000, 8000000, 2000, 6000000, 100, 8000000], -50, false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [6.110733640513043, 5.5, 6.2], 8000000, true)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [10, 20, -51, 40, -50, 20, 40], 6000000, true)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [10, 20, -51, 40, -50, 20, -51], 6000001, true)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [100, 200, 300, 0.1, 0.2, 0.3, 0.2, 100], 8, false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [2.5, 7.9, 7.9, 7.9], 1000, true)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1000, 500, 250, 62.5, 30.807804019985152, 62.5], 200, false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [-400, 100, -200, 300, -400, 500, -600, -600], 302, false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [100, 200, 300, 0.06967522411157957, 0.2, 0.3, 0.2, 100, 0.2], 0, false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [10000000, 9000000, 8000000, 2000, 6000000, 100, 8000000], 10000001, true)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [5.871122108907659, 6.2, 7.9], 301, true)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [7.9, 7.9, 7.9, 7.9, 7.9], 1000, true)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [6.576799211228067, 5.5, 1.5311576847949309, 5.50048632089892, 6.2212876393256, 7.9, 7.9], -199, false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [3.284373826304595, 1000, 500, 250, 62.5, 30.807804019985152, 500], 2000, true)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [7.9, 7.9, 7.9, 7.9, -0.28791951724548404, -0.28791951724548404], 1000, true)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [0.2, 62.5, -63.579573934400166, 0.5, 98.82739614126038, -0.28791951724548404, -50.78504214587984, 58.062454697705476, 55.110190228263775, 10.520189946545017], 0, false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [10, 20, -30, 40, -50], 59, true)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1000, 500, 250, 62.5, 30.807804019985152, -50.78504214587984, 62.5], 2000, true)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [10000001, -200, 300, -400, 500, -600], 1999, false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [5.5, 6.2], 300, true)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [10000000, 9000000, 7999999, 2000, 6000000, 2000000], 10000001, true)
    puts "ok 424 HEP_OK_TOKEN"
  end
end
