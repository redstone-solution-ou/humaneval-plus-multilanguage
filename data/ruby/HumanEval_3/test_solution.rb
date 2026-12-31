require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, operations, expected)
    got = below_zero?(operations)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [], false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 2, -3, 1, 2, -3], false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 2, -4, 5, 6], true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [1, -1, 2, -2, 5, -5, 4, -4], false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [1, -1, 2, -2, 5, -5, 4, -5], true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1, -2, 2, -2, 5, -5, 4, -4], true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [0], false)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [0, 0, 0, 0], false)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [1, 2, 3, -6], false)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [-1, -2, -3, 6], true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [1, 2, 3, 4, -10, 5, 6, -15], true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [10, -20, 30, -40, 50, -60], true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [5, -10, 15, -20, 25, -30, 35, -40, 45, -50], true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1], false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [10, -15, 20, -25, 30, -35, 40, -45], true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, -2, 3, -4, 5, -6, 7, -8, 9, -10], true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [15, 2, 3, -6], false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [-1, -3, 6], true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [1], false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [1, 3], false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [-1, -3, 6, -3], true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [1, -2, 3, -4, 5, -6, 9, -10, -6], true)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, -1, 1, -1, 1, -1, 1, -1, -1, -6], true)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [-1, -2, 0, 6], true)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [-1, -3, 6, 7], true)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [30, 1, 1], false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1], false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [1, 3, -6], true)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [1, -1, 1, -1, 1, -1, 1, -1, -1, -6, -1], true)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [0, 35], false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [1, -2, 3, -4, 4, -6, 7, -8, 9, -10, -8], true)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [-1, -3, 0, 6, 9], true)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [1, -1, 1, -1, 1, -1, 1, -1, -1, -6, -6], true)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [1, 2, 3, 4, -10, 5, 6, -15, 3], true)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [-1, -2, -3, 6, -1], true)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [2, 3, 4, -10, 5, 6, -15, -6], true)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [1, 2, 3, 4, -10, 5, 6, -15, -10, 3, 3], true)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [-1, -20, 0, 0], true)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [-1, -2, -3, 6, 7], true)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [0, 0, 0, 0, 0], false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [10, -15, 20, -25, 30, -4, 40, -45, 40], true)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [-2, 0, 6], true)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [1, -3], true)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [-8, -20, 30, -40, 50, -60], true)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [-15, 1, 1, 1, 1], true)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [1, -3, -15], true)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1], false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [-15, 1, 1, 0, 1], true)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [-2, -3, 6, -1], true)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -4, -7], true)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [1, 2, 3, -6, -6, -6], true)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [-1, -20, 0, 0, -1, -25], true)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [-1, 1, -1, 1, -1, 1, -1, -1, -6], true)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [-1, -3, 6, 7, 6, -1], true)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [1, -1, 1, 35, 1, 1, -1, 1], false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [5, 15, -20, 25, -30, 35, -40, 45, -50, -21], true)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [1, 1, 1, 1, 4], false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [10, -20, 30, -40, 50, 6], true)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [1, -1, 1, -1, 1, 1, -1, -1, -6, -1], true)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [1, 2, 3, 4, -20, 5, 6, -15], true)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [10, 30, -40, 50, 6], false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 1, 1, 1, 4, 1], false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [0, 35, 1, 36, 36], false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 2, 3, 4, -20, 5, 6, -15, 5], true)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [-3], true)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [-8, -20, 30, -40, 50, 40], true)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [-1, -3, 0, 6, 9, 0], true)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [-15, 1, 0, 0, 1, -14, -14], true)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -4], true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [1, 2, 3, 4, -20, 5, 6, -15, -20], true)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [0, 0, 0, 0, -1], true)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [1, -1, 1, -1, 1, -1, 1, -1, -1, -6, -1, -1], true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [1, 0, 0, 0, -1, 3], false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [5, 15, -20, 25, -30, -40, 45, -50, -21], true)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [6], false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [-1, -20, 0, 0, -1, -25, -20], true)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [-1, -20, 0, 0, -1, -20, -1, -20], true)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [30, 1, 1, 1], false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [-1, -3, 0, 45, 9], true)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [-2, 0, 6, -2], true)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -2], false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [-2, 0, -2], true)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -4, -7, 1], true)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [30, -3, -15], false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [10, -14, 20, -25, -4, 40, -45, 40], true)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [15, 2, -6, -6, -6], true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -4, -7, 2, 10], true)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1], false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1, -8, -3], true)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [1, -1, 1, -1, 1, -1, 1, -1, -1, -6, -1, -1, 1], true)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [-2, 0, 6, -2, 0], true)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [-20, 30, -40, 50, 40], true)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [-1, -20, -1, 0, 0], true)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [-1, -3, 0, 6, -45], true)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [10, 40, -40, 6], false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [1, 2, 3, 4, -10, 5, 6, -15, 3, 4], true)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-1, -3, 0, 45, 9, 9], true)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [-2, -3, -1], true)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [-2, 0, 6, 0], true)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [5, -20, 25, -30, 35, -40, 45, -50, -21, -6], true)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [-2, 0, 0, 1], true)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [-1, 1, -1, 1, -50, 1, -1, -21, -6], true)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [-1, 35, 1, 36], true)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [0, 6, 0], false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [1, 2], false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 1, 1, 1, 4, 4], false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [100, -200, 300, -400, 500, -1000], true)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [-5, -10, -15, -20, -25, 50, 100], true)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1], true)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [100, -50, 20, -10], false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [1000000, -500000, -500000, 1000000], false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 2, 3, 4, 5, -15, 7, 8, 10, -19, 21], false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [-5, -10, -15, -20, 51, -25, 50, 100], true)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -31], true)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, -1], true)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21, -19], false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 2, 3, 4, 5, -15, 7, 8, 9, -18, 21, -19], false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [-1, 1, -1, -1, 1, 1, -11, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [1, 2, 3, 4, 5, -15, 8, 8, 9, -19, 21, -19], false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -31], true)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [1, 2, 19, -3, 4, -5, 6, -7, 8, -9, 10, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31], false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, -500000, 1, 0, 1, -1, 1, -1], true)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [-9, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [-5, 26, -15, -20, -25, 2, 50, 100], true)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [-500000, -500000, 1000000], true)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [99, 100, -50, 20, -10], false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [-500000, -500000, 1000000, 1000000], true)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [1, 1, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 8, 1, -1, 1, -1], true)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, 1], true)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [1, -1, 1, -1, 1, -1, 1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, -1, 11, -1], false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, -17, 18, -19, 20, -21, 22, -23, 23, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [100, 299, -200, 300, -400, 28, -1000], true)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [100, -200, 300, -400, 500, -1000, 500], true)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [99, 100, 28, -50, 20, -10], false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [-5, -10, -15, -20, 30, -1000, 50, 100, -1000], true)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [-5, 299, -200, 300, -400, 28, -1000, 300], true)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [1, 2, 3, 4, 5, -15, 6, 8, 8, 9, -19, 21, -19], false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [1, 2, 3, 4, 5, -15, 6, 8, 8, 9, -19, 21, -19, -19], true)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, 9, -19, 21, -19, 1], false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, 0, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [-5, 26, -15, -20, -25, 50, 100], true)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -31, -21], true)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [2, 3, 4, 5, -15, 7, 8, 9, -11, 21, 2], true)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [99, 100, 28, -50, 20, -10, 28], false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [-5, 299, -200, 300, -400, 28, 300], true)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [1, 2, -4, 4, 25, 2, -2, -2, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 51, 1, -1, 1, -1, 1, -1, 1], false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 8, 1, -1, 1, -1, 1], true)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, -1, 1, -11, -1, 1, 1, -1, -20, -1, 1, -1, 1, -1, 8, 1, -1, 1, -1, 1], true)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [4, 1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 8, 1, -1, 10, -1], true)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1], true)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21, -19, -15], true)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [2, 25, 3, -21, 5, -15, 7, 8, 9, -11, 21, 2], true)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [99, 20, -10], false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [-1, 1, -1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, 1], true)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [-1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 8, 1, -1, 10, -1], true)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [-5, 299, -200, 300, -400, 28, 300, -200], true)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -4, -11, 12, -13, 14, -15, 16, 18, -19, 20, -21, 22, -23, 24, -25, -2, 26, -27, 29, -29, 30, -31, -31, -21, -23], true)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [1, -1, 1, -11, -1, 1, 1, -1, -20, -1, 1, 1, -1, 8, 1, -1, 1, -1, 1], true)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [1, -1, 1, -1, 1, -1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4], false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [-500000], true)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -5, -1, -1, -1, 1], true)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, 2, 3, 4, 5, -15, 6, 8, 8, 9, -19, 21, -19, -19, 2], true)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [1, 2, -4, 4, 25, 2, -2, -2, -1, -1, -1, -1, -1, -1, 1, -2], true)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [-500000, 1000000, 1000000], true)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [-1, 1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, 1], true)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [1, 2, 3, 4, 5, -15, 8, 8, 9, -19, -19], true)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -10, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, 29, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [1, -1, -2, 1, -1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, 16, 1, 0, 1, -1, 1, -1], true)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, -1, 1, -11, -1, -20, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, 16, -1, 1, -1, 1, -1], false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [1, -1, 1, -1, 25, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, 16, -1, 1, -1, 1, -1], false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 14, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [-500001, -500000, -500001], true)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [-9, -1, 1, -11, -1, -1, 1, 1, -11, -1, -1, -11, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [1000000, -500000, -500000, -500000, 1000000], true)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [1, 2, 3, 4, 5, 18, -15, 0, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 6], false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 2, 3, 5, -31, 7, 8, 9, -19, 21, -19], true)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [-9, -1, 1, -11, -1, -1, 1, 1, -11, -1, -11, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [-5, 10, 299, -200, 300, -400, 28, 300, -200, 300, 28], true)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [1, -1, -1, 1, -1, 1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, -1, 11, -1], true)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [-10, 1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [1, 2, 3, 4, 5, -15, 7, 8, 9, 21, -19], false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, -1, -11, -1], true)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [1, -1, 1, -1, 25, 1, -1, 3, -1, 2, -3, 1, 500, -1, 1, -1, 16, -1, 1, -1, 1, -1], false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [1, -1, 1, -1, 1, -1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, -1, 11, -1], true)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [-500001, 1000000], true)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 0, -1, 1, -1, 51, 1, -1, 1, -1, 1, -1, 1], true)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [1, 4, 2, 3, 4, 5, -15, 6, 8, 8, -18, -19, 21, -19, -19, -19], true)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [1, 2, 3, 4, 5, 18, -15, -1, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 6], false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 13, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [-500001, -500000, -500001, -500001], true)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [1, -1, 1, -11, -1, -1, 1, 1, -11, 59, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, -1, -11, 1], true)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 1, -1, -1, 4, 1, -11, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [1, -1, 1, -11, -1, 1, -1, -20, -1, 1, 1, -1, 8, 1, -1, 1, -1, 1, -1], true)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [1, -1, -1, 1, -1, 1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, -1, 11, -1, 26], true)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 25, -1, 1, -1, 1, -1, -1], true)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [1, 2, -4, 4, 25, 2, -2, -2, -1, -1, -1, -1, -1, -1, 1, 25, 2], true)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, 24], true)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [100, -200, 300, -400, 500], true)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [1, -1, -1, 1, -1, 1, -1, 99, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 11, -1], true)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 51, 1, -1, 1, -1, 1, -1, 1, -1], false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [-20, -10, 1, 2, -3, 4, -5, 6, -7, 8, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -9], true)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [2, -20, 3, 4, 5, -15, 8, 8, 9, -19, 21, -19], true)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [-5, -10, -15, -20, 30, -1000, 50, 100, -1000, -15], true)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, -1, 1, -1, 1, -1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, 11, -1], true)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [100, -200, 300, -400, 500, 500], true)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [1, -1, 1, -1, 1, -1, 26, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1], false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [1, 4, 2, 28, 4, 5, -15, 6, 8, 8, -18, -19, 21, -19, -19, -19], true)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [-15], true)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 28, 1, -1, 1, -1, 1, 1, -1, 1, -1, -1, -11, -1], true)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1, -1, 1, -11, -1, -1, 1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, -1, 1, -11, -2, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [-500001], true)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21, -18, -19], true)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 1], false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, 30, -31], true)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [3, 1, 2, 3, 4, 5, -15, 7, 8, 9, -18, 21, -19], false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 2, 26, -27, 29, -29, 30, -31, -31, -21, 26], true)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [1, -1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [-5, 299, -4, -200, 300, -400, 28, 300, 300], true)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [1, -1, 1, -11, -1, -1, 1, 1, 1, -11, -1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 25, -1, 1, -1, 1, -1], true)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [-5, -200, 300, -400, 28, -1000, 300], true)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [100, 299, -200, 300, -400, 28, -1000, -1000], true)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, -17, 21, 18, -19, 26, 20, -21, -12, 22, -23, 23, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, -500000, -5, 0, 1, -1, 1, -1, -11], true)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21, 21], false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [1, 2, 3, 4, 5, 18, -15, 0, 7, 6, 8, 29, 8, 0, -19, 21, -18, 1, 4, 6], false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [-9, -1, 1, -11, -4, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [1, 1, -11, -1, 1, -5, -11, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, 300, 1, -1, 1, -2, -1, -1], true)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [1, 2, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -31, -11], true)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [-1, 1, -1, -1, -2, 1, 1, -11, -1, 1, -1, -1, 1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [-500001, 30, -500000, -500001], true)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, -1, -1, 1, -1, 1, -1, 100, 99, 1, -1, 1, -1, 1, -1, 1, -1, 1, -9, -1, 11, -1], true)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [1000000, -500000, -500000, 1000000, 1000000], false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -10, 12, -13, 14, -15, 16, -17, 18, -19, 20, -22, 22, 29, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [1, -1, 1, -1, 25, 1, -1, 3, -1, 2, -3, 1, 500, -1, 21, 1, -1, 16, -1, 1, -1, 1, -1], false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [99, 100, 28, -50, 20, -9, 28], false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [99, 100, 28, -50, 20, -8, 28], false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, -400, -1, -1], true)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [1, -1, 1, -11, -1, 1, 1, -11, 1, -1, 1, -1, -500000, -5, 0, 1, -1, 1, -1, -11], true)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [1, -1, 1, -1, 1, -1, 26, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -29, 1], true)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [-20, 1, 2, -3, 4, -5, -20, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -31], true)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 8, 29], false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [-500000, -500000, 4, 1000000, 1000000, 1000000], true)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [1, -1, 1, -1, -11, -1, -1, 1, 1, -1, -1, 1, -1, 1, -1, -1, 2, -1, 1, -1], true)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -31], true)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [-5, 26, -15, -20, -25, 2, 100], true)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [1, 2, 3, 4, 5, 30, -15, 0, 7, 6, 8, 29, 8, 0, -19, 7, 21, -18, 1, 4, 6], false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -25], true)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [1, -1, 1, 500, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 51, 1, -1, 1, -1, 1, -1, 1], false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, -17, 18, -19, 20, -21, 22, -24, 24, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [100, 300, -400, 28, -1000, -1000, 299], true)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 19, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -31, -21, -21, -31], true)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [26, 1, 2, -4, 4, 25, 2, -2, -2, -1, -1, -1, -1, -1, -1, 1, 25, 2], false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [1, -1, 1, -1, -11, -1, -1, 1, 1, -1, -1, 1, 1, -1, -1, 2, -1, 1], true)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [1, 1, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 0, 0, -1, 1, -1], true)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [99, -22, -20, -50, 19, -10], false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [1, -1, 0, 1, -11, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, -400, -1, -1, -1], true)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [-1, 1, -11, -1, -1, 1, 1, -11, 2, 1, -1, 1, -1, -1, 8, 1, -1, 10, -1], true)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [-5, -10, -15, -20, 30, -1000, 50, 100, -1000, -15, -15], true)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [-20, 1, 2, -3, 4, -5, -20, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, 28, -29, 31, -31, -31, -19], true)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, -1, 1, -11, -1, -1, 1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, -1, -1, -11, -1, 1], true)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [1, -1, 1, -11, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, -400, -1, -1], true)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 2, 3, 4, 5, -15, 4, 7, 8, 9, -19, 21], false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [10, 299, -200, 300, -400, 28, 300, -200, 300, 28], false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31, -13], true)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 18, -23, 24, -25, 26, -27, 25, 28, 30, -31], true)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [1, -1, 1, -11, -1, -1, 1, 1, -11, -24, 1, -1, 1, -1, -500000, 1, 0, 1, -1, 1, -1], true)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [2, 3, 4, 5, -15, 7, 8, 9, -11, 21, 2, 3], true)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [-9, -1, 1, -11, 1, 1, -11, -1, -11, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [1, 2, -4, -4, 2, -2, -2, -1, -1, -1, -1, -1, 1, -2], true)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 23, 16, -17, 18, -19, 20, -21, 22, -23, 24, -29, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [2, -20, 3, 4, 5, -15, 8, 8, 9, 21, -19, 4], true)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [1, 6, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 25, -1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [3, 1, 2, 3, 4, -200, -15, 7, 8, -18, 21, -19, -200], true)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [-1, 1, -1, 1, 8, -1, 1, 1, -3, 1, -1, -1, -1, 1, -1, 2, -1, 1, 1], true)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [-5, 26, -15, -25, 2, 100], true)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [1, -1, 1, -11, 299, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, 0, -1, 24, -1], true)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [-500000, -5, 999999, -500000, 1000000, 1000000, 1000000], true)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [1, 4, 2, 28, 4, 5, -20, -15, 6, 8, 8, -18, -19, 21, -19, -19, -19], true)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [1, 2, -4, 24, 25, -2, -2, -1, -1, -1, -1, -1, -1, 1, -2], true)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [99, -22, -50, 19, -10, 19], false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, -17, 21, 18, -19, 26, 20, -21, -12, 22, -23, 23, -25, 26, -27, 28, -29, 30, -31, 4, 4], true)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [1, 2, 3, 4, 5, 18, -15, 6, 8, -12, -19, 29, 8, -31, -19, 21, -19, 1, 4], true)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -4, -11, 12, -4, -13, 14, -15, 16, 18, -19, 20, -21, 22, -23, 24, -25, -2, 26, -27, 29, -29, 30, -31, -31, -21, -22, -23], true)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, -21, 22, -23, 24, -25, 26, -27, 25, 28, 30, -31], true)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 8, 1, -1, 1, -1, 1, -1], true)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, -1, 1, -1, 1, -1, 26, -1, 1, 7, -3, 1, -1, 1, -1, -1, 1, -1, 1, -29, 1], false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 2, 26, -27, 29, -29, 30, -31, -31, -21, 26, -9], true)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [1, 2, 3, 4, 5, -15, 8, 9, -18, 21, -19], true)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, 1, 4], false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [1, 2, 3, 4, 5, 18, -15, 8, 29, 8, -31, -19, 21, -19, 1, 4], false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -22, -15, 16, -17, 18, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [1, -1, 1, -11, -1, 1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [1, 2, 3, 4, 5, 18, -15, 0, 6, 8, 29, 8, -31, -19, 21, -19, 7, 1, 4, 6, 4], false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [-20, 1, 2, -3, 4, -5, -20, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -31], true)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [1, 2, 51, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [1, 4, 2, -9, 3, 4, 5, -15, 6, 8, 8, -18, -19, 21, -19, -19, -19, -9], true)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [-1, 1, -1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -19, -1, 1, -1, 1, -1, 1, 1], true)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [-5, -10, -15, -20, 51, -25, 50, 49, 100], true)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [1, -1, 1, -11, -1, -1, 1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11, 1], true)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [-50, -500000], true)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [1, 2, -4, 4, 25, -13, -2, -2, -1, -1, 0, -1, -1, -1, -1, 1, -1], true)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [-1, 1, -11, -1, -1, 1, 1, -11, 2, 1, -1, 1, -1, -1, 8, -1, 10, -1, -1], true)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, -4, 1, -1, 3], true)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, -17, 18, -19, 20, -21, 22, -24, 24, -25, 26, -27, 28, -29, 30, -31, 10], true)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [-500001, -500001, -500001], true)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 13, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, 24, -25, 26, -27, 28, -29, -31], true)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [99, 28, -50, 18, -8, 28], false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [-5, -10, -15, -20, 51, -25, 50, 49], true)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [299, -200, 300, -400, 28, 300, -200, 300, 28], true)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [1, -1, 1, -11, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 8, 1, -1, 1, -1, 1, 1], true)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [-50, -500001], true)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [4, 1, 2, 3, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [1, 2, -7, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 2, 26, -27, 29, -29, 30, -31, -31, -21, 26, -9, -11, -7], true)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [1, 2, 3, 4, 5, 30, -15, 0, 7, 6, 8, 29, 8, -19, 7, 21, 1, 4, 6, 1], false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [1, -1, -1, 1, -1, 1, -1, 100, 99, 1, -1, 1, 99, -1, 1, -1, 1, -1, 12, 11, -1], true)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [1, 2, -3, 4, -5, 6, -7, 14, 8, -9, 10, -11, 12, 28, -13, 14, -15, 26, -17, 21, 18, -19, 26, 20, -21, -12, 22, -23, 23, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [1, -1, 1, -11, 299, -1, -1, 1, 1, -1, 1, -1, 12, -1, 1, 1, -1, 1, 0, -1, 24, -1], true)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [1, 2, -4, 24, 25, -2, -2, -1, -1, -1, -1, -1, -1, 1, -2, -2], true)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [1, -1, 1, -11, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, -400, -1, -1, 1], true)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [21], false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [1, -1, 1, -1, -11, -1, -1, 1, 1, -1, -1, 1, 1, -1, -1, 2, -1, 1, 1], true)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [-10, -15, -12, -25, 50, 100], true)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [1, -1, 1, -1, 20, 1, -1, 26, -1, 1, 7, -3, 1, -1, 1, -1, -2, -1, 1, -1, 1, -29, -2, 1, -1], false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [-1, -11, -1, -1, 1, 1, -11, 2, 1, -1, 1, -1, -1, 8, -1, 10, -1, -1], true)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [-15, -15], true)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [1, -2, -2, 1, -1, -11, -1, -1, 1, 1, -11, 1, -1, 99, 1, -1, 16, 1, 0, 1, -1, -1], true)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [1, -1, 1, -1, 20, 1, -1, 26, -1, 1, 7, -3, 1, -1, 1, -1, -2, -1, 1, -1, 1, -29, -2, 1, -1, 26], false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, 1, 4, -15], false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [1, -1, 14, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, 16, -1, 20, 1, -1, 1, -1], false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [-5, -10, -15, -20, -25, 50], true)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -17, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, 30, -31, 8], true)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [1, 2, -4, 4, 2, -2, -2, -1, -1, -1, -1, -1, 1], true)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [-500001, -5], true)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 1, -11, -1, 1, -5, -11, 1, -1, 1, -1, 1, 0, 1, -1, 2, 1, -1], true)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1, -11], true)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [-1, 1, -1, 1, 8, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, 1], true)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [99, 100, 101, 28, -50, 20, -10, 99], false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [99, -10], false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [1, -1, 1, -11, -1, -1, 1, 1, -1, 1, 1, -1, 1, -1, 1, -1, -1, 1, -1, -400, -1, -1, 1], true)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [2, 4, 5, -15, 7, 8, 9, -11, 21, 2], true)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [-500001, 30, -500000, -500001, -500000, -500001], true)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [100, -200, -400, 500, 501], true)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [-9, -1, 1, -11, -1, -1, 1, 1, -11, -1, -11, 1, -1, 1, -1, 1, -1, 1, 20, -1, 1], true)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -13, 1, -1, 1, 0, 1, -1, 1, -1], true)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [1, -1, 1, -1, 1, -1, 1, 1, -3, 14, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, -3, 1, -1, 3], true)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 51, 1, -1, 1, -1, 1, -1, -1], false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [1, -1, 1, -11, -1, -1, 1, 1, 2, -11, -1, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -31, -21, 16], true)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [-10, -15, -12, -25, 50, 100, -25], true)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [99, -1, 100, 28, -50, 20, -10], false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [1, -1, 1, -1, -11, -1, -1, 1, 1, -1, -1, 1, 1, -1, -1, 2, -1], true)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [100, 59, 300, -400, 500, -1000], true)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [-9, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -11, 12, -13, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [2, -1, 1, -11, -1, -7, 1, -11, 1, -1, 1, -1, -500000, -5, 0, 1, -1, 1, -1, -11], true)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [1, -1, 1, -1, 1, -1, 1, 1, -3, 14, -1, -24, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [1, 2, -4, 4, 25, 5, -13, -2, -2, -1, -1, 0, -1, -1, -1, -1, 1, -1], true)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [1, -1, 1, -1, 1, -1, 26, -1, 1, 7, -3, 1, -1, 1, -1, 1, -1, 1, -29, 1], false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [1, -1, 1, -1, 25, 1, -1, 3, -1, 1, -3, -1, 1, -1, 16, -1, 1, -1, 1, -1], false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [-20, 1, 2, -3, 4, -5, -20, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -31], true)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [100, 300, -400, 500, -1000, 500], true)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [1, -1, 1, -1, 1, -1, 26, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, -1, 1], false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1, -1, 1, -11, -1, -1, 1, 1, -10, -1, 28, 1, -1, 1, -1, 1, 1, -1, 1, -1, -1, -11, -1], true)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [1, -1, 1, -1, 1, -1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, 11, -1, -1], true)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, -22, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -50, 30, -31, -31], true)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [1, 2, 3, 4, 5, -15, 6, 8, 8, 5, 9, -19, 21, -19, -19], false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [1, 2, -4, -2, 4, 25, 5, -13, -2, -2, -1, 0, -1, -1, -1, -1, 1, -1], true)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [1, -1, 1, -11, -1, -1, 1, 1, 1, -11, -1, -1, 12, -1, 1, 1, -1, 12, 1, -1, -1, -11, -1], true)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [1, -1, 1, -1, 25, 1, -1, 3, -1, 1, -3, 1, -1, 1, 13, -1, 16, -1, 1, -1, 1, -1, 1], false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [1, -1, 1, -1, 0, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, -1, -1, 1, -1, -3, 1, -1, -2, 3, 1], true)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, -1, 1, -1, 1, -1, 1, 25, -1, 1, -1, 2, -1], true)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [1, 2, 3, 4, 5, 30, -15, 0, 7, 6, 8, 29, 8, 0, 7, 21, -18, 1, 4, 6], false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [-499999, -500000], true)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 25, -1, 16, 1, -1, 1, -1], true)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [-9, -1, 1, -11, -1, -1, 1, -11, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [1, -1, 1, -11, -1, 1, 1, -1, 1, -1, 0, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [-1, 1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, 23, -1, 1, -1, 1, 1], true)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [100, -200, -400, 501, 100], true)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [-5, -24, 26, -15, -20, -25, 2, 50, 3, 100], true)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [-5, -10, -15, -20, 51, -25, 50, 49, -25], true)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, -1, 1, -1, 1, -1, 2, 1, 1, -3, 14, -1, -24, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -4, -11, 12, -4, -13, 14, -15, 16, 18, -19, 20, -21, 22, -23, 24, -25, -2, 26, -27, 29, -29, 30, -31, -31, -21, 99, -22, -23, 20], true)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [1, 2, 4, 4, 5, -15, 8, 9, -18, 21, -19], false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [100, 2, 3, 4, 5, 18, -15, 0, 7, 6, 29, 8, 0, -19, 21, -18, 1, 4, 6], false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [1000000, -500000, -500000, 1000000, 1000000, 1000000], false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [99, 23, 20, -10], false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [-20, 1, 2, -3, 4, -5, 6, -7, -31, 8, -9, -31, -10, 12, -13, 14, -15, 16, -17, 18, -19, 20, -22, 22, 29, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [-20, 1, 2, -3, 4, -5, -20, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 29, 26, -27, 28, -29, 30, -31, -31, -27], true)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [1, 2, -3, 4, -5, 6, -7, 8, -9, -10, -11, 13, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [2, 3, 4, 5, -15, 6, 8, 8, 5, 9, -19, 21, -19, -19], true)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, -25, 12, -500000, -13, 14, -22, -15, 16, -17, 18, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [1, 2, 3, 4, 4, 18, -15, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 1], false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [1, 2, 3, 4, 5, -18, -15, 7, 8, 9, -19, 21, -19, -15], true)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 12, -1, 1, 1, -1, 1, -1, -1, 24], true)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 14, -1, 1, -1, -1, 1, -2, 1, -1], true)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [99, -9, 100, 28, -50, 20, -8, 28], false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -4, -11, 12, -4, -13, 14, -15, 16, 18, -19, 20, -21, 22, -23, 13, -25, -2, 26, -27, 29, -29, 30, -31, -31, -21, -22, -23], true)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -31], true)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [1, 2, 3, 4, 5, 30, -15, 0, 7, 6, 29, 8, 0, 7, 21, -18, 1, 4, 6], false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [1, 2, 3, 4, 5, 18, -15, 6, 8, -12, 29, 8, -31, -19, 21, -19, 1, 4, 2, 1], false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [-9, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [1, 0, 1, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 0, 1, -499999, 1, -1], true)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 501, 26, -27, 28, -29, 30, -31], true)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [1, 2, 3, 4, 5, -15, 7, 8, 9, -19, 21, -19, -14], true)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [1, 2, 3, 4, 5, 30, -15, 0, 7, 6, 29, 8, 0, 7, 21, -18, -9, 1, 4, 6], false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [-1, 1, -1, 1, 8, 1, -1, 0, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, 99, 99], true)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, -1, 1, -11, -1, -1, 1, 1, -17, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -12], true)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [2, 3, 4, 4, 18, -15, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 1], false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [2, -1, 1, -11, -1, -7, 1, -11, 1, -1, 1, -1, -500000, -5, 0, 1, -1, 1, -1, -10, -11], true)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [-27, -5, 299, -200, 300, 500, 28, 300], true)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [-500001, -500001], true)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [1, -1, 1, -1, -11, -1, -1, 1, 1, -1, -1, 1, 1, -1, -1, 2, -1, 14, 1], true)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [1, -1, 14, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, 16, -1, 20, 1, -1, 1, -1, 1], false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [1, -1, 1, -1, 20, 1, -1, 26, -1, 1, 7, -3, 1, -1, 1, -1, -2, -1, -1, 1, -29, -2, 1, -1, 26], false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [1, 2, -3, 4, -5, 6, -7, 8, -9, -10, -11, 13, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -12, -29, 30, -31], true)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [299, -200, 300, -400, 28, 300, -200, 300, 301, 300], true)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 18, -23, 24, -25, 26, -27, 25, 28, 30, -31], true)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [99, -22, -19, -20, -50, 19, -10], true)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [1, -1, 1, -11, -1, 1, 1, -11, 1, -1, 50, 1, -1, -500000, 2, -5, 0, 1, -1, 1, -1, -11, -1], true)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -25, -15, 16, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -31], true)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [2, 3, 4, 4, 18, -15, 6, 8, 29, 8, -31, -19, 21, -19, 1, 4, 1, 21], false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [-500001, -500001, -500001, -500001], true)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [-5, 299, -200, 300, -400, 28, -1000], true)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [20, 1, 1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 0, 0, -1, 1, -1, 0], false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [1, 2, -4, 4, -4, -7, -2, -2, -1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [1, 2, -3, 4, -5, 6, -7, 14, -9, 10, -11, 12, 28, -13, 14, -15, 26, -17, 21, 18, -19, 26, 20, -21, -12, 22, -23, 23, -25, 26, -27, 28, -29, 30, -31], true)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, -1, 1, -11, 299, -1, -1, -12, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, 0, -1, 24, -1], true)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [-1, 1, -1, -1, -2, 1, 1, -11, -1, 1, -1, -1, 1, 1, -1, 1, 0, 0, -1, -1], true)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [1, 2, 3, 4, 5, 2, -15, 7, 8, 9, -19, 21, -19, -14, 5], true)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [1, 2, 3, 4, 5, -15, 7, 9, -19, 21, -19, -15], true)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [-1, 1, -1, 1, 8, -1, -1, 1, -3, 1, -1, 1, -1, -19, -1, 1, -1, 1, -1, -13, 2, 1], true)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [1, 2, -3, 4, -5, 6, -7, 8, -9, -10, -11, 13, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -12, -29, 30, -31, 14], true)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, 30, -31, -25], true)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [1, 2, -4, 24, 25, -2, -2, -1, -1, -1, -1, -1, -1, 1, -2, 2], true)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, -1, -1, 1, -1, -3, 1, -1, -2, 1], true)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [1, -1, 1, -1, 1, 0, 26, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1], false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [-9, -1, 1, -11, -12, 1, 1, -11, -1, -11, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [-499999], true)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [1, -1, 1, -1, 25, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, 16, -1, 1, -1, 1, -1, 1], false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [1, -1, 1, -11, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, 25, -1, 1, -1, 1, -1], true)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [-9, 1, -11, -12, 1, 1, -11, -1, -11, 1, -1, 1, -1, 1, -1, 1, -1, -12], true)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [100, 300, -400, 500, -1000, 500, 300], true)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [1, 2, -3, 4, -5, 6, -7, 8, -9, -16, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 29, -29, 30, -31, -21, 16], true)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [3, 1, 2, 3, 4, 5, -15, 30, 7, 8, 9, -18, 21, -19], false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [1, -1, 1, -1, 1, -1, 16, 1, -1, 99, -1, 1, -1, 1, -1, 1, -1, 1, -1, 11, -1], false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [1, 51, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [1, -1, 1, -1, 1, -1, 26, 14, -1, 1, 7, -3, 1, -1, 1, -1, 1, -1, 1, -29, 1], false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [99, -22, -20, -50, 19, -10, 99], false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [1, -1, 1, -11, -1, -1, 1, 1, -10, -1, 28, 1, -1, 1, -1, 1, 1, -1, -1, -1, -11, -1], true)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [-20, 1, 2, -3, 4, -5, -20, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 28, -29, 31, -31, -31, -19], true)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [299, -200, 300, -400, 28, 300, 300, 16, 300], true)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [1, -1, 1, -11, -2, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, -1, 1, -2, -1, -11], true)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [2, 3, 4, 5, -15, 7, 8, 9, -11, 21, 2, 3, 2], true)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [-399, 100, -200, 300, -400, 500], true)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [1, -1, 14, 1, -1, 1, -1, 3, -31, 1, -3, 1, -1, 1, -1, 16, -1, 20, 1, -1, 1, -1], true)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [1, -1, 1, -11, -1, 1, 1, -1, -20, -1, 0, -1, 1, -1, 8, 1, -1, 1, -1, 1, 1], true)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [99, 50, 100, 101, 28, -50, 20, -10, 99], false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [1, -1, 1, -11, -1, 1, 1, -1, -20, -1, 1, -1, 1, -1, 8, 1, 1, -1, 19], true)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [-1, 1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, 23, -1, 1, -1, 1, 1, -3], true)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [31, 1, -1, 1, -1, 1, -1, 3, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, -4, 1, -1, -16, 3], false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [101, 28, -50, -10, 100], false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 14, -1, 1, -1, -1, 1, -1, 1, -17, -1], true)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [1000000, -499999, -500000, -500000, 1000000, -500000, -500000], true)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [1, 2, 19, -3, 4, -5, 6, -7, 8, -9, 10, 12, -13, 14, -16, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31], false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 0, -1, 1, -1, 8, 1, -1, 1, -1], true)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, 1, 4, 2], false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 13, -13, 8, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -19], true)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [1, -1, 1, -11, -1, -1, 1, 1, 1, -11, -1, 12, -1, 1, 1, -1, 1, -1, -1, -11], true)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [1, -1, 1, -11, -1, -1, 1, 1, -11, 1, -1, 1, -1, 49, 0, 1, -1, 1, -1, -11], true)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [-1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 10, -1], true)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [-20, 10, 299, -200, 300, -400, 28, 300, -200, 300, 28, 300, 299], true)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [-22, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, -21, 22, -23, 24, -25, 26, -27, 25, 28, 30, -31], true)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [1, -1, 1, -1, 1, 0, 26, -1, 1, -3, 1, -1, -1000, -1, -23, -1, 1, -1, 1, -1], true)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [4, 2, 3, -15, 7, 8, 9, -19, 21, 3], true)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [1, 2, 3, 4, 5, -31, 7, 8, 9, -19, 21, -19, -14, 7], true)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [-1, 1, -1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -19, -1, 1, -1, 1, -1, 1], true)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [-10, 1, -1, 1, -11, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1], true)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1], false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [1, -1, 1, -1, 1, -1, 1, -1, 1, -3, 14, -1, 1, -1, -1, 1, 0, 1, -1], true)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [99, 100, 28, -50, 20, 28, -50], false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 9, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [-1, 1, -1, 1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, 1, -1], true)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [1, -1, 1, -1, 1, -1, 26, -1, 1, -3, 1, -1, 1, -1, -1, 1, -1, 1, -29, 1, 1], true)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [100, 300, -1, -400, 500, -1000, 500, 300], true)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [-20, 1, 2, -4, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31], true)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [-1, 1, -1, 8, -1, 1, -1, 1, -3, 1, -1, 1, -1, -19, -1, 1, -1, 1, -1, 1, 1], true)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [1, -1, 1, -1, -1, 1, -1, 21, -1, 1, -3, 1, -1, -1, -1, 1, -1, -3, 1, -1, -2, 3, 1], true)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [-1, 1, -11, -1, -1, 1, 1, -11, 2, -2, 1, -1, 1, -1, -1, 59, 10, -1, -1], true)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [-9, -1, 1, -11, -4, -1, -1, 1, 1, -11, -1, 1, -1, 1, -1, 1, -1, 1, 3, -1, 1, -1, -1], true)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31, 20, -25], true)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [1, 3, 4, 5, 18, -15, 8, 29, 8, -31, -19, 21, -19, 1, 4], false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [99, -22, -19, -50, 19, -10], false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1000000, -500000, -500000, 1000000, 1000000, 1000000, 1000000, 1000000], false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [-500001, -500001, 0, -500001], true)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [-20, -10, 1, 2, -3, 4, -5, 6, -7, 8, 20, -29, -11, 12, -500000, -13, 14, -13, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, -9], true)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [99, 49, -22, -19, -20, -50, 19, -10], false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [1, -1, 1, -1, -1, 1, 1, -3, 14, -1, 1, -1, -1, 1, 6, 1, -1], true)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [99, -9, 28, -50, 20, -8, 28], false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [1, 2, 3, 4, 5, 30, -15, 0, 7, 6, 29, 5, 8, 0, 7, 21, -18, 1, 4, 6], false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [100, 299, -200, 300, -400, 28, -1000, -1000, 28], true)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [1, -1, 1, -11, 299, -1, -1, 1, 1, -11, -1, 1, -1, 12, -1, 1, 1, 13, -1, 1, 0, -1, 24, -1], true)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [1, -1, 1, -11, -1, 1, 1, -11, 1, -1, 50, 1, -1, -500000, 16, -5, 0, 1, -1, 1, -1, -11, -1], true)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [299, 300, -400, 28, 300, -200, 300, 301, 300], false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, 2, 3, 5, 18, -15, 6, 8, 29, 8, -31, -19, 21, 1, 4], false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, 4, 3, 4, 5, -15, 6, 8, 8, -18, -19, 21, -19, -19, -19], true)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, 22, -23, 24, -25, 26, -27, 25, 28, 30, -31, -25], true)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [1000000, -500000, -500000, 1000000, 1000000, -4], false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [99, 50, 100, 101, 28, -50, 20, -10, 100], false)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 2, 3, 4, 5, 18, -15, 6, 8, 29, 8, -31, 4, -19, 21, -19, 1, 4, 1], false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [1, 2, 3, 4, 5, 30, 3, -15, 0, 7, 6, 8, 29, 8, 0, -19, 7, 21, -18, 1, 4, 6, -19], false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [1, -1, 1, -11, -1, -1, 7, 1, 1, -11, -1, -1, 12, -1, 1, 1, -1, 12, 1, -1, -1, -11, -1], true)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-20, 1, 2, -3, 4, -5, 6, -7, 8, -9, 20, -29, -11, 12, -500000, -13, 14, -15, -16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 25, 28, -29, 30, -31, 16], true)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [-1, 1, -1, -2, 1, -11, -1, 1, -1, -1, 1, 1, -1, 1, 0, 0, -1, -1], true)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1, 2, -4, 4, 25, 2, -2, -2, -1, -1, -1, -16, -1, -1, -1, 1, 25, 2], true)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [-9, -1, 10, -11, -1, -1, 1, 1, -11, 6, -1, -11, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [1, 1, -11, -1, 1, -5, -11, 1, -1, 1, -1, 1, 0, 1, -1, 2, 1, -1, 0, 0], true)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [1, 2, -3, 4, -5, 6, -7, -16, 8, -9, -16, 10, -11, 12, -13, 25, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 2, 26, -27, 29, -29, 30, -31, -31, -21, 26], true)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [-5], true)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [10], false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [0, 0, 0, 0, 0, 0], false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [0, 0, 0, 1, 0], false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [0, 0, 0, -1, 0], true)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [1, 2, 3, -5, 4, -4], false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1000000000], false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13], true)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [100, 20, -10, -50], false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [1, 7, 2, 3, 6, 4, 5, 7, 8, 26, 9, -19, 21, 4], false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [-1001, 100, -200, 300, -400, 500, -1000], true)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [1, 6, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, 10, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [1000000, -500000, -500000], false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [1, 2, -3, 4, -5, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 8], true)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [-5, -15, -20, -25, 100], true)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [1000000, -500000, 1000000], false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [2, 3, 4, 5, -15, 7, 8, 9, -19, 21], true)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23], true)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [-5, -10, -15, -20, -24, 50, 100], true)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [14, 1000000, -500000, -500000], false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [1, 2, -4, 4, -4, 2, -2, -2, -1, 0, -1, -1, -1], true)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [7, 5, 1, 16, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [1000000, -500000, -500001, -500000], true)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [-27, -500000, -500000, 1000000], true)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [-5, -20, -25, 100, -5], true)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [1, 6, 7, 2, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [1, 2, -3, 4, -5, 5, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11], true)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [-5, -10, -24, -15, -20, -24, 50, 100], true)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [-5, -20, -25, 100, -5, -20, -25], true)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [1, 2, -3, 4, 24, -5, 6, -7, 8, -9, 10, -11, 12, -13, 30, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [1, 6, 2, 3, 6, 4, 8, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [2, 3, 4, 5, -15, 7, 8, 26, -19, 21, 9], true)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [0, 1, -1, 1, 300, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 0], false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1, 6, 7, 2, 6, 14, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [1, -1, 1, -1, 1, -1, 1, -1, -500000, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [7, 1, 2, -4, 4, -4, 2, -2, -2, -1, 0, -1, -1, -1], false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [300, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1], false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 7, 2, 3, 6, 4, 5, 7, 8, 26, -4, -19, 21, 4, 7], false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [1, 6, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 5], false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [1000000, 1000000, 1000000], false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [5, 1000000, -499999, 1000000, -499999, 1000000, 1000000], false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [0, 100, 20, -200, -50], true)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [2, 3, 4, 5, 7, 8, 26, -19, 21, 9], false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, -26, -21, 22, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12, 12], true)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, 19, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [-5, -10, -15, -20, -6, -25, 50, 100], true)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [-499999, 14, 1000000, -500000, -500000], true)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, -26, -21, 22, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12, 12, 2], true)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [-499999, 14, 1000000, -500000], true)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, -500001, -1, 1, -2, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [2, 3, 4, 5, -15, 7, 8, 9, -19, 21, 5], true)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23], true)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30, 1], true)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [5, 1000001, -499999, 1000000, -499998, 1000000, 1000000, 1000000, 5], false)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [4, 14, -11, 1000000, -500000, 14], false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [-5, -10, -15, -20, -25, 50, 100, -5], true)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [1, 19, 3, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 2, -3, 4, -20, -5, 6, -7, 8, -9, 4, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 20, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [-5, -10, -15, -25, 50, 100, -5], true)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [-1000, -500000, -500000, 1000000], true)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [2, 3, 4, 4, 5, -15, 7, 8, 9, -19, 21, 5], false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, 10, -26, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [100, -201, 300, 3, -1000], true)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [300, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, -4], false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -2, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [-5, -10, -15, -25, 50, 100, -5, -5], true)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [-5, -10, -15, -25, 50, 100, -5, -5, -5], true)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [100, -200, 300, -400, 5, 500, -1000], true)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [1, 2, -3, 4, -20, -5, 6, -7, 8, -9, 18, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 20, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 1000001, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23], true)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [-5, -20, -25, 100, -5, -20, -26], true)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [1, 6, 7, 2, 6, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -200, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [-5, -10, -15, -20, -24, 51, 100], true)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [-5, -10, -15, -20, -24, 50, 12], true)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [-5, -10, -15, -21, -25, 50, -16, 100], true)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1, -1, -1, 16, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 2, -4, 4, -4, 1, -2, -2, -1, 0, -1, -1, -1], true)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [1, 19, 3, 4, 5, -15, 7, 9, -19, 21], false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [-1001, 100, -200, 500, 300, -400, 500, -1000], true)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [2, 3, 4, 5, -15, 7, 8, 9, -19, 21, 9], true)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [-399, -1001, 100, -200, 300, -400, 500, -1000], true)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [-5, -15, -20, -25, -27, 100], true)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [5, 1, 16, 4, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, -30, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [-6, -10, -15, -20, -6, -25, 50, 100], true)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 20, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [-1001, 100, -200, 500, 300, -400, 2, 500, -1000, -1000], true)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, -2, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [100, 20, -200, -200], true)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [1, 2, -3, 4, -5, 5, -7, 9, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11], true)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, 2], true)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [2, 3, 4, 4, 5, 28, 7, 8, -500000, 9, -19, 21, 5], true)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -9, -15, -13, -23, -15, 12, 16], true)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, 19, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, 11, -15], true)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [0, 300, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -4, -1], false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [1, -1, -1, 16, 1, -1, 1, -1, 0, 1, -2, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1], true)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [1, 19, 3, 4, 5, -15, 7, 9, 51, 21], false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [1, 6, 7, 2, 3, 5, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [100, 6, 7, 2, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [7, 5, 1, 16, 4, 5, -15, 7, 9, -19, 21], false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [1, -1, 1, -1, 100, 1, -1, 1, -1, -500000, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [1, 6, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 5, 5], false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [5, 1000000, 20, 1000000, -200, 1000000, 1000000], false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [100, -201, 300, 3, -1000, -201], true)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, -17, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1001, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [300, -2, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1], false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [1, 2, -3, 4, -5, 5, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, 12, -15, -11], true)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [-20, -5, -21, -20, -25, 100, -5, -20, -26], true)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [1, 28, -26, -3, 4, -5, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 8, -3], true)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [-5, 99, -10, -15, -20, -24, 51, 100], true)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [301, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, -4, -4], false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [1, 2, -3, 4, -5, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, 30, -31, -15, 8, -5], true)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [-15, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -13, -23, -15, 12], true)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [1, 2, -4, -2, -4, 1, -2, -2, 0, -1, -1, -1], true)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [-5, -10, -6, -15, -25, 50, 100, -5, -5, 50], true)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [-15, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, 14, -499999, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -23, -15, 12], true)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [2, 3, 4, 5, -15, 7, 8, 9, 18, -19, 21, 9], true)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -22, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [301, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -4, -4], false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [2, 3, 5, -15, 7, 8, 26, -19, 9], true)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [1, -1, 1, -1, 0, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], true)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [2, 3, 4, 4, 5, -15, 7, 8, -19, 21, 5], true)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [-1, 1, -1, 11, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [30, 1, -1, 1, -1, 0, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [5, 1, 16, 301, 4, 5, -15, 7, 8, 9, -19], false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [5, 1, 16, 301, 4, 5, -15, 7, 8, 9, -19, 301], false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [100, 6, 7, 2, 6, 4, 5, -15, 7, 8, 9, -19, 26, 4], false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [-26, -500000, -7], true)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [1, 6, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 5, 5, 4], false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [1, 2, -4, 4, -4, 2, -2, -2, -3, -1, 0, -1, -1, -1], true)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [-5, -10, -24, -15, 301, -1000, -24, 50, 100, -20], true)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [1, 7, 2, 20, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [5, 1, 16, 24, 4, 5, -15, 7, 8, 9, -19, 301], false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [-25, 100, -201, 300, 3, -1000], true)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30, 1], true)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [1, 2, -26, -4, -2, -4, 1, -2, -2, 0, -1, -1, -1], true)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [5, 1, 16, 301, 4, 5, -15, 7, 8, 9, -4, -19, 301], false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [2, 3, 4, 5, -15, 7, 8, 9, -19, 5], true)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [1, -1, 1, -1, 1, -1, 1, -400, -1, 0, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [7, 5, 1, 16, 4, 7, 9, -19, 21], false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [-20, -5, -21, -20, -25, 100, -5, -20, -26, -5], true)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1], true)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30, 2], true)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [-5, -10, -15, -20, -24, 50, 100, 50], true)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [500, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [1, 2, 16, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 20, -21, 22, -23, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [1, 6, 7, 2, 6, 4, 5, -15, 7, 8, 9, -19, 21, 5, 4], false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [-1001, 100, 100, -200, 300, -400, -1001, 500, -1000], true)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [-5, -25, 100, -5, -20, -26], true)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [-2, 100, -201, 300, 3, -1000, -1000], true)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 1000001, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -14, -29, 30, -31, -15, -13, -23], true)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [28, 1, 16, 301, 4, 5, -15, 7, 8, 9, -4, -19, 301], false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [2, 3, 4, 4, 5, 28, -1000, 8, -500000, 9, -19, 21, 5], true)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30, 1, 8], true)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [-5, -10, -6, -15, -25, 50, 100, -5, -5, 49], true)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [-5, -15, -20, -25, 100, -15], true)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [-20, -5, -20, -25, 100, -5, -20, -26, -5], true)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [999999, -500001, -500000], true)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [30, 1, -1, 1, -1, 0, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, -1], false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [1, -1, 1, -1, 1, -1, 1, -23, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [1, -1, -1, 16, 1, -1, 1, -1, 0, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [1, 6, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 6], false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [-15, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, 24, -25, 26, -27, 28, -29, 30, -31, -13, -23, -15, 12, -13, 10], true)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [2, 3, 4, 4, -15, 7, 8, 9, -19, 21, 5], true)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [-5, -10, -15, -20, -24, 50, 99], true)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [1, 0, -1, 1, -1, -1, 0, 1, -1, -500001, -1, 1, -2, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [6, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 5], false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [2, 2, -4, -2, -4, 1, -2, -2, 0, -1, -1, -1], true)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [1, 2, -3, 4, -5, 5, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11, -15, 30], true)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [1000000, 1000000, -500000], false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [100, -201, 300, -1000, -201], true)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [-5, -10, -24, -15, -20, -24, 50, 100, 50], true)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -31, -1, -1], true)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [-5, -20, -25, 100, -5, -24, -19, -20, -26], true)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [1000000, 1000000, -499999, 1000000], false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [-400, 21, 1, 19, 3, 4, 5, -15, 7, 8, 9, -19, 21, 19], true)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [7, 5, 1, 16, 4, 22, -15, 7, 8, 9, -19, 21], false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [1, -2, -1, 1, -1, 1, -24, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 20, -1], true)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [1, -1, -1, 16, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, 1, -1, -1], true)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [1, -2, -1, 1, -1, 1, -24, -1, 1, -1, 0, 1, -1, 1, -1, 1, -2, 1, -1, 1, -1, 1, 20, -1], true)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [30, 1, -1, 1, -1, 0, -1, 1, -1, 0, 1, -1, 1, 2, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, -1, 1], false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [100, 20, -200, 99, -200], true)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [100, -201, 300, 3, -201], true)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [-5, -10, -15, -20, 50, 6], true)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, -17, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -31], true)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 1000001, -9, 10, -11, 12, -13, 24, 14, -15, 16, 14, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23], true)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [100, -50, 20, -10, -10], false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [3, 5, -15, 7, 8, 26, -19, 9, -15], true)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [1, -1, 1, -1, 1, -1, 1, -1, 2, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [1, 2, -3, 4, -5, 6, -23, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -27, -13, -23, -15, 12], true)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [0, 100, 20, -200, -50, 0], true)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30], true)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [-5, -20, 16, -25, 100, -5], true)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [1, -1, 1, -1, 1, 1, -1, -500000, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1, -1], true)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [1, 2, -3, 4, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -27, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, 30, -31, -15, 8, -5], true)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [1, -1, 1, -1, -1, -1, 1, -1, 1, -1, -2, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -499998, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -9, -15, -13, -23, -15, 12, 16], true)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [1, 2, -3, 4, -5, 5, -7, 9, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11, -21], true)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [1, 2, -3, 4, -5, 5, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -50, -11, -15, 30], true)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [-1, 1, 2, -4, -2, -4, 1, -2, -2, 0, -1, 12, -1, -1], true)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [1, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, 3, 2, 4], true)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [100, 6, 7, 2, 6, 4, 5, -15, 7, 8, -23, 9, -19, 21, 4], false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [-5, -20, 16, -25, 18, 100, -5], true)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -9, -15, -13, -500000, -23, -15, 12, 17], true)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [-1001, 100, -200, 500, 300, -400, 2, 500, -1000, 3, -1000], true)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [1, 2, -3, 4, -5, 6, -7, -499999, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 20, -21, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 20], true)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [1, 2, -3, 4, -5, 5, -7, 9, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -24, -29, 30, -31, -15, -11], true)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [7, 1, 2, -4, 4, -4, 2, -2, -2, -1, 0, -1, 30, -1, -4], false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [-5, -20, 16, -25, 18, 100, -5, 16], true)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [-1000, -500000, -1000, 1000000], true)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [1, 2, -3, 4, 24, -5, 6, -7, 8, -9, 10, -11, 12, -13, 30, 14, -15, 16, -7, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -201, -13, -23, -15, 12], true)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [1, -1, 1, -1, 100, 1, -1, -4, -1, -500000, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [1, 2, -3, 4, -5, 5, -7, 9, -9, 10, -11, 12, -13, 14, -15, 16, -17, 19, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11, -21], true)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [1, 2, -3, 4, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -27, -17, 18, -19, 21, -21, 22, -23, 24, -25, 26, -27, 28, 30, -31, -15, 8, -5, 4, -21], true)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -9, -15, -13, -500000, -23, -15, 12, 17, 3], true)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [1, 7, 2, 20, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 8], false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [100, 1000000, 1000000, -499999, 1000000, 1000000], false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [-9, 1, -22, 2, -499999, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30, 1], true)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [1, -1, 1, -1, 500, 1, 1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], false)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [1, 28, -26, -3, 4, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -7, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 8, -3], true)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [300, 1, 2, -4, 4, -29, -4, 2, -2, -2, -1, -1, -1, -1, -1, -4], false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [-399, -1001, 100, -200, 3, -400, 500, -1000], true)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, -17, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -16, -11], true)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [1, 2, -3, 4, -5, 5, -7, 18, -9, -11, 12, -13, 14, -15, 16, -17, 18, -19, 999999, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11], true)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [1, 19, 3, 4, 4, -15, 7, 9, 51, 21], false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [-5, -15, -20, -25, 100, -15, 100], true)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, -17, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -31, 1], true)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [6, 7, 2, 3, 6, 5, 5, -29, -15, 7, 8, 9, -19, 21, 4, 5], true)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [1, 7, 2, 3, 6, 4, 5, 7, 8, 26, -4, -19, 21, 4, 7, 21], false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, -17, 18, -19, 20, 16, 22, -23, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [-5, -20, -26, -25, 100, -5, -20, -26, -5], true)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [1, 6, 7, 2, 6, 5, -15, 7, 8, 8, -19, 21, 4], false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [1, 7, 2, 20, 3, 6, 5, -15, 7, 8, 9, -19, 21, 4], false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [500, 7, 2, 3, 6, 4, 5, -15, 7, 8, 9, -19, 21, 4, 4, -15], false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -22, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1], true)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [-5, -20, -25, 100, -20, -25], true)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [7, 5, 7, 16, 4, 5, -15, 7, 9, -19, 21], false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 8], true)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [1, 7, 2, 20, 3, 6, 4, 5, -15, 8, 9, -19, 21, 4, 8], false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -19, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30], true)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [1, 6, 7, 2, 6, 14, 5, -15, 7, 8, 9, -19, 21], false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [-26, -500000, -7, -500000], true)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [100, -201, 300, 3, -201, 3], true)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [301, 2, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, 1, -4, -4], false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [0, 1, -1, 1, 300, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -26, 1, -1, 1, -1, 0], false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [100, 18, -200], true)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [1, 6, 7, 2, -19, 6, 5, -15, 7, 8, 8, 8, -19, 21, 4, 2], true)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, -4, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, -26, -21, 22, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12, 12, 2], true)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [1, -1, 1, -1, 1, -1, 1, -400, -1, 0, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [1, -1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -2, -1, 1, -1, 1, -1, -1], true)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [20, -1001, 100, -200, 500, 300, -400, 500, -1000], true)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [7, 4, 1, 16, 4, 5, -15, 7, 9, -19, 21], false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [-5, -24, -15, -20, -24, 50, 100], true)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [1, 2, -3, 4, -5, 5, -6, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11, -29], true)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [1, 2, -3, 4, 24, -5, 6, -7, 8, -9, 10, -11, 12, -13, 30, 14, -15, 16, -7, -17, 18, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -201, -13, -23, -15, 12], true)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [1, -1, 1, -1, 1, -1, 1, 1, 20, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1], false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -28, 28, -29, 30, -31, -9, -15, -13, -500000, -23, -15, 12, 17], true)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, -15, 12], true)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [-9, 1, -22, 28, -499999, -3, 4, -5, 6, -7, 8, -9, -11, 12, -13, 14, -15, 16, -17, -27, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -13, -23, 30, 1], true)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [2, 3, 4, 4, 5, -15, 7, 8, -14, -19, 21, 4], true)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [1, -1, 1, -1, 1, -1, -1, 1, -1, -1, -2, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -2], true)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [1, -1, 0, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -31, -1, -1], true)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -31, -1, -2, -1], true)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [-5, -20, -25, -4, -5, -24, -19, -20, -26], true)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 99, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -499998, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -9, -15, -13, -23, -15, 12, 16, -499998], true)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 9, -1, -1], false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, -13, 14, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 8], true)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [1, -1, 0, 1, -1, 1, -1, 1, -1, 0, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -31, -1, -1], true)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [1, 19, 3, 28, 5, -15, 7, 9, 51, 21], false)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [2, 10, 4, 5, -15, 7, 8, -17, 18, -19, 21, 9, 5], false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [30, 1, 1, -1, 0, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1], false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [1, -200, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -9, -15, -13, -500000, -23, -15, 12, 17, 3, -25], true)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [1, -399, 7, 2, -19, 6, 5, -15, 7, 8, 8, 8, -19, 21, 4, 2], true)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [-5, -10, -24, -15, 301, -1000, -24, 50, -1000, -20], true)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 3, 99, 12, -13, 14, -15, 16, -17, 18, -19, 21, 21, -499998, -21, 22, -23, 24, -25, 26, -27, 28, -29, -8, 30, -31, -9, -15, -13, -23, -15, 12, 16, -499998], true)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 6, 20, -21, 22, 24, -25, -30, 26, -27, 28, -29, 30, -31, -15], true)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [1, 19, -6, 4, 4, -15, 7, 9, 51, 21], false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [1, 2, -3, 4, -5, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -15, 8], true)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [7, 5, 1, 2, -4, 4, -4, 2, -2, -2, -1, 0, -1, -1, -1], false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [-20, -5, -21, -20, -25, 100, -5, -20, -26, -5, -21], true)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [1, -1, 16, 1, -1, 1, -1, 0, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [2, -200, 3, 5, -15, 7, 8, 26, -19, 19, 9], true)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1], true)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [1000000, -500000, 1000000, -399], false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [100, -200], true)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [-5, -201, 300, 3, -201], true)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [1, 2, -3, 4, -5, 6, -7, -499999, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 20, -21, -23, 24, -25, 11, -27, 28, -29, -17, 30, -31, -15, 20, 4], true)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [7, 4, 1, 16, 4, -15, 7, 9, -19, 21], false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [1, 2, -4, 4, -4, 2, -2, -1, 0, -1, -1, -1, 0], true)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [-15, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, 14, -499999, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -23, -15, 12, -23], true)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, 8, -17], true)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [-5, -10, -24, -15, 301, -1000, -24, 50, -8, -20], true)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [-5, -10, -15, -20, 51, 50, 100, -5], true)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [-5, -20, -25, 100, -20, -26, -26], true)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -2, -1, 1, -1, 1, -1, -1, 1], true)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [1, 7, -1, 1, -1, 1, -1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 8, -1, 1, -1], false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [100, 20, -200, -3], true)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [301, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1, -4, -4, -4], false)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [1, 2, -3, 4, 24, -6, 6, -7, 8, -9, 10, 3, -11, 12, -13, 30, 14, -15, 16, -7, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -201, -13, -23, -15, 12, 20], true)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [7, 5, 1, 16, 4, 7, 10, 0, 21], false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [-399, -1001, 100, -200, 3, -400, 500, -1000, -200], true)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1], true)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [1, 2, -3, 4, -5, 6, -7, 8, 18, -9, 10, -11, 12, -13, 14, -200, 16, -17, 18, -19, 6, 20, -21, -12, 22, 24, -25, -30, 26, -27, 28, -29, 30, -31, -16], true)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [-1001, 100, 100, -200, 300, -400, 500, -1000], true)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [4, 14, -11, 1000000, 13, -500000, 999999, 14], false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [1, 2, -3, 4, 6, -25, -7, -9, 10, -11, 12, -13, 14, 0, -15, 16, -27, -17, 18, -19, 21, -21, 22, -23, 24, -25, 26, -27, 28, 30, -31, -15, -24, 8, -5, 4, -21], true)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [-1001, 100, 100, -200, 300, -400, 300, 500, -1000], true)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [1, 2, -3, 4, -5, 6, -25, -7, -9, 10, -11, 12, -13, 14, -15, 16, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -15, 8, 20], true)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [-15, 1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, 14, -15, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -30, 30, -31, -13, -23, -15, 12], true)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [1, -1, 1, -1, 1, 1, -1, -500000, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1, -1, 1], true)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [1, -1, 1, -1, 1, -1, 1, -23, 2, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [1, 2, -4, 4, -4, 2, -2, -3, -1, 0, -1, -1, -1], true)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [1, 2, -3, 4, -5, 5, -6, 8, -9, -11, 12, -13, 14, -15, 16, -17, 100, -19, 20, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -11, -29], true)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [7, 5, 7, 16, 4, 5, -16, 7, 9, -19, 21, -15], false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [300, 1, 2, -4, 4, -4, 2, -2, -2, -1, -1, -1, -2, -1, -1, -4], false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [7, 3, 4, 1, 16, 4, 5, -15, 7, 9, -19, 301], false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [1, -1, 1, -1, 500, 1, 1, 0, 1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 2, -1], false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [5, 301, 4, 5, -15, 8, 9, -4, -19, 301], false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [-5, -10, -15, -20, 51, 50, 100, -5, 51], true)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [-1, 1, -1, 11, -1, 1, -1, 0, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, -1, -1], true)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [100, 6, 7, 2, 6, 4, 5, -15, 7, 8, 9, -19, 26, -22, 4], false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [2, 3, -15, 7, 8, 26, -19, 9], true)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [14, 1000000, -500000, 1000000, -500000], false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [300, -2, 1, -10, -4, 4, -4, 2, -2, -2, -1, -1, -1, -1, -1], false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [1, 2, -3, 4, 24, -5, 6, -7, 8, -9, 10, -11, 12, -13, 30, 14, -15, 16, -7, -17, 18, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, -31, -15, -201, -13, -23, 12], true)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [14, 1000000, 13, -500000, 1000000, 1000001, -500000, -500000, 1000000], false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [1, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1, 1, -1, 1, -1, -1, 1, -1, -1], false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [1, -1, -1, 16, 1, -1, 1, -1, 0, 1, -2, -1, 1, -1, 1, -1, 0, -2, 1, -1, 1, -1, -1, 1, -1], true)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -11, 12, -13, 14, 19, -15, -17, 18, -19, 20, -21, 22, -23, 24, -25, 26, -27, 28, -29, 30, 11, -15, -3], true)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [-9, 1, -22, 2, -3, 4, -5, 6, -7, 1000001, -9, 10, -11, 12, -13, 14, 16, -17, 18, -19, 20, -26, -21, 22, -23, 24, -25, 26, -27, 28, -14, -29, 30, -31, -15, -13, -23, -9], true)
    puts "ok 902 HEP_OK_TOKEN"
  end
end
