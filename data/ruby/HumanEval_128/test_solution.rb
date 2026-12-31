require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = prod_signs(numbers)
    assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, [1, 2, 2, -4], -9)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [0, 1], 0)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 1, 1, 2, 3, -1, 1], -10)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [], nil)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [2, 4, 1, 2, -1, -1, 9], 20)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [-1, 1, -1, 1], 4)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [-1, 1, 1, 1], -4)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [-1, 1, 1, 0], 0)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [0, 0, 0, 0], 0)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [-1, -2, -2, -4], 9)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [-1, 0, 1, 2], 0)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [-2, -2, -2, 4], -10)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [1, 1, 1, 0], 0)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [-3, 5, -7, 9], 24)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [100, 10, 1, 0, -1, -10, -100], 0)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [2, 2, 2, 2, 2, 2, 2, -2], -16)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [1, 1, 1, -1, -1, -1, 0], 0)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [5, -3, 0, 4], 0)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [-1, 0, 2, 2, 2], 0)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [-1, 0, 1, -100, 0, 2], 0)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [-3, 5, -7], 15)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [-1, -2, -2, -4, -4, -4], 17)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [-1, -2, -2, -4, -4, -4, -4], -21)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [-1, 0, 0, -100, 0, 2], 0)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [0, 0], 0)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [-1, -3, -2, -4, -4, -4], 18)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [0, 4, 0, -100, 0], 0)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [-2, -2, 9, 4], 17)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [2, 2, 2, 2, 2, 2, 4, 2, -2], -20)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [2, 1, 1, -1, -1, 0], 0)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [0, 1, 0], 0)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [2, 1, 1, 0, -1, 0], 0)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [-1, 1, 2, -1], 5)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [2, 2, 2, 2, 2, 2, 3, 5, 2, -2], -24)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [0, 0, 0, -1, 1], 0)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [-1, 0, 1], 0)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [2, 3, 1, 1, -1, -1, 0], 0)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [100, 10, 1, -1, -10, -100, 10], -232)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [2, 2, 2, 2, 2, 2, -2, 2], -16)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [9, -1, -7, 0, 1, 9], 0)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [1, 2, 1, 1, 0, -1, 0], 0)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [5, -3, 0, 4, -3], 0)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [-2, 0, 0, -100, 0, 2], 0)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [2, 2, 2, 2, 2, 2, 2, -2, -2], 18)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [-2, -2, 9, -4], -17)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [1, 2, 1, 1, 0], 0)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [-3, -2, -4, -4, -4], -17)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [2, 2, 2, 2, 2, 2, -2, -2], 16)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [-1, 0, -100, 0, 2, 1], 0)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [3, -2, -4, -4, -4], 17)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [-1, 0, -100, 0, -2, 1], 0)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [2, 2, 2, 2, 2, 2, -2, -2, 2], 18)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [2, 0, 0, -100, 0, 2, 0], 0)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [2, 2, 2, 2, 2, 2, 3, 5, 2, -2, 2], -26)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [-1, 0, 0, -2, 1], 0)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [-3, -2, -4, -4], 13)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [-1, -3, -2, -2, -4, -4], 16)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [1, 10, 1, 0, -1, 0], 0)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [0, 1, 4, 0], 0)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [1, 1, -1, -1, -2, -1, 10], 17)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [2, 2, 2, 2, 0, 2, 2, 4, 2, -2], 0)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 1, 0], 0)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [-3, 5, -7, 9, -3], -27)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [-3, -10, -4, -4], 21)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [-3, 3, -10, 9, -4, -4], 33)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [-3, 3, -10, 10, -4, -5], 35)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [-1, 0, 0, -2, 1, 0], 0)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [4, 10, -2, -1, 0], 0)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [-3, -1, -2, -2, -4, -4, -4, -4, -2], -26)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [2, 2, 2, -1, 2, 1, 2, 3, 5, 2, -2, 2], 26)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [0, 1, 1], 0)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [1], 1)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [-1, 1, 2, 2], -6)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [-1, 0, 1, -100, -1, 2], 0)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [2, 2, 2, 2, 2, 2, 2, -2, -2, -2], -20)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [1, 2, 1, 1, 0, -1, 0, 2], 0)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [9, -1, -7, 1, 1, 9], 28)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [-4, 0, 5, -10, 83, 4], 0)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [-2, 0, 0, -100, 0, 2, 0], 0)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [2, 2, 2, 2, 2, 2, -2], -14)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [-3, 1], -4)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [-3, -10, -4, -4, -10], -31)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [-3, -1, -2, -2, -4, -4, -4, -4, -2, -4], 30)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [0, 1, 1, 1], 0)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [1, 1, 1, 0, -1, 0], 0)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [3, 1, 1, -1, -1, 0, 0], 0)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [-3, 3, -10, 10, -4, -3, -5, 3], -41)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [9, -1, -7, 0, 1, 9, 0], 0)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [-1, 0, -100, 0, -2, 1, 0], 0)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [1, 1, 1, -7, 0, 1], 0)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [1, -10, 1, 1, 0, -1, 0], 0)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [2, 2, 2, 2, 2, 3, 2, -2, -2], 19)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [0, -1, -1, 0, 0], 0)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [-3, -10, 83], 96)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [2, 0, -100, 0, 2, 0], 0)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [100, 1, 1, -1, -1, -1, 0], 0)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-1, 0, 1, -100, 0, -1, 2], 0)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [100, 10, 1, -1, -10, -100, 10, 1], -233)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [0, 0, -2, 1, 0], 0)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-10, 3, -10, 10, -4, -5], 42)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [-2, 0, 0, -100, 0, 2, 0, 2], 0)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [2, 2, 2, 2, 2, 4, 2, -2], -18)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [0, 0, 0, -1], 0)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [9, -1, -7, 0, 1, 1, 9], 0)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [0, 1, 4, 0, 0, 1], 0)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [-1, 0, 0, 2, 1], 0)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [4, -7, -7], 18)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 1, 2, -1, -1, 0, 1], 0)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 2, 3, 4, 5, -6, -7, -8, -9, -10], -55)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [-1, -2, -3, -4, -5, -6, -7, -8, -9, -10], 55)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [1, 2, 3, 0, -3, -2, -1], 0)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [0, 0, 0, 0, 0, 0], 0)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20], 0)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7], 0)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [-1, -2, -3, -4, -5, -6, 0], 0)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10], 0)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 2, 3, -4, -5], 15)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 2, 3, 0, -3, 6, -1], 0)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10, -10], 0)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [0, 1, 2, 2, 3, -4, -5, 10, 7, 8, -9, -10, -10, 7], 0)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6], 0)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [0, 1, 2, 2, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, -10], 0)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6], 0)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -7, -6, 7], 0)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [0, 1, 2, 2, 3, -5, 10, 7, 8, 2, -10, -10, 7, -10, 10], 0)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [0, 0, 0, 0, 0, 3, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6], 0)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [0, 0, 0, 0, 0, 13, 0, 0], 0)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [1, 2, 3, 0, 0, -3, -2, -1], 0)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [0, 1, 2, 2, 3, -5, 10, 7, 8, 2, -10, 7, -10, 10], 0)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [1, 2, 3, 4, 5, -6, -7, -8, -9], 45)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [-18, 0, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, -1], 0)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [1, 2, 3, 0, -3, 6, -1, 1], 0)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 2, -3, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [2, 2, 3, 0, -3, 6, -1], 0)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [1, 2, 5, -4, -6, -5], -23)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, 2, 3, 4, 5, -6, -7, -8, -9, -10, 1], -56)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [1, 2, -3, -4, 0, 5, 6, -7, 9, -20, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [1, 2, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, 2, 3, 4, 5, -6, -7, -8, -9, -7], -52)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [0, 0, 0, 0, 0, 1, 2, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7], 0)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [1, 2, -9, 3, 0, -3, -2, -1, 1], 0)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [-18, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, -1], 0)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [0, 0, 0, 0, 0, 1, 2, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7], 0)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [0, 2, 2, 3, -5, 10, 7, 8, 2, -10, 7, -10, 10, 10], 0)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [0, 2, 2, 3, -5, 10, 8, 2, -10, 7, -10, 10, 10], 0)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [2, 3, 0, -3, 6, -1, 2], 0)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 2, -3, 0, 5, 6, -7, 9, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 10], 0)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [0, 0, 0, -1, 0, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, -7, -6], 0)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9], 0)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [1, 2, -9, -12, 3, 0, -3, -2, -1, 1], 0)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [0, 1, 2, 2, 3, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7], 0)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [0, 0, 0, 0, 0, 1, 2, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, -2], 0)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1, 2, -9, -13, 3, -19, -3, -2, -1, 1], 54)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [1, 2, 5, -4, -5], 17)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, 2, -9, -12, 1, 3, 0, -3, -2, -1, 1, -5, -12], 0)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [-18, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, -1, 0], 0)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 0], 0)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 9], 0)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -7, -6, 7], 0)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 2, 5, -4, -5, 1], 18)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [1, -9, 3, 0, -3, -2, 17, -1, 1], 0)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [1, 2, -9, -13, 3, -19, -2, -2, -1, 1], 53)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, 2, 2, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, -10], -81)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [-20, 1, 2, 2, -18, 3, -5, 10, 7, 8, 2, -10, -10, 7, -10, 10], 125)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, 2, -9, -12, 1, 3, 0, -2, -1, 1, -5, -12, 1], 0)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [0, 0, 0, 0, 0, 0, -1, 2, 1, 1, 1, 1, 0, 0, 0], 0)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [-18, 0, 2, 0, 0, 0, 0, -1, 1, 0, 1, -2, 1, 1, 1, -1], 0)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [1, -3, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -3, -19, -20, 9], 0)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [1, 2, -9, 8, -12, 1, 3, 0, -2, -1, 1, -5, -12, 1], 0)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [1, 2, -9, -13, 3, -19, -2, -2, -20], 71)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [-18, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, -1, -18], 0)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 9, 0], 0)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 7, -5, -7, -6, 7, 0], 0)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [1, 2, 3, 0, 0, -3, -19, -2, -1], 0)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [0, 2, 2, 3, -5, 10, 8, 2, -10, -1, 7, -10, 10, 10], 0)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 0], 0)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 0, 17], 0)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [1, 2, -10, 0, -3, -19, -2, -1], 0)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [2, 2, 3, 0, -3, 4, -1], 0)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [1, 3, -4, -12, 1], 21)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [0, 2, 2, 3, -5, 10, -19, -3, 2, -10, 7, -10, 10, 10], 0)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [1, 2, -3, -4, 0, 5, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1], 0)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [0, 2, 2, 3, -5, 10, 7, 2, -10, -10, 10, 10], 0)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [0, 1, 9, 2, 3, -4, -5, 10, 7, 8, -9, -10, 7], 0)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, 2, 3, -1, -3, -2, -1, 0], 0)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [0, 1, 2, 2, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7], 0)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [0, 0, 0, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -7, -6], 0)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [0, 2, 2, 3, -5, 10, 8, 2, -10, 7, -10, 10, 10, 10], 0)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [1, 2, -3, -4, 0, 5, 2, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9], 0)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, 11, -7, -6, 7, 5], 0)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [1, 2, 3, -3, -2, -1], -12)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [1, -4, 3, 4, 5, -6, -7, -8, -9, -7], 54)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 1, 4, 0, -3, 6, -1, 1], 0)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1, 2, 0, 5, 6, -7, 9, 16, 11, -12, 13, 14, -15, 16, 17, -18, -19, 17, -20, 9], 0)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 5, -5, 1], -12)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [1, 4, 0, -3, 6, -1, 1], 0)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [0, 0, 0, 0, 0, 1, 2, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, -2, -6], 0)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [0, 2, 2, 3, -5, 10, 7, 2, -10, -10, 10, 10, 7], 0)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [0, 0, 0, 0, 1, 1, 2, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7], 0)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [0, 0, 0, -12, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -7, -6, -12], 0)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [1, 2, 3, -1, -3, -2, -1, 0, 2], 0)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [1, -6, 3, 0, -9, 6, -1], 0)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [1, 9, 2, 3, -4, -5, 10, 7, 8, -9, -10, 7], 75)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [-18, 0, 2, 0, 0, 0, -1, 1, 0, 1, -2, 1, 1, 1, -1], 0)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [1, 2, -3, -4, 0, 5, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1, -3], 0)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10, -19, -10], 0)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -7], 0)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [0, 0, 0, 0, 1, 2, 4, -1, -2, -3, -4, 5, 7, -5, -7, -6, 7, 0], 0)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [-8, 0, 0, -18, 0, 1, 2, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7], 0)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [1, -4, 2, 3, 0, -3, 6, -1, 1], 0)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 9, 13], 0)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [1, 2, 5, -6, -5], 19)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [1, 2, -3, 0, 5, 6, -7, 8, 10, 9, -12, 13, 14, -15, 16, 17, -19, -20, 9, 13], 0)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [0, 2, 2, 3, -5, 10, 8, 2, -10, -1, 7, -10, 10, 10, 2], 0)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [1, 2, 5, -6, 3], -17)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -2, -7], 0)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -3, 5, 6, 7, -5, -6, -7], 0)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [1, 2, 3, 4, 5, -6, -7, -8, -8], 44)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [1, 2, -9, -12, 1, 3, 0, -3, -2, -1, -11, 1, -5, -12], 0)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [1, 2, 3, 4, 5, -6, 3, -7, -8, -8], 47)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -7, -6, 7, 7], 0)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [1, 2, 3, 4, 5, 14, -6, -7, -8, -9, -10, 1, 1], -71)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [1, -13, 2, -10, 0, -3, -19, -2, -1, -19], 0)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, -4, 2, 16, 0, -3, 6, -1, 1], 0)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [0, 0, 0, -12, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -7, -6, -12, -12], 0)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, 10, -3, -4, 5, 6, 7, -5, -6, -7], 0)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [1, -4, -9, 3, 4, 5, -6, -7, -8, -9, -7], -63)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [1, 2, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, -10], -79)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [2, 3, 0, -3, 6, -1, 2, 2], 0)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [0, 0, -2, 0, 0, 0, 0, -1, 2, 1, 1, 1, 1, 1, 2, 0], 0)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -3, -4, 5, 6, 7, -5, -6, -7, -6], 0)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 7, -5, -7, -6, 7, 0, -5], 0)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [2, 3, 4, 0, -3, 6, -1, 2, 2], 0)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 2, -3, 0, 5, 6, -7, 8, 10, -11, 9, -12, 13, 14, -15, 16, 17, -19, -20, 9, 13], 0)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [1, 2, 3, 0, -2, -1], 0)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [-18, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, -1, 1], 0)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [0, 1, 2, 2, 3, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7, -9, -5], 0)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, 10, -7, 7, 5], 0)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [0, 2, 3, 10, -5, 10, 7, 2, -10, -10, 10, 10], 0)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2], 0)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [0, 2, 2, 3, 10, 7, 2, -10, -10, 10, 10, 7], 0)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, 2, -9, -13, 3, -19, 13, -3, -2, -1, 1], 67)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1], 0)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10, 1, -10], 0)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [-5, 0, 0, 0, 0, 1, 1, 2, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, 4, 0], 0)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [0, 1, 2, 2, 3, -4, -5, 10, 7, 7, -9, -10, -5, -10, 7, -10], 0)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [0, 0, 0, -12, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -7, -6, -12, -2, -12], 0)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [1, -4, -9, -10, 3, 4, 5, -6, -7, -8, -9, -7], 73)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [0, 1, 9, 2, 3, -4, -5, 10, 7, -8, 8, -9, -10, 7], 0)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [1, 2, 0, -3, 6, -1], 0)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [1, 2, 5, -6, -5, 2], 21)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [0, 1, 2, 2, 3, -4, -5, 10, 7, 8, -9, -10, 2, -5, -10, 7, -9, -5, -9], 0)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [1, 2, 5, -4, -6, 2], 20)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, 6, 5, 6, 7, -5, -6, -7, -6, 0], 0)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 2, -11, -4, -6, -5], 29)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [1, 2, 3, 4, 5, -6, 3, -7, -8, -8, -6, -7], 60)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [1, 2, 4, 5, 14, -6, -9, -8, -9, -10, 1, 1], -70)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [0, 0, 0, 0, 0, 1, 2, 4, -1, -2, -3, -4, 5, 7, -5, -7, -6, 7, 0, 2], 0)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [-1, -2, -3, -5, -6, -7, -9, -10, -10], -53)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [1, 2, 3, -1, -3, -2, -1, 0, 2, 1], 0)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [0, 2, 2, 3, -5, 10, 7, -10, -10, 10, 10, -10], 0)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6, 0, -6, 0], 0)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 6, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2, -4], 0)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [2, 2, 3, 0, -3, 3, -1], 0)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [0, 10, 2, 2, 3, -5, 10, 8, 2, -10, 7, -10, -10, -11, 10, 0], 0)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [-18, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, -1], 0)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, 0, 0, -1], 0)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [-5, 0, 0, 0, 0, 1, 1, 2, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, 4, 0, -6, 3], 0)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [1, -4, 3, 4, 5, -6, -7, -8, -9, -7, 1], 55)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [1, -4, -9, -10, 3, 5, -6, -7, -8, -9, -7], 69)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [0, 0, 0, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 7, 7, -6, 6, -7, -6], 0)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [0, 2, 2, 3, -5, 10, 7, -10, -18, 10, -10], 0)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [0, 0, 0, 0, 0, 1, 2, 3, 3, 4, -2, -3, 16, -4, 5, 6, 17, -5, -6, -7], 0)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [1, 2, 3, 0, -3, -19, -2, -1], 0)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, 1], 0)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [0, 2, 2, 3, -5, 11, -4, 7, -10, -10, 10, 10, -10], 0)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [1, -5, 2, 3, -5], 16)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [-2, 0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [-2, -3, -4, -5, -6, 0], 0)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [0, 0, 0, 0, 2, 1, 2, 4, -1, -2, -3, -4, 5, 7, -5, -6, 7, 0, 2], 0)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [1, 2, 0, -3, -1], 0)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [1, -12, -9, -13, 3, -19, -20], -77)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [-1, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, 5, 7, -5, -7, -6, 7, 0], 0)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [1, 2, 3, -1, -3, -2, -1, 0, 2, 0], 0)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, -9, -12, 3, 0, -3, -2, -11, -1, 1], 0)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [1, 2, -3, -4, 0, 5, 6, -7, 9, -20, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20], 0)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 9, 2, 2, -4, -5, 7, 8, -9, -10, 7], 64)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, -4, -9, 3, 17, 5, -6, -8, -9, -7], 69)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [-8, 1, 2, -3, -4, 0, 5, 6, -7, 9, -20, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [2, -10, -3, 6, -1], -22)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [1, 0, 0, 0, 0, 0, 1, 2, 4, -1, -2, -3, -4, 5, 7, -5, -7, -7, 7, 0, 2], 0)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [1, 2, 4, 5, 14, -6, -9, -8, -11, -10, 1, 1], -72)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [0, 0, 0, 0, 13, 0], 0)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 2, -3, -4, 0, 5, 6, -7, 9, -20, 10, 11, -12, 13, -3, 14, -15, 16, 17, -18, -19, -20], 0)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [1, 2, -6, -9, -13, -6, -19, -2, -2, -20], 80)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [1, 2, 0, 5, -7, 9, 16, 11, -12, 13, 14, -15, 16, 17, -18, -19, 17, -20, 9], 0)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [1, 2, 3, 0, -3, -1], 0)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [1, 2, 3, -4, -5, 10, 7, -4, 8, 2, -10, -10, 7, -10], 83)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [0, 0, 0, -12, -1, 1, 2, 4, 4, -1, -7, -2, 11, -4, 5, 6, 7, -6, 6, -7, -6, -12, -2, -12], 0)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, 13, -19, -10], 0)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [1, 2, -9, -13, 3, -19, -3, -2, -1, 1, -13], -67)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [-18, 0, -18, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, -1], 0)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [2, -10, -3, 6, -1, 2], -24)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [-18, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, -1, 0, 1], 0)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [-1, -2, -3, -4, -5, -6, -7, 8, -4, -9, -10], 59)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [1, -4, -9, 3, 17, 5, -6, -8, -9, -7, -6], -75)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [1, 2, 2, 0, -3, -19, -2, -1], 0)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, 2, 3, 4, 5, 3, -7, -8, -8], -41)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [-20, 3, -4, -12, 1], -40)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [0, 0, 0, 0, 4, -5, 1, 2, 3, 4, -1, -2, -3, -4, 6, 7, -5, 11, -7, -6, 7, 5, 7, 0], 0)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [1, -13, 2, -10, 0, -3, -19, -11, -2, -1, -19], 0)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [1, 10, 2, 5, -4, -6, -5], -33)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 2, -9, -12, 3, -3, -2, -1, 1], -34)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [0, 2, 2, 3, -4, 10, 8, 2, -10, 7, -10, 10, 10, 10], 0)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [0, 0, 0, 0, 0, 4, 1, 2, 3, 3, -1, -2, 6, 5, 6, 7, -5, -6, -7, -6, 0], 0)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [-18, 0, 0, 0, 0, 0, 0, -2, 1, 1, 1, 1, 1, 1, -1, 1], 0)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [1, -13, 9, -10, 0, -3, -19, -11, -2, -1, -19], 0)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [0, 0, 2, 1, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 9, 5, 0], 0)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [1, 5, -4, -5], 15)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1, 0, -1], 0)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [-18, 0, -18, 0, 1, 0, 0, -1, 1, 1, 1, 1, 1, -1], 0)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -7, -6, 7], 0)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2, -4], 0)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, 10, -15, -7, 7, 5, 6], 0)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [0, 1, 2, 3, -4, -5, 7, 8, -9, 13, -19, -10], 0)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [1, 2, 3, 4, 5, -6, -7, -8], -36)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [1, 2, -19, 3, 0, 0, -3, -2, -1, -1, 1], 0)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 0], 0)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [1, -7, -9, 3, 4, 5, -6, -7, -8, -9, -7], -66)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [1, 2, -9, -12, 3, 0, -3, -2, -1, 1, 0], 0)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5], 0)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [0, 2, 2, 3, -5, 11, -4, 7, -2, -10, 10, 10, -10], 0)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [1, 2, 2, 0, -3, -19, -2, -1, -1], 0)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [0, 1, 2, 2, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7, -10, 8], 0)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, -3, 1, 0], 0)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [1, 2, 4, 4, 5, -6, -7, -8, -9], 46)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 6, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2, -4, 16], 0)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [1, 2, 0, -3, 6, -1, 6], 0)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [0, 1, 2, 2, 3, -5, 10, 7, 8, 2, -10, -10, 8, 10], 0)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [1, 2, 3, 4, 5, -6, -7, -8, -3, -9, 5, -10], 63)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [0, 1, 2, 3, -4, -5, -6, 7, 2, 8, -9, -10, -10], 0)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [3, 0, -3, 6, -1, 0], 0)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, -1], 0)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, 10, -15, -7, 7, 5, 6, -7], 0)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [0, 6, 1, 2, 3, -4, -5, -6, 8, -9, 13, -19, -10], 0)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [2, 2, -3, 6, -1, -1], -15)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [3, 1, 1, 4, 0, -3, 6, -1, 1], 0)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [0, 2, 3, -5, 10, 8, 2, -10, 7, -10, 10, 10, 10], 0)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -3, 5, -1, 6, 7, -5, -6, -7, -3], 0)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [4, 2, 2, 3, 0, -3, 6], 0)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [0, 1, 2, 3, -4, -5, -6, 7, -9, -10, 1, -10], 0)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [0, 1, 2, 3, 13, -4, -5, -6, 7, 8, -9, -10, 1, -10], 0)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [1, -5, 2, 3, -5, -5], -21)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [0, 2, 2, 3, -5, 10, 7, -10, 1, -18, 10, -10], 0)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [1, -6, 3, 0, -9, -1], 0)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [2, -10, 2, 6, -1], 21)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [0, 2, 2, 3, -5, 10, -19, -3, -18, 2, -10, 7, 10, 10, 2], 0)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [1, 2, -3, -10, 0, -3, -19, -2, -1, -3], 0)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [0, 0, 0, -12, 3, 1, 2, 4, 0, -1, -7, -2, 11, -4, 5, 6, 7, -6, 6, -7, -6, -12, -2, -12], 0)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [1, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, -2, 9, 2, -4], 0)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [1, 1, 4, 0, -3, 6, -1, 1, 6], 0)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 7, -5, -7, -6, 7, 0, -2], 0)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [-1, -2, -3, -4, -5, -6, 0, 0], 0)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [0, 6, 1, 2, 3, -4, -5, -6, 8, -9, 13, -19, -10, -6], 0)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [0, 0, 0, -12, 3, 1, 2, 4, 0, -1, -7, -2, 11, -4, 6, -2, -6, 6, -7, -6, -12, -2, -12, 0], 0)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [1, 2, -6, -13, -6, -19, -2, -2, -20, -2], 73)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [1, -3, -4, 10, 0, 5, 6, -7, -8, -4, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 0, -8], 0)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [1, 2, -9, 0, 5, 6, -7, 8, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 9, 0], 0)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [-1, -2, -3, -5, -4, -5, -6, -7, 8, -4, -9, -10], -64)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, -2, 0, -3, 6], 0)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [1, -4, 3, 17, 5, -6, -8, -9, -7, -6], 66)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 2, 0, 5, -7, 9, 11, -12, 13, 14, -14, 16, 17, -18, -19, 17, -20, 9, -12], 0)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [0, 2, 2, 3, -4, 10, 8, 1, -10, 7, -10, 10, 10, 10, 3], 0)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [0, 1, 2, 2, 3, 10, 7, 8, 2, -10, -10, 7, -10, 10, 7], 0)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [0, 0, 0, 0, 0, 3, 1, 2, 4, -1, 1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6], 0)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [-2, -3, -6, -4, -5, -6, 0], 0)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [0, 0, 0, -12, 3, -8, 2, 4, 0, -1, -7, -2, 11, -4, 5, 6, 7, -6, 6, -7, -6, -12, -2, -12], 0)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [-18, 0, 0, -2, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, -1, 1], 0)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [0, 2, 2, 3, -5, 10, 7, 8, -10, -18, 10, -10], 0)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [1, -13, 2, -10, 0, -3, -19, -2, -1, -19, -1], 0)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [0, 0, 2, 1, 0, 0, -5, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [1, -3, -4, 10, 0, 5, 6, -7, -8, -4, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, 0, -8], 0)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, 5, 6, 7, -5, 10, -15, -7, 7, 5, 6], 0)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [1, 2, -9, 3, 0, -3, -2, -1, 1, 1, 0], 0)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [2, 2, 6, -1], -11)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [1, 3, 4, 5, -6, -7, -8, -8], 42)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [0, 2, 2, 3, -5, 10, 8, 2, -10, 7, -10, 17, 10, 10, 10], 0)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [1, 0, 2, -3, -4, 0, 5, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1, -3], 0)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [0, 1, 2, 2, 3, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7, 1], 0)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [1, 2, 3, 4, 5, 3, 4, -7, -8, -8], -45)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, -3, 5, 6, 7, -5, 10, -15, -7, 7, 6, 6, -7], 0)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [1, 14, 2, 0, 5, 6, -7, 9, 16, 11, -12, 13, 14, -15, 16, 17, -18, -19, 17, -20, 9, 16], 0)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [1, 9, 2, 3, -4, -5, 10, 7, 8, 10, -9, -10, 7, 1], 86)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [1, 2, -9, 3, -1, -3, -2, -1, 2], -24)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [0, 1, 2, 2, 1, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, 3], 0)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -3, 5, 6, 7, -5, -6, -7, -5], 0)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [1, -4, 2, 16, 0, -3, 6, 1], 0)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [0, 0, 0, 0, 0, -1, 2, 1, 1, 1, 1, 0, 0, 0], 0)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [2, 3, 0, -3, 6, -1, 2, 3, 3], 0)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [2, -10, 2, 6, -1, 2], 23)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [0, 2, 0, 0, 0, 0, -1, 1, 0, 1, -2, 1, 1, 1, -1], 0)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [1, 2, 3, -9, 4, 5, -6, -7, -8, -9], -54)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [2, -10, -3, 6, -1, 2, 2], -26)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [1, 2, 3, 4, 5, -6, -7, -8, -9, -10, 1, 4], -60)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [0, 17, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -2, 0], 0)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [1, 9, -6, -13, -6, -19, -2, 16, -20, -2], -94)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 14, -15, 16, 17, -19, -20, 9, 5, 0], 0)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [1, -7, 4, 5, -6, -7, -8, -9, -7], 54)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [1, 2, -9, -13, 3, -19, -3, -2, 1], -53)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [0, 0, 0, 0, -6, 1, 2, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, -2, -6], 0)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [1, 2, 0, -3, 6, -1, 6, -1], 0)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [0, 10, 0, -12, 3, -8, 2, 4, 1, 0, -1, -7, -2, 11, -4, 5, 6, 7, -6, 6, -7, -6, -12, -2, -12, 0], 0)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [1, 2, -9, -13, 3, -19, -2, -2, -1, 1, -2], -55)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1, 1, 4, 0, -3, 6, 1], 0)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [0, 1, 2, 2, 1, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, 3, -5], 0)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [1, -13, 2, -9, 0, -3, -19, -2, -1, -19], 0)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [1, -5, 0, 3, -5], 0)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -3, 5, -1, 7, -5, -6, -7, -3], 0)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [1, -9, -12, 3, 0, 2, -3, -2, -1], 0)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [-8, 0, 0, -18, 0, 1, 3, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, -7], 0)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [5, -15, -4, -5], -29)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [1, 2, -3, -4, 0, 5, -7, 9, 11, 13, 14, -15, 16, 17, -18, -19, -20, 1], 0)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [0, 2, 2, 3, -5, 11, -4, 7, -2, -10, 10, -10], 0)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [1, 2, 3, 0, -3, 17, -19, -2, -1], 0)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [0, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, -2, 1, 1, 1, 0], 0)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [0, 3, 2, 3, -5, 10, 7, -10, -10, 10, 10, -10], 0)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, 2, 3, 4, 5, -6, 3, -7, -8, -8, 3, 3], 53)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [1, 3, 0, 0, -3, -19, -2, -1], 0)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [4, 0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1, 0, 1], 0)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [2, -10, 0, -3, 6, -1, 2, 2], 0)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [-1, -2, -4, -5, -6, -7, -8, -8, -9, -10, -5], -65)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10, -6, 2], 0)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 13, 14, -15, -19, -20, 9], 0)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, 2, 0, 5, 6, -7, 9, 16, 11, -12, 13, 14, -15, 16, 17, 3, -18, -19, 17, -20, 9], 0)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [1, 2, -18, 5, -4, 1, 5], 36)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [0, 1, 2, 2, -6, 3, -4, -5, 10, 8, -9, -10, -10, 7], 0)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [-1, -2, -4, -6, -7, -8, -8, -9, -10, -5], 60)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -9, 5], 0)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [-8, 0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -9, 5], 0)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [0, 2, 3, 10, -5, 10, 7, 2, -10, -10, 10, 10, -14, 10, -5], 0)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [1, 2, -5, -9, -13, 3, -19, -2, -2, -20], -76)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [1, -1, -6, -4, 0, -9, 6, -1], 0)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [1, 2, -3, -8, -4, 0, 5, 6, -7, 9, 10, 6, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2, -4, 16, -15], 0)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [0, 0, 0, -4, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 16, -5], 0)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [1, 2, 3, 3, -1, -3, -4, -1, 0, 2, 0], 0)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [0, 0, 0, -12, -1, 1, 2, 4, 4, -1, -7, -2, 11, -4, 5, 6, 7, -6, 6, -7, -6, -12, -2, -13, 0], 0)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [-2, 1, 14, 0, -1], 0)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [1, 9, 2, 3, -4, -5, 11, 7, 8, -9, -10, 7], 76)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [-2, 1, 0, -1, 0], 0)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [1, -13, -10, 0, -3, -19, -11, -2, -1, -19], 0)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [0, 2, 2, 3, -4, -5, -6, 7, 8, -9, -10, -10, 0], 0)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [2, 3, 0, -3, -10, -1, -2, 1, 2, 2], 0)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [1, 2, 3, 4, -6, -7, -8, -9, -7], -47)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 2, -19, 3, 0, 0, -3, -2, -1, -1, 1, -1], 0)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [8, 1, 2, 3, -4, -5, -6, 7, 8, -9, -9, 5], -67)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [1, 2, -3, 0, 5, 6, -7, 9, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [4, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1, 0, 2], 0)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [1, -9, 3, 0, -3, -2, -1, 1, -9], 0)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [0, 0, 0, 0, 0, -1, 2, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [2, -10, -3, 7, -1, 2, 2], -27)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [1, 2, -12, 1, 3, 0, -3, -2, -1, 1, -5, -12, -1], 0)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [1, 2, -9, -13, 3, -19, 13, -3, 14, 1], 78)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [0, 0, -5, 0, 0, 0, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [0, 0, -5, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [0, 1, 2, 3, -4, -5, 7, 8, -9, -9, 5], 0)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [4, 3, 4, 5, -6, -7, -8, -8], 45)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, 3], 0)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [2, 3, 0, -3, 6, -1, 2, 3, 3, -1], 0)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [0, 0, 13, 0], 0)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [1, 1, 4, -5, -3, 6, -1, 1], -22)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [2, 3, 0, -3, -10, -1, -1, 1, 2, 2], 0)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [0, 2, 2, 3, -5, 10, 8, 2, -10, -1, 7, -12, 10, 10], 0)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [7, 2, 3, -4, -5], 21)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [1, -6, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, -2, 9, 2, -4], 0)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [-1, -2, -3, -4, -6, 0], 0)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [2, 2, 1, 3, 0, -3, 4, -1], 0)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [1, 2, -3, -4, 0, 5, -7, 9, 11, -20, 13, 14, -15, 16, 17, -18, -19, -20, 1], 0)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [1, -13, 2, -10, 0, -3, -19, -2, -1, -19, 0], 0)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [1, 2, -3, -8, -4, 0, 5, 6, -7, 9, 10, 6, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 10, 2, -4, 16, -15], 0)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [1, 9, 2, 3, -4, -5, 11, 7, -9, -10, 7], 68)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [0, 1, 2, 2, -10, 3, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7, 1], 0)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -9, -7, -1], 0)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [0, 1, 2, 2, -6, -4, -5, 10, 8, -9, -10, -10, 7], 0)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [2, 2, 6, -2], -12)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6, 4], 0)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, 11, -5], 0)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [1, 2, 3, 0, -3, -2, -1, -1], 0)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [0, 2, 2, 3, -5, 10, -18, -10, 2, -18, 10, -10], 0)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [0, 1, 3, 2, 2, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7], 0)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [1, 2, 3, 0, -2, -1, 2], 0)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [1, 2, 3, 0, -3, 0], 0)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [0, 0, 0, 0, 1, 0, -1, 2, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [1, -9, 3, 0, -3, -2, -1, 1, -9, 3], 0)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [0, 0, 0, 0, 0, 0, -1, 2, 1, 1, 1, 1, 1, 0, 0, 0, -1], 0)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [0, 1, 2, 2, 3, -4, 10, 7, 8, 2, -10, -10, 7, -10, 7], 0)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [1, -4, -9, -10, 3, 4, 5, -6, -7, -8, -20, -7], 84)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [-20, 3, -4, 1, -12, 1], -41)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [0, -5, 1, 2, 3, -4, -5, 7, 8, -9, 13, -19, -10], 0)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [2, 2, 6], 10)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [0, 17, 1, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -2, 0, 17, 6, 6], 0)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [1, 1, 2, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, -10], -80)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, 10, -15, -7, 7, 5, 6, 7], 0)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [1, 2, 3, 3, 5, -6, -7, -8], -35)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [2, 2, -3, 6, -1, -1, -1], 16)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, -4, -4, 0, 3, 7], 0)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [2, -10, -3, 7, 2, 2], 26)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [0, 0, 0, -4, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 16, -5], 0)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [0, 2, 2, 3, -5, 11, -4, 7, -10, 10, 10, -10, -10], 0)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [0, 6, 1, 2, 3, -4, -6, 8, -9, 13, -19, -6], 0)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [1, 6, 2, 5, 14, -6, -9, -8, -11, -10, 1, 1], -74)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [1, 2, -3, -8, -4, 0, 5, 6, -7, 9, 10, 6, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 10, 2, -4, 16, -15, -3], 0)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [0, 0, 0, -2, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7], 0)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [1, 2, 3, 4, 5, 3, 4, -7, -8, -8, 4], -49)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [0, 1, 2, 2, 3, -5, 10, 7, 8, -9, -10, -5, -10], 0)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [1, 9, -6, -13, -19, -2, 16, -20, -2], 88)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [1, 2, -9, -12, 3, -3, -2, -2, 1], -35)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [1, 2, -3, 0, 5, 6, -7, 8, 10, 9, -12, 13, 14, -15, 16, 17, -19, -20, 9, 13, -20], 0)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [-12, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [0, 2, 2, 3, -5, 10, 7, 8, -10, -18, 10, -10, 10], 0)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [0, 0, 0, 0, 0, 1, 1, 4, -1, -3, -3, -4, 5, 7, -5, -7, -6, 7, 0, 2], 0)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [1, -5, -9, 2, 3, -5, -5, -5], -35)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [1, -4, -9, 3, 17, -6, -8, -9, -7, -6], -70)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, -7, 4, 5, -6, -7, -8, -2, -7], 47)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [0, 3, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10, -10], 0)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [0, 0, 0, 0, 0, 1, 2, 3, 3, 4, -2, 14, 16, -4, 5, 6, 17, -5, -6, -7, 0], 0)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [0, 1, 2, -4, -5, 10, 7, 8, -9, -10, -5, -10, 7], 0)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [0, 0, 0, 0, 1, 2, 3, 1, 4, -1, -2, -3, -4, 5, 6, 7, -5, -7], 0)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [4, -4, 2, 3, 0, -3, 6], 0)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, -15, 17, -18, -19, -20, 0], 0)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [4, 1, 2, 2, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, -10], -85)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, -4, 2, 3, 0, -3, 6, -1, 1, 2], 0)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -19, -8, -20, -2, 9, 2, -4], 0)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [1, 9, -6, -20, -13, -19, -19, -2, 16, -20], -125)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [0, 1, 3, 2, 2, -4, -5, 10, 7, -13, -9, -10, -5, -10, 7, -10], 0)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [0, 0, 0, 0, 1, 0, -1, 2, 1, 1, 1, 1, -7, 1, 0], 0)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2, -4, -3], 0)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [0, 0, 0, -12, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -9, -7, -6, -12, -2, -12], 0)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [0, 6, 1, 2, 3, -4, -6, -9, 13, -19, -6], 0)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-1, -2, -3, -4, -5, -6, -7, 8, -3, 6, -9, -10, -10], -74)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [0, 0, 0, 0, 0, 1, 2, 3, 3, 4, -2, 14, 16, -4, 5, 6, 17, -5, -6, 0], 0)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, -6, -18], 0)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 2, -3, -8, -4, 0, 5, 6, -7, 9, 10, -19, 6, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, 9, 2, -4, 16, -15], 0)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [0, 2, -7, 3, -5, 11, -4, 7, -10, 10, 10, -10, -1, -10], 0)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [1, 2, -9, 3, -1, 4, -3, -2, -1, 2, -2], 30)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [0, 6, 1, 2, 3, 14, -4, -5, -6, 8, -9, 13, -19, -10], 0)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [2, 2, 3, 0, -3, -1], 0)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [1, -6, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -8, -20, -2, 10, 9, 2, -4], 0)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [1, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 9], 0)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [1, 2, -9, -13, 3, -19, -2, -2, -20, -2], -73)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [0, 0, 0, 0, 0, 2, 3, 4, -1, -2, 6, 5, 6, 7, -5, -6, -7, -6, 0], 0)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [0, 0, 0, 0, 1, 13, 0], 0)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [0, 2, 2, 4, -5, 10, 8, 2, -10, 7, -10, 10, 10, 10], 0)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [0, 0, 0, 0, -1, 2, 1, 11, 1, 1, 0, 0, 0], 0)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, 2, -3, -4, 0, 5, 6, -7, 9, -20, 5, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20], 0)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [0, -12, 0, 0, 0, 0, -1, 2, 1, 1, 1, 1, 1, 0, 0, 0, -1], 0)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [0, 13, 0, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -7, -6], 0)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [0, 1, 2, 2, 3, -4, 10, 7, 8, -9, -10, -10, 7], 0)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 2, 0, 5, 6, -7, 0, 9, 16, 11, -12, 13, 14, -15, 16, 17, -18, -19, 17, -20, 9], 0)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [0, 2, 2, 3, 10, 7, 2, -10, -10, 10, 6, 10, 7], 0)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [0, 0, 0, -1, 1, 2, 0, 3, 4, -1, -7, -2, -3, -4, 5, 6, -6, 6, -7, -6, 1, -6], 0)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [-18, 0, 2, 0, 0, 0, -1, -3, 0, 1, -2, 1, 1, -1], 0)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [1, 0, 2, -4, 0, 5, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1, -3], 0)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [0, 0, 0, 0, 0, -15, 2, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, 2], 0)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [1, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, -21, 14, -15, 16, 17, -19, -8, -20, -2, 9, 2, -4], 0)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [1, 2, 3, -2, -1, -1], -10)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [0, 2, 2, -5, 10, 7, 8, 2, -10, 7, -10, 10, 10], 0)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 2, 3, -1, -3, 8, -2, -1, 0, 2], 0)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [1, 2, -6, -13, -6, -19, -2, -2, -20, -2, 2], 75)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [1, 14, 2, 0, 5, 6, -7, 9, 16, 11, -12, 13, 14, -15, 16, 17, -18, -19, 17, -20, -8, 16], 0)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [1, 2, 0, -3, 6, -1, 6, 0], 0)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [0, 1, 9, 2, -4, 10, 7, 8, -9, -10, 7], 0)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [1, 2, 3, 4, 5, -6, 3, -7, 0, -8, -6, -7], 0)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 13, 0, -1, 1, 2, 3, 4, -1, -7, -2, -3, -4, 5, 6, 7, -6, 6, -12, -6], 0)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [0, 2, 2, 3, -4, 10, 8, 1, -10, 7, -10, 10, 10, 10, 3, 3], 0)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [2, 3, 4, 5, 4, -7, -8, -8, 3], -44)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [-1, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, 5, 7, -5, -9, -6, 7, 0], 0)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [1, 2, -19, 3, 0, 0, -3, -2, -1, -1, 1, 3], 0)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [0, 1, 2, 3, -4, -5, 7, -9, 13, -19, -10], 0)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [-1, -2, -3, -4, -5, -6, -7, 8, -3, 6, -9, -10, -10, -20, -9], -103)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [1, 2, -3, -4, 0, 10, 5, -7, -8, 14, 9, 10, 11, 3, 13, 14, -15, 16, 17, -18, -20, 1, -3], 0)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [0, 0, 0, 0, 0, 0, 2, 3, 3, 4, -2, 14, 16, -4, 5, 6, 17, -5, -6, 0], 0)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [3, 6, 2, 5, 14, -6, -9, -8, -11, -10, 1, 1, 1], -77)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [1, 2, 0, 5, 6, -7, 9, 16, 11, -12, 13, 14, -15, 16, 17, 3, -18, -19, 17, -20, 9, 17], 0)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [0, 1, 2, 2, 1, 3, -4, -5, 10, 7, 8, 2, -10, -10, 1, 7, 3, -5], 0)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [1, 2, -3, 0, 5, 6, -7, 8, 10, 11, -12, 14, -15, 17, -19, -20, 9, 11], 0)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, -6, 2, 4, 4, -7, 5, -6, -7, -8, -9, -9], -68)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [4, 1, 2, 2, 3, -4, -5, 10, 7, 8, 2, -10, -10, 7, -10, -10], 95)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [1, 2, -3, -4, 9, 0, 5, 6, -7, 9, -20, 5, 11, -12, 13, 14, -15, 16, 17, -18, 14, -19, -20], 0)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1, 2, -7, 3, 0, -2, -1], 0)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [0, 1, 3, 2, 2, -4, -5, 10, -13, -9, -10, -5, -10, 7, -10], 0)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [9, 2, 3, -4, -5, 11, 7, 8, -9, -10, 7], 75)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [1, 2, 2, 3, -4, -5, 0, 10, 8, 8, 2, -10, -10, 7, -10], 0)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [0, 0, 0, 0, 0, 4, 1, 2, 3, 4, -1, -2, 6, 5, 6, 7, -5, -6, -7, -6, 0, 0], 0)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [1, -4, 2, 16, 0, -3, 7, 1], 0)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [1, -4, 2, 3, 0, -3, 6, -1, 1, -19, 2, 2, 6], 0)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [0, 2, 0, 0, 0, 0, 0, -1, -1, -1, 1, 1, 1], 0)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 5, 6, 7, -5, 1], 0)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [0, 0, 0, 0, 1, 0, 2, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, 2, 3, 0, -3, -19, -2], 0)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [3, 4, 5, 4, -7, -8, -8, 3], -42)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [0, 0, 0, 0, 0, -15, 2, 0, 3, 3, 4, -2, -3, -4, 5, 6, 17, -5, -6, -7, 2], 0)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [1, -3, -4, -9, -10, 3, 5, -6, -7, -8, -9, -7, -7], 79)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [-9, 3, 0, -3, -2, -1, 1, -9], 0)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [0, 0, 0, 0, 0], 0)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [-1], -1)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [0], 0)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [1, -1, 0, 2, -2, 0], 0)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [7], 7)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [0, 0, 0], 0)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [2, 5, 10], 17)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [-1, -5, -10], -16)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [1, -1, 2, -2, 3, -3], -12)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [1, 2, 3, 0, -3, -2, -8], 0)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 3, -4, -5], 13)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -18, -19, -20], 0)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [-1, -2, -3, -4, -5, -6, -7, -8, -9, -3, -10], -58)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [1, 2, 3, -3, -4, -5, -4], 22)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [1, 2, 3, 0, -3, -2, -8, -3], 0)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [1, -2, 3, -4, -5], -15)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [-1, 2, 4, -4, -5, 1], -17)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [-1, 0, 0, 0, 0, 0, 0], 0)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 2, 13, 14, -15, 16, 17, -3, -18, -19, -20], 0)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [-1, 0, 0, 0, 0, 0], 0)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 2, 3, 0, -3, 16, -8], 0)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1], 0)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [1, 2, 3, 0, -3, -2, -1, 3], 0)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [1, 2, 3, -3, -5, -4], -18)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [1, 2, 3, 4, 5, -6, -7, -9, -10], 47)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [-1, 2, 4, -4, -5, 0], 0)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [1, 3, -3, -4, -5, -4], 20)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [2, 4, -4, -5, 0, -5], 0)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [1, 2, 3, -3, -2, -1, 3], -15)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [2, 4, -4, -5, 0, 10, -5, -5], 0)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [2, 4, -4, -5, -5], -20)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1, 2, 3, 4, -6, -7, -8, -9, -10], -50)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 2, 3, 1, -3, -2, -8], -20)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [1, 2, 3, -10, -3, -2, -8], 29)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [1, 2, 3, 4, -6, -8, -9, -10, -10], -53)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [2, 3, 0, -3, 16, -8, -8], 0)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 2, 3, 0, -3, -2, 3, -8], 0)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [-1, 2, -4, -4, -5, 0], 0)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 3, -18, -19, -20], 0)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [-1, 0, 0, 0, 0, 0, 0, 0], 0)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [1, 13, 2, 3, -3, -15, -4, -5, -4], -50)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [1, 2, 3, -3, -5, -4, 1], -19)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [2, 3, 0, -7, 16, -8, -8], 0)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -20], 0)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [0, 1, 2, 3, -4, -5, -20, 7, -9, -20, -20], 0)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [1, 13, -8, 3, -3, -15, -4, -5, -5], 57)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [1, 2, 3, 0, -1, -3, -2, 9], 0)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [1, -2, 0, -4, -5], 0)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [1, 2, 3, 1, -3, -2, -8, -8], 28)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [-1, -2, -3, -4, -5, -6, -8, -9, -3, -10], 51)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 2, 4, -6, -8, -9, -10, -10], -50)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [1, 2, 3, 0, -3, 0, -2, -8], 0)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [1, 2, -3, -4, 10, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1, 0], 0)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [-1, 8, 0, 0, 0, 0, 0], 0)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [2, 4, -5, 0, -5], 0)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [-1, 2, -4, -4, -5, 0, -5], 0)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [-2, 2, 4, -4, -4, -5, 0], 0)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [1, 2, 3, 0, -3, -2, 9, -8], 0)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [2, 4, -4, -5], 15)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [1, 4, -4, -5, 0, 10, -5, -5, 2], 0)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [1, 2, 3, 0, -1, -2, 9], 0)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [1, -7, -3, -4, -5], 20)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [1, 2, 3, 0, -1, -3, -6, 9], 0)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [-1, 0, 0, 0, 0, 0, 0, 0, -1], 0)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [9, 2, 3, 0, -2, 9], 0)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [2, 4, -5, 0, -5, 2], 0)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 1], 0)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, -1, 0], 0)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [1, 1, 2, 3, 0, -3, 16, -8], 0)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [2, 4, -4, -5, 16, 10, -5, -5], 51)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [-1, 5, 2, 4, -4, 0, 4], 0)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [1, 2, 3, -3, -5, -4, 16], -34)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [2, -8, 0, -7, -6, 16, -8, -8], 0)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [2, 3, -3, -4, -5, -4], 21)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [-1, 2, -4, -4, -5, 0, -5, -1], 0)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [-1, 2, 4, -4, -5, -1], 17)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [2, 4, -4, -5, 4], 19)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [1, 0, 3, 4, -6, -7, -8, -9, -10], 0)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [1, 8, 3, 0, -3, -2, -8, -3], 0)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, 2, 3, 4, -3, -2, -1, 3], -19)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [-1, -2, -3, -4, -5, -6, -7, -8, -9, -3, -11], -59)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [1, 2, 3, 0, -1, -3, -6, -4], 0)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [-5, -1, 5, 2, 4, -4, 0, 4], 0)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [9, 2, 3, -15, -1, 9], 39)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, -1, 0], 0)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -18, -19, -20, -3], 0)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [1, 2, 3, 0, -3, -2, -3], 0)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [-1, -2, -3, -4, -5, -6, 0, -1], 0)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [1, 3, -4, -5, -4], -17)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [-1, 0, 0, 0, 0, -20, 0, 0], 0)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [1, 2, 3, 0, -1, -3, -6, 9, -6], 0)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [2, 4, 11, 0, -5], 0)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [1, 2, 3, 4, 5, -6, -7, -8, -9, 1, -10, -10], 66)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [-1, 0, 0, 0, 0, 0, 0, -1], 0)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [2, 4, -4, -5, 2], 17)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [1, 2, 3, 1, -2, -8], 17)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [-1, 2, -4, -4, 9, -5, 0, -5, -1], 0)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -6], 0)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [-1, 0, 0, 0, 0, 0, -1], 0)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [-1, 0, 0, 0, 0, 0, 0, 0, 0], 0)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [0, 0, 0, 0, 1, 0, 0, -1, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [1, 2, 3, 0, -1, -3, 9], 0)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [-1, 0, 0, 0, 0, 0, 0, -1, 0], 0)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [-1, 8, 0, 0, 0, 0, -1], 0)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [1, 3, -8, -5], 17)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [1, 3, -4, -5, -4, 3], -20)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [-1, -1, 0, 0, 0, -12, 0, 8], 0)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [2, 1, 2, 3, 0, -1, -3, -2, 9], 0)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [1, -20, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 12, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1, -3], 0)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [0, 0, 0, 0, 1, 0, 0, -1, -1, 1, -20, 1, 1, -1, 0], 0)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [-2, 2, 4, -4, -4, -5, 0, -2], 0)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [1, 2, 3, -5, -4], 15)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [1, 4, -4, -5, 0, -5, -5, 2], 0)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [0, 0, 0, 1, 0, 0], 0)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [1, 9, 2, 4, 5, -6, -7, -8, -9, -10], -61)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [-1, -1, 4, -4, -5, -1], -16)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [1, -2, -4, -5], -12)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [14, 1, 2, 4, -6, -8, -9, -10, -10], -64)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [2, 1, 2, 3, 0, -1, 0, -3, -2, 0, 0], 0)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [-1, -4, 2, -4, -4, 9, -5, 0, -5, -1, -4], 0)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [-1, -2, 5, -5, -8, -6, -7, -8, -9], 51)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [2, 3, 0, -7, 16, -8, -8, -8], 0)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [1, 8, 13, 3, -3, -15, -4, -5, -5, -5], 62)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [-1, 10, -2, -3, -4, -5, -6, -8, -9, -3, -10], 61)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [1, 13, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -18, -19, -9, -3], 0)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [1, 3, 3, 4, -3, -2, -1, 3], -20)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [2, -6, -5, 0, -5, 2], 0)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [-1, -2, -3, -4, -5, 3, -6, -7, -8, -9, -10], 58)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [-5, -1, 5, 2, 4, -4, 0, 4, 5], 0)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 0, 1, 0, 0, 0], 0)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [-1, 8, 0, 0, 0, -1], 0)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [-5, -1, 5, 2, 4, -4, 6, 0, -12], 0)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [1, 13, -4, -5], 23)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [2, 1, 1, -2, 3, -4, -5], -18)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [1, 8, 13, 3, -3, -4, -5, -5, -5], -47)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [-1, 2, 4, -5, -5, 1, -5], 23)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [2, 3, -10, -3, -2, -8, -7], -35)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [1, 2, 5, 3, 4, -6, -8, -9, -10, -10], -58)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [0, 1, 2, 3, -4, -5, -6, 7, 8, -9, -10, -4], 0)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [-1, 8, 0, 0, 0], 0)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [0, 0, 0, 0, 1, 7, 0, 0, -1, -1, 1, 1, 1, 1, 1], 0)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [1, 2, 3, -3, 2, -5, -4, 16], -36)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [1, 2, 3, -5, -4, -5], -20)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [-1, 5, -5, -8, -6, -7, -8, -9], -49)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [2, 3, 12, -3, -2, -8, -7], 37)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [1, 1, 2, 3, 0, -4, -3, -2, -3], 0)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [9, 2, 3, 0, -2, 9, 9], 0)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [2, -6, 4, 9, -5, 4], 30)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [1, 7, 2, 0, -3, 0, -2, -8], 0)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [1, 4, -6, -8, -9, -10, -10], -48)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [-1, 5, 2, 4, -4, 5, 0, 4], 0)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [1, 7, 2, 0, -3, 0, -2, -8, 2], 0)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [-5, -1, 5, 2, 4, -4, 0, 5], 0)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [1, 2, 4, 5, -6, -7, -9, -10], 44)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [1, 2, 3, 0, -1, -3, -2], 0)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [9, 2, 3, 0, -2, 9, 2], 0)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [-12, -1, 0, 0, 0, 0, 0, 0, -1], 0)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [1, 2, 0, -3, -2, 3, -8], 0)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [1, 4, -4, -5, 0, -5, 17, -5, 2], 0)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [1, 8, 13, 3, 11, -3, -4, -5, -5], 53)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [0, 1, 2, 3, -4, -5, -6, 8, -9, -6], 0)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [-1, 0, 0, 0, 0, 0, 0, 1, -1], 0)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [1, 2, 3, 4, -3, -2, 3], 18)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [-5, -1, 5, 2, 4, -4, 0, 5, 4], 0)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [1, 7, 2, 0, 1, -3, 0, -2, -8, 2], 0)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [2, 4, -4, -5, 16, 10, -5, -5, 2], 53)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [-1, 0, -3, -4, -5, -6, -7, -8, -9, -3, -11], 0)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [1, 13, 14, -4, -5], 37)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [0, 1, 2, 3, -4, -5, -6, 8, -10, -9, -6], 0)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [2, 3, 0, -7, 16, -7, -8], 0)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [-2, -2, -3, -4, -5, -6, -7, -8, -9, -3, -10], -59)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [4, 0, 0, 0, 0, 0, 1, 2, 3, 4, -1, -2, -3, -4, 6, 7, -5, -6, -7], 0)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [-1, -1, 0, 0, 0, -11, 0, 8], 0)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [0, 3, -4, -5, -4, 3], 0)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [1, 5, -4, -5, 0, -5, -5, 2], 0)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [-18, -1, 0, 0, 0, 0, 0, -1], 0)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20, 1, 17], 0)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [-1, 8, 0, 0, -1], 0)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [4, -4, -5, 0, -5, 0], 0)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [0, 1, 2, 3, -4, 13, -6, 7, 8, -9, 10, -10, -4], 0)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [14, 0, 0, 0, 0, 0, 0, 1, -1], 0)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [3, 1, 2, 3, -5, -4], 18)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [1, 2, 3, -3, -5, 1], 15)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [-1, 2, 3, 4, -4, -5, -1], 20)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [1, 2, 4, -3, -2, -1, 3], -16)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [2, 11, 4, -4, -5, 4], 30)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [2, 4, -4, -5, 2, -4], -21)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [1, 1, 2, 3, 4, 5, -6, -7, -10], -39)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [-1, 2, 4, -10, -5, 1, -5, -5], -33)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [1, 7, 2, 0, -3, 0, -2, -8, -8], 0)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [1, 1, 8, 3, 0, 12, -2, -8, -3], 0)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [-1, -2, -3, 11, -4, -5, -6, -7, -8, -9, -10], 66)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [8, 0, 2, 3, -5, -4, -5], 0)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [1, 2, 3, -3, 2, -5, -4, 16, 16], -52)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [-2, 2, 4, -4, -4, -5, -2], -23)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [0, 1, 2, 3, -9, 2, -4, -5, -6, 7, 8, -9, -10], 0)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [-1, 0, 0, 1, 0, 0, 0], 0)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [16, -1, 5, 2, 4, -4, 0, 5, 4], 0)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [0, 1, 2, -15, 3, -4, -5, -6, 7, 8, -9], 0)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [1, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -18, -19, -20], 0)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [2, 3, 0, -7, 16, -8, -8, -8, -8], 0)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [-1, 0, 0, 0, 0, 7, 7, 0, 0, 0], 0)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [2, 3, 0, -7, 16, -8, -8, -9, -8, -8], 0)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [0, 1, 2, 3, -4, 13, -6, 7, 8, -9, 10, 1, -10, -4, -4, -4], 0)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [1, 7, 2, -19, -3, 0, -2, -8, 2], 0)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [1, 2, 3, 0, 4, -1, -2, 9], 0)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [1, 1, 2, 3, 0, -4, -3, -2, -3, 1, 0], 0)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [-6, 3, 12, -5, -2, -7], 35)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [1, 3, 3, 4, -2, -2, -1], -16)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [1, 2, 3, 4, 8, -6, -8, -9, -10, -10], -61)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -18, -19, -20, 1], 0)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [1, 2, 3, -4, 6, -5], 21)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [0, 0, 0, 8, 0, 0], 0)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [0, 1, -8, 2, 3, -9, 2, -5, -5, -6, 7, 8, -9, -10], 0)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [3, 1, 3, -5, -4], 16)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [1, 2, 3, 2, 4, 8, -6, -8, -9, -10, -10], -63)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [0, 1, 3, -4, -5, -6, 7, -6, 8, -9, -10], 0)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [1, 2, 3, -5, -5, -4, -5, -5], -30)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [-1, -2, -5, -8, -6, -7, -8, -9], 46)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [-1, 4, 2, 4, -4, 3, 5, 0, -20, 4], 0)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [1, 2, 3, -11, -1, -3, 1, 3, -2, 9], 36)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [1, 8, 13, 3, -3, -15, -4, -5, -5], -57)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [4, 6, -2, -3, -4, -5, -6, -7, -8, -9, -3, -11], 68)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [-2, -3, -4, -5, -6, -7, -8, -9, -3, -10, -10], -67)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [2, 3, -2, -3, -4, -5, -4], -23)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [0, 0, 0, 0, 0, 1, 2, 4, -1, -2, -3, -4, 5, 6, 7, -5, -6, -7, 0], 0)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [4, 1, 2, 3, -3, -4, 12, -5, -4, 1], 39)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [1, 7, 2, 0, -3, 0, -2, 2, -8, 2], 0)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [-1, -2, -3, -4, -5, -6, 0, -4], 0)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [-1, -2, 10, -5, -8, -6, -7, -8, 8], -55)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [4, 1, 2, 3, -4, 12, -5, -4, 1], -36)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [1, 2, 3, 2, 1, -2, -8], 19)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [-1, 0, 0, 0, 7, 7, 0, 0, 0], 0)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [0, 0, 0, 0, 0, 0, -1, -1, -2, 1, 1, 1, 1, 1], 0)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [2, 3, 0, -7, 16, -8, -8, -9, -8, 6, -8], 0)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [1, 9, 0, -2, -2, 3, -8], 0)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [-6, 1, 7, 2, 2, -3, -19, -3, 0, -2, -8, 2], 0)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [-1, 0, 0, 0, 7, 7, 0, 0, 0, -1], 0)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [2, 3, 12, -3, -2, -8, -7, 3], 40)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [-1, 2, -4, -4, -5, 0, 1, -1], 0)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [3, 1, 3, -4], -11)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [2, 9, 3, 0, -7, 16, -8, -8, -8, -8, -7], 0)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [1, 3, 2, 3, -3, -5, -4], -21)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [0, 1, 2, 3, -4, 13, -6, 7, 5, 8, -9, 10, 1, -19, -10, -4, -3, -4], 0)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [1, 2, 3, 4, -6, -7, -8, -1, -10, -9], 51)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [1, -2, 3, -4, -5, 1], -16)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [-2, 3, -4, -5, 1], -15)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [2, 4, -5, 0, -5, 2, 4], 0)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [-1, 0, 0, -9, 0, 7, 7, 0, 0, 0, -1], 0)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [0, 0, 0, 0, 0, 0, 0, -1, 1, 1, 1, 1, 1, 0], 0)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [1, 2, 3, -4, 6, 14], -30)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [0, 1, 2, -5, -15, 3, -4, -5, -6, 7, 8, -9], 0)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [1, 5, -4, -5, -5, -5, 2, 1], 28)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [1, 2, 4, 5, -6, -7, -9, 3], -37)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [-1, 2, 4, -10, -5, 1, -5, -5, -1], 34)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [4, 11, 6, -2, -3, -4, -5, -7, -6, -7, -8, -9, -3, -11, -7], 93)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [1, 3, -5, -5, -4, 3], -21)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [1, 4, 2, 4, 5, -6, -3, -9, -10], 44)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [1, 7, 2, 0, -3, 0, -2, 2, 2, 2], 0)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [-1, 0, 0, 0, 0, 0, -1, 0, -1, 0, 0], 0)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [3, 1, 3, -4, 3], -14)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [1, 2, 4, -4, 5, -6, -7, -9, -10], -48)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [1, 8, 3, -5, -4, -5, -5], 31)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [-1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0], 0)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [2, -6, 4, 9, -5, -12], -38)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 13, 14, -15, 16, 3, -18, -19, -20], 0)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [-5, -1, 5, 2, 4, -4, -3, 0, 4, 4], 0)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [1, 3, 2, -5], -11)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [3, 0, -7, 16, -8, -8], 0)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [2, 3, -2, -3, 4, -5, -4], 23)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [-6, 2, 3, 1, -3, -2, -8], 25)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [2, 11, 4, 2, -4, -5, 4], 32)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [1, 2, -3, -4, 0, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -19, -20, 1, 1], 0)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [2, 3, 0, -7, 16, -8, -8, 9, -9, -8, -8, -8], 0)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [-1, 2, 4, -4, -5, -1, 4], 21)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [2, 1, 3, 3, 0, -1, -3, -2, 2], 0)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [4, 11, 6, -2, -3, -4, -5, -7, -6, -7, -8, -9, -3, -11, 9], -95)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [8, 0, 2, 3, -4, -5, -5], 0)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [2, 1, 1, 3, -5], -12)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [1, -4, -5], 10)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [2, 3, 0, -7, 16, -8, -9, -8], 0)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [2, 3, -10, -3, -2, -8], 28)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [2, 1, 3, 0, -1, -3, -2, 2], 0)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [3, 4, 0, 10, -5, -5, 3], 0)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [-18, 1, -1, 0, 0, 0, -3, 0, 0, -1, 1], 0)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [1, 2, -3, -4, 5, 6, -7, -8, 9, 10, 11, -12, 13, 13, 14, -15, 16, 3, -18, -19, -20], -209)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [2, 4, -4, -5, 0, -5, -5, -5], 0)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [0, 2, 3, 8, -4, 13, -6, 7, 5, 8, -9, 10, 1, -19, -10, 8, -4, -3, -4], 0)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [1, 2, 3, 0, -3, 0, -2, -1], 0)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [-2, 2, 4, -4, -5, -2], 19)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [0, -7, 2, 3, -4, -5, -20, 7, -9, -20, -20], 0)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [0, 3, -4, -5, -4, 3, 3], 0)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [1, 2, 3, 0, -3, 16, -7, -8, 0], 0)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [-1, -1, 0, 0, 0, -12, 0, 8, 8], 0)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [-15, 2, 4, -4, -5, 16, -5, -5], -56)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [-10, 1, 5, -4, -5, 0, -5, -5, 2], 0)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [1, 3, -7, -5], 16)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [1, -8, 1, 2, 3, 0, -3, 16, -8], 0)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [-1, 8, 0, 0, 0, 8], 0)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [0, -1, -4, 2, -4, -4, 9, -5, 0, -5, -1, -4], 0)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [1, 4, 2, 4, 5, 5, -6, -3, -9, -10, 4], 53)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [1, 0, -7, 3, 4, -6, -7, -8, -9, -10], 0)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [2, 3, -10, -3, -2, -8, -7, 2], -37)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [0, 1, -15, 3, -3, -5, -6, 7, 8], 0)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [1, -5, 4, 2, 0, -3, -19, -2, 3, -8], 0)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [1, 3, 3, 4, 16, -2, -2, -1, 3], -35)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [3, -8, 0, -7, -8, -8], 0)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [-1, 2, -4, -4, 9, -5, 0, -5, -1, -1], 0)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [-18, 13, -4, -5], -40)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [1, 2, -18, -4, -5], -30)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [1, 2, 3, -3, 2, 7, -5, -4, 16, 16], -59)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [1, 2, -3, -4, 0, 5, -7, -8, 9, 10, 11, -12, 13, 13, 14, -15, 16, 3, -18, -19], 0)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [1, 2, 0, -3, 16, -8], 0)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [1, 2, 3, 0, -4, -3, -2, -1], 0)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [-18, 3, 0, -7, 16, -8, -8, 9, -9, -8, -8, -8], 0)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [0, 0, 0, 8, 0, 0, 0], 0)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [-2, -2, -3, -4, -5, -6, -7, -8, -9, -3], 49)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [1, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, 3, -12, 13, 14, -15, 16, 3, -18, -19, -20], 0)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [-1, 2, 4, -10, 14, -5, 1, -5, -5], -47)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [-1, 5, 2, 4, -4, 4], 20)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [-2, 2, 13, 4, -4, -4, -5, 0], 0)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [-6, 1, 7, 2, 2, -3, -19, -3, 0, -2, -8, 2, -3], 0)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [1, 14, 2, -3, -4, 0, 5, 6, -7, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -19, -20], 0)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [1, 1, 2, 3, 0, 1, -4, -3, -2, -3], 0)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [2, -6, 0, -5, 2], 0)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [16, -1, 5, 2, 4, -4, 0, 5, -15, 0], 0)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [0, 0, 0, 0, 0, 1, -1, 0, -1, 1, 1, 1, 1], 0)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [-2, 2, 17, -4, -5, -2], 32)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [1, 3, 3, 4, -2, -2, -1, 1], -17)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [2, 3, 0, -3, 16, -8], 0)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [0, 3, -4, -5, -4, 3, 3, 3], 0)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [-6, 1, 7, 2, 2, 14, -3, -19, -3, 0, -2, -8, 2, -3], 0)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [1, 3, -4, -6, 1], 15)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [-1, -11, 2, 4, -5, -5, 1, -5], -34)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [4, 11, 6, -2, -3, -4, -5, -3, -7, -6, -7, -8, -9, -3, -11, -7], -96)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [1, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 5, 13, 14, -15, 16, 17, -3, -19, -19, -20], 0)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [2, 3, -10, -3, -2, -9, -7, 2], -38)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [-1, 5, 2, 14, -4, 5, 0, 4], 0)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [-5, -1, 5, 2, 4, -4, 0, 5, 4, 2], 0)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [1, 9, 2, 0, -3, 0, -2, -8, -8], 0)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [0, 0, 0, 0, 0, -1, -1, 1, 1, 1, 1, 1, 0, -1, 0], 0)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [4, -4, -5, 0, -5, 0, 4], 0)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [1, 2, 3, 4, -6, -8, -9, -10, -10, -8], 61)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [4, -7, 6, -2, -3, -4, -5, -6, -7, -8, -9, -3, -11], -75)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [-1, -11, 2, -1, 4, -5, -5, 1, -5], 35)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [2, 3, -10, -3, -2, -9, -7, 2, -10], 48)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [4, -4, -5, 5, 0, -5, 0], 0)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [1, -1, 3, 2, 1, -2, -8], -18)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [2, 4, -4, -5, 0, 10, -5, -5, 0], 0)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [0, 0, 0, 0, 0, 0, -1, -1, 1, 1, 2, 0, 1, 0, 0, 0], 0)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [-1, -4, 5, 2, 4, -4, 0, 4], 0)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [3, 9, 3, 0, -7, 16, -8, -8, -8, -8, -7, -7], 0)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [1, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -18, -19, -20, -4], 0)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [-5, -1, 5, 2, 4, -4, 0, 5, -4], 0)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [2, 3, 0, -7, 16, -8, -8, -9, -8, 6, -8, -8], 0)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [-1, -2, -3, -4, -5, 3, -6, -7, -8, -9, -10, -9], -67)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [1, 2, 3, 4, 8, -6, -8, -9, -10, -10, 8], -69)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [3, 13, 1, 3, -4, 3], -27)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [1, 2, 3, -1, -3, 16, -8], -34)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [1, 2, 3, 3, 5, -6, -7, -9, -10, 2, 5], 53)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [2, 3, -4, -3, -4, -5, -4], -25)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [1, -13, 2, -3, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -18, -19, -20], 0)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [16, 0, 0, 0, 0, 1, -1, 0, -1, 1, 1, 1, 1], 0)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [-6, 1, 7, 2, 2, -19, -3, 0, -8, -8, 2, -3], 0)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [0, 1, 2, 4, -4, 13, -6, 7, 8, -9, 10, 1, -10, -4, -4, -4], 0)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [1, 2, 3, -3, -5, -4, 16, 16], -50)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [2, -5, 0, -5, 2], 0)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [1, -4, 0, 16, 6, -7, 9, 10, 11, -12, 5, 13, 14, -15, 16, 17, -3, -19, -19, -20], 0)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [1, 1, 8, -6, 0, 12, -2, -8, -3], 0)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [2, 11, 0, 1, 4, 2, -4, -5, 4, -5], 0)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [1, 2, 0, 4, 5, -6, -7, -9, -10], 0)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [8, 0, 2, 3, -5, -4], 0)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [-1, -2, -5, -3, 11, -4, -5, -6, -7, -8, -9, -10, -5], 76)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [0, 1, 2, -5, -15, 3, -4, -5, -6, 7, 8, -9, 2, -9], 0)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [3, 9, 3, -12, 0, -7, 16, -8, -8, -8, -8, -7, -7], 0)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [1, 8, 3, 0, 12, -2, -8, -3], 0)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [0, -1, -4, 2, -4, -4, 9, -5, 0, -5, 3, -4], 0)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [1, 13, 2, 3, -3, -15, -4, -5, -4, 1], -51)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [1, 5, -6, -4, -5, 0, -5, -5, 2], 0)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [2, 4, -5, 2, -4], 17)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [-5, 3, -4, -3, -4, -5, -4, 2], 30)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [1, 2, 4, 5, -6, -9, 3, 2], 32)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [1, 3, 3, 4, -2, -2, -1, 3, 4], -23)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [-1, 0, 0, 0, 7, 7, 0, 0, 0, -1, 0], 0)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [1, -4, -5, -4], -14)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [1, -4, 0, 5, 6, -7, -8, 9, 10, 11, -12, 13, 14, -15, 16, 17, -3, -19, -19, -20], 0)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, [3, 2, 3, 0, -2, 9, 9], 0)
    puts "ok 998 HEP_OK_TOKEN"
    check(999, [-1, 2, 4, -5, 1, -5, -5, -1], -24)
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, [-4, 3, 0, -7, 16, -8, -8, -9, -8, -8], 0)
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, [1, 2, 4, 5, -6, -9, 3, 2, 1], 33)
    puts "ok 1001 HEP_OK_TOKEN"
  end
end
