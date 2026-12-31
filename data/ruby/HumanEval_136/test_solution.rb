require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = largest_smallest_integers(numbers)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [2, 4, 1, 3, 5, 7], [nil, 1])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [2, 4, 1, 3, 5, 7, 0], [nil, 1])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 3, 2, 4, 5, 6, -2], [-2, 1])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [4, 5, 3, 6, 2, 7, -7], [-7, 2])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [7, 3, 8, 4, 9, 2, 5, -9], [-9, 2])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [], [nil, nil])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [0], [nil, nil])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [-1, -3, -5, -6], [-1, nil])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [-1, -3, -5, -6, 0], [-1, nil])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [-6, -4, -4, -3, 1], [-3, 1])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [-6, -4, -4, -3, -100, 1], [-3, 1])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [9, -4, -6, 5, 0, -2], [-2, 5])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [1, 1, 1, 1, 1, 1], [nil, 1])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [-2, -2, -2, 3, 3, 3], [-2, 3])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [-10, 0, 10, -20, 30], [-10, 10])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [0, 0, 0, 0, 1, -1], [-1, 1])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [1, 2, 3, -3, -2, -1], [-1, 1])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [1, 2, 3, 4, 5], [nil, 1])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [-1, -2, -3, -4, -5], [-1, nil])
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [0, -1, 2, 3, -4, 5, -6], [-1, 2])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [1, 3, -5, -7, 2, -4, 6], [-4, 1])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [-5, -10, 0, 10, -20, 30], [-5, 10])
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 1, 0, 1, 1, 1, 1], [nil, 1])
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [0, 0, 0, 0, 1, -1, 0, -1], [-1, 1])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [9, -4, -6, 5, 0, -2, 9], [-2, 5])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [1, 2, 3, 5], [nil, 1])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, 2, 3, -3, 9, -1], [-1, 1])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [-10, 0, 30, 10, 30], [-10, 10])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [9, -4, -6, 5, 0, -6, -2, 9], [-2, 5])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [1, 1, 0, 1, -2, 1, 1], [-2, 1])
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [-10, 0, 10, -7, 30], [-7, 10])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [-5, -10, 1, 10, 30], [-5, 1])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [1, 0, 1, -2, 1], [-2, 1])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [-10, 1, 10, 30], [-10, 1])
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [0, 0, 0, 1, -1], [-1, 1])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [-1, 1, -2, 1], [-1, 1])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [-2, -2, 3, 3, 3], [-2, 3])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [3, -1, -2, -3, -4, -5], [-1, 3])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [1, 1, 1, 1, 1], [nil, 1])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [3, 10, -20, 30], [-20, 3])
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [1, 2, 2, 5], [nil, 1])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [-1, 1, 1, 1], [-1, 1])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [2, 3, 5], [nil, 2])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [2, 2, 6], [nil, 2])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [-10, 6, 0, 30, 10, 30, 30], [-10, 6])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [0, 0, 0, 1, 0, 1, -1], [-1, 1])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [2, 5, 2], [nil, 2])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [0, 3, -5, -7, 2, -4, 6], [-4, 2])
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [1, 2, 3, 3, 4, 5], [nil, 1])
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [0, 5, -1, 2, 3, -4, 5, -6], [-1, 2])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [3, -1, -3, -4, -5], [-1, 3])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [-2, -3, -4, -5, -4], [-2, nil])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [0, 0, 0, 1, -1, 1], [-1, 1])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [1, 2, 2, 5, -5, 1], [-5, 1])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [1, 2, -5, 5], [-5, 1])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [-7, 2, -4, 5], [-4, 2])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [0, 0, 0, 1, -2, 0, 1, -1], [-1, 1])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [0, -2, 0, 1, -2, 1, 3], [-2, 1])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [0, -1, 3, -4, 5, -6], [-1, 3])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [0, 0, 0, -2], [-2, nil])
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [1, 1, 1, 3, 6, 1, 1], [nil, 1])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [-10, 3, 6, 0, 30, 10, 30, -1, 30, 30], [-1, 3])
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [3, 10, -20, -6], [-6, 3])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [-5, -10, 0, 10, 30, -5], [-5, 10])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [2, 3, 4], [nil, 2])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [1, 1, 2, 1, -1, 1, -6], [-1, 1])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [-5, -10, 6, -4, -20, -10], [-4, 6])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [-4, -4, -1, 3, -4, 5, -6, -4], [-1, 3])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [2, 5, 2, 6], [nil, 2])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [1, 1, 2, -5], [-5, 1])
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [0, -7, -1, 2, 3, -4, 5, -6], [-1, 2])
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [1, 1, 1, -1, 1, -6], [-1, 1])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [1, 2, 2, 5, 1, 5], [nil, 1])
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [0, 0, 0, 1, -1, -1, 5], [-1, 1])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [0, -2, 0, -2, 0], [-2, nil])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [-4, -4, -1, 3, -4, 5, -7, -4], [-1, 3])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, 2, 1, -1, 1, -6, -1], [-1, 1])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [3, -3, -4, 10, -5], [-3, 3])
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [3, 10, 30], [nil, 3])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [0, 0, 0, 1, 0, 1, -1, 0, -1], [-1, 1])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [2, 3], [nil, 2])
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [9, -6, 5, 0, -6, -2, 9], [-2, 5])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [0, 0, 0, 0, 0, 1, -1, -1], [-1, 1])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [1, 2, -5], [-5, 1])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [0, 0, 0, 1, 0, -1], [-1, 1])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [1, 3, -5, -5, 2, -4, 6], [-4, 1])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [0, 0, 0, 1, -2, 0, 1, 2, -1, 0], [-1, 1])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [4, 3, 10, 30], [nil, 3])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [-1, -6, 3, 4], [-1, 3])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [-10, 3, 6, 0, 30, 10, 30, -1, 30, 30, 30], [-1, 3])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [2, 1, 3, 9, -7, 2, -4, 6], [-4, 1])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [3, -1, -3, -4, -5, -3], [-1, 3])
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [3, -2, -1, -2, -3, -4, -5, -2], [-1, 3])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [3, 2, -2, -2, -3, -4, -6, -5, -2], [-2, 2])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [2, 5, 6], [nil, 2])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [1, 0, 1, 9, 1], [nil, 1])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-1, 30, 3, 4], [-1, 3])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [1, 0, 1, 2, 1, -1, 1, -6], [-1, 1])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [-2, 3, 3, 3], [-2, 3])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-4, -1, 3, -4, 5, -7, 1], [-1, 1])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [3, 9, 30], [nil, 3])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [-2, -3, -4, -5, -4, -3], [-2, nil])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [-1, -10, -10, 1, 10, 30, 1], [-1, 1])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [1, 2, 5, -5, 1], [-5, 1])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [0, 0, 0, 0, -5, -1], [-1, nil])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 1, 1, -1, 1, -6, 1], [-1, 1])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [1, 2, 1, 1, 1, 1, 1], [nil, 1])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [0, -1, 2, 3, 5, -6, 5], [-1, 2])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 2, 1, 2, 1, 1, 1], [nil, 1])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [0, -1, 5, -3, 7, -9, 10, -15, 20], [-1, 5])
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [-20, 5, 10, -5, 15, 11, -8, -2, -15], [-2, 5])
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [2, 4, 6, -8, -10, 1, -3, -5], [-3, 1])
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [0, 0, -1, -3, -7, 2, 4, 6], [-1, 2])
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 2, 3, 4, 5, 6, 7, -2, -4, -6], [-2, 1])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [-10, -15, -20, 10, 5, 0], [-10, 5])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [0, 0, -1, 2, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [-2, -4, -6, -4, -10, -8, 0, -1], [-1, nil])
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 3, -5, 7, 9, -8, -7, -9, 5], [-5, 1])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [-10, -2, 0, 2, 8, 10, 15], [-2, 2])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [6, 1, 3, -5, 7, 9, -8, -7, -9, 5], [-5, 1])
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [-10, -2, 0, 2, -6, 8, 10, 15], [-2, 2])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [0, 0, -3, -7, 2, 4, 6], [-3, 2])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [-10, -20, 10, 5, 0], [-10, 5])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [0, 0, -1, -3, -7, -2, 4, 6, -2], [-1, 4])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [0, 0, -1, 3, -8, 2, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [-19, 5, 10, -5, 4, 15, 11, -8, -2, -15], [-2, 4])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [-1, 5, -3, 7, -9, 10, -15, 20], [-1, 5])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [1, -5, 20, 9, -8, -7, 5], [-5, 1])
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [0, 0, -1, -3, -7, 2, 4, -7], [-1, 2])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [-19, 5, 10, -5, 4, 15, 11, -8, -2, 11, -15], [-2, 4])
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [-20, 5, 10, -5, 15, 11, -8, 14, -2, -15], [-2, 5])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [0, -1, 5, -3, 7, -9, 10, -15, 20, -3], [-1, 5])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [0, 0, -1, 3, -3, 2, 4, 6], [-1, 2])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [1, 2, 3, 4, 5, 6, 7, -2, -4, -6, 5], [-2, 1])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [0, 0, -1, 3, -8, 2, 1, -2, 0, 0, 2, 2], [-1, 1])
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, -5, 9, -8, -7, 5, 1], [-5, 1])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [-10, -20, 10, 5, 0, 10], [-10, 5])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [0, 0, -1, 3, 2, 1, -2, 0, 0, 2, 2], [-1, 1])
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [0, -19, -1, 7, -3, -7, 2, 4, -7], [-1, 2])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [0, 0, -1, 3, 2, 3, 1, 10, -2, 0, 0, 2], [-1, 1])
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [6, 1, 3, -5, 7, 9, -8, -7, 5], [-5, 1])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [6, 1, 3, -5, 7, 8, -8, -7, 5], [-5, 1])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [0, 0, -1, -3, -7, 4, 6, -2], [-1, 4])
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 9, -8, -7, -7, 5, 1], [-7, 1])
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [1, 3, -5, 1, 7, 9, -8, -7, -9, 5], [-5, 1])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [0, -1, 5, -3, 7, -9, 10, 20, -15, 20], [-1, 5])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [-20, 6, 10, -5, 15, 11, -8, -2, -15], [-2, 6])
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [-10, -2, 0, 2, -6, 8, 10, 15, 0], [-2, 2])
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [-10, -2, 0, 2, -6, 8, 10, 15, 1], [-2, 1])
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [6, 1, 3, -5, 4, 9, -8, -7, 5], [-5, 1])
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [-10, 10, 0], [-10, 10])
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [-10, -20, -20, 10, 0], [-10, 10])
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [0, 0, -1, 2, 3, 20, -2, 0, 0, 2], [-1, 2])
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [-10, -2, 0, 2, 8, 10, 15, 15], [-2, 2])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [-1, 5, -3, 7, -9, 11, -15, 20, 5], [-1, 5])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [2, 3, 4, 5, 6, 7, -2, -4, -6], [-2, 2])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [-10, -15, -20, 10, 5, 0, -15, -15], [-10, 5])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, 2, 3, 10, 20, 6, 7, -2, -4, -6, 7], [-2, 1])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [0, 0, -1, 3, 2, 3, 1, 10, -2, 0, 0, 2, -1], [-1, 1])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [0, 0, -1, 2, 3, 20, -2, 0, -7, 0, 2], [-1, 2])
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [0, 0, -1, 2, 3, 20, -2, 0, -7, 0, 3], [-1, 2])
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [0, 0, -1, -3, -7, -2, 4, -2, 0], [-1, 4])
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [9, -7, -7, 5, 1], [-7, 1])
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [0, 0, -1, -3, -7, -2, -7, -2, 0], [-1, nil])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [-10, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [-15, -10, -2, 0, 2, 8, 10, 15], [-2, 2])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [-10, -2, 0, 2, -6, 2, 10, 15], [-2, 2])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [6, 3, -5, 7, 8, -8, -7, 5, 6], [-5, 3])
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [-19, 5, 10, -5, 4, 15, 12, -8, -2, -15], [-2, 4])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [0, 0, -1, 2, 3, 20, -2, 0, -7, 0, 3, 3, 3], [-1, 2])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [1, 3, -5, 7, 9, -8, -7, 5], [-5, 1])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [0, 0, -1, 3, -3, 6, 4, 6, 2], [-1, 2])
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [1, 3, -5, 1, 7, 9, 2, -7, -9, 5], [-5, 1])
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [0, 0, -1, 3, -8, 2, 1, -2, 0, -8, 2, 2], [-1, 1])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [2, 4, 6, -8, -10, 1, -3, -5, 2], [-3, 1])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [0, -1, 5, -3, 7, -9, 10, -15, 20, 10], [-1, 5])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [-10, -20, 10, 0], [-10, 10])
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [-20, 5, 10, -5, 15, 11, -8, 10, -2, -15], [-2, 5])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [0, 0, -1, 3, 2, 3, 1, 7, -19, -2, 0, 0, 2, -1], [-1, 1])
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [5, 1, 2, 3, 4, 5, 6, 7, -2, -4, -6, 5], [-2, 1])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [0, 0, -1, 3, 2, 3, 1, 10, -2, 0, 0, 2, 11, -1], [-1, 1])
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [2, 4, 6, -8, -10, 1, -3, 0], [-3, 1])
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [-7, 1, -6, 0, 0, -3, -7, 2, 4, 6], [-3, 1])
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [-19, 5, 10, -5, 4, 15, 11, -8, -2, 11, -15, 5], [-2, 4])
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [-10, 12, 10, 0], [-10, 10])
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [-10, -2, 0, 2, 10, 15], [-2, 2])
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [0, 0, -1, 3, -8, 1, -2, 0, 0, 2, 1], [-1, 1])
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [-2, -4, -6, -4, -5, -10, -8, 0, -1], [-1, nil])
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [-10, -15, -20, 10, 5, 0, -16, -15, -15, -20], [-10, 5])
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [9, -7, -7, -7, 2, 5, 0, 1], [-7, 1])
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [-10, 7, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [6, 3, 5, -5, 7, 8, -8, -7, 5, 6], [-5, 3])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [-2, 0, 2, -6, 2, 15], [-2, 2])
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [1, -10, -2, 0, 2, 8, 10, 15], [-2, 1])
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [-20, 5, 10, -5, 15, 11, -8, 10, -2, -15, 5], [-2, 5])
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [-20, 5, 10, -5, 15, 11, -8, 15, 14, -2, -15], [-2, 5])
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [5, -10, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [-10, 10, 0, 0], [-10, 10])
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1, 8, 9, -8, -7, -7, 5, 1], [-7, 1])
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [-7, 1, -6, 0, 0, -3, -7, 2, -9], [-3, 1])
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [-10, -20, -20, 1, 10, 0], [-10, 1])
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [0, -1, 2, 3, 20, -2, 0, -7, 0, 3], [-1, 2])
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [5, -1, -10, -20, 10, 5, 0, -20], [-1, 5])
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [0, 0, -1, -3, -7, -2, -9, 4, -2, 0], [-1, 4])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [6, -10, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [3, -5, 7, 9, -8, -7, -9, 5], [-5, 3])
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [6, 1, 3, -5, 7, 8, -8, -7, 6, 6], [-5, 1])
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [1, -5, 19, 9, -8, -7, 5], [-5, 1])
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [2, -10, -2, 0, 2, 10, 15], [-2, 2])
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [0, 0, -1, 3, -8, 2, 1, -2, 0, -5, 0, 2, -2, 0, 0], [-1, 1])
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [0, 0, -1, 3, -8, 2, 1, -2, 0, 0, 2, 2, 2], [-1, 1])
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [0, 0, -1, 3, -3, 6, 4, 6, 2, -5, 6], [-1, 2])
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [0, 0, -3, -8, 2, 4, 6, 2], [-3, 2])
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [10, 5, 10, -5, 4, 15, 11, -8, -2, -15], [-2, 4])
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [-7, 1, -6, 0, -3, -7, 2, 4, 6], [-3, 1])
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [0, -1, 2, 3, 20, -2, 12, -7, 0, 3], [-1, 2])
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [-10, -2, 0, 2, -7, 8, 10, 0], [-2, 2])
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [0, 5, -3, 7, -9, 10, -15, 20, -3], [-3, 5])
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [1, 10, 2, -10, -2, 2, 0, 2, 9, 10, 15], [-2, 1])
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [0, 0, -1, 3, -8, 1, -2, 0, 0, 2, -3, 1], [-1, 1])
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [-20, 5, -3, 10, -5, 15, 11, -2, -15], [-2, 5])
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [0, -1, 2, 3, 20, -2, 0, -7, 0, 2], [-1, 2])
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [-7, 1, -3, 0, -3, -7, 2, 4, 6, -3], [-3, 1])
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [1, 10, 2, -10, -2, 2, 0, 2, 9, 1, 10, 15], [-2, 1])
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [1, 3, -5, 1, 7, 9, -8, -9, 5], [-5, 1])
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [10, 5, 10, -5, 4, 15, 11, -8, -2, 0, -15], [-2, 4])
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [0, -1, 5, -3, -9, 10, -16, 20, -3], [-1, 5])
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [-19, 5, 10, -5, 4, 15, 11, -8, -2, 11, -15, 5, 5], [-2, 4])
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [6, -19, 3, -5, 4, 9, -8, -7, 5], [-5, 3])
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [-10, -20, 10, 5, 0, -20, 5], [-10, 5])
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [1, 3, -5, 1, 7, 9, 2, 7, -10, -7, -9, 5], [-5, 1])
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [-7, 1, 0, 0, -3, -7, 2, -9, -7, 1], [-3, 1])
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [0, 0, -1, 2, 3, 20, -2, 0, -7, 0, 15, 3, 20], [-1, 2])
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [-1, 5, -3, 7, -9, 10, -15, 10, 10], [-1, 5])
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [1, -5, 9, -8, -7, -7, 1], [-5, 1])
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1, 2, -10, -2, 2, 0, 2, 9, 10, 15], [-2, 1])
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [10, 5, 10, -5, 4, 15, 11, -8, -2, 0, -16], [-2, 4])
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [0, 0, 9, -3, -7, 2, 4, 6], [-3, 2])
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [0, -1, 2, -9, 20, -2, 0, -7, 3, 0], [-1, 2])
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [-2, 0, 2, -6, 8, 15, 10, 15, 0], [-2, 2])
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [6, 3, 5, -5, 7, 8, -8, -8, 5, 6], [-5, 3])
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [2, 4, 6, -10, -9, 1, -3, -5], [-3, 1])
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [-10, -15, -20, 10, 5, 0, 15, -15], [-10, 5])
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [6, 1, 3, -5, 4, 9, -8, -6, 5], [-5, 1])
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [0, 0, -3, -7, -9, 2, 4, 6], [-3, 2])
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [1, 2, -10, -16, -2, 2, 0, 2, 9, 10, 15, 10], [-2, 1])
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [0, 0, -3, -7, -9, 2, 4, 6, 6], [-3, 2])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [-7, 1, -5, 0, 0, -3, -16, 2, -9, 0], [-3, 1])
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [0, 0, -1, 3, -3, 2, 4, 6, -3], [-1, 2])
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [15, 0, 14, -3, -8, 2, 4, 6, 1, 2, 0], [-3, 1])
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [1, 2, 3, -14, 4, 6, 7, -15, -4, -6, 5, -4], [-4, 1])
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [0, -2, 2, -9, 20, -2, 0, 3, 0], [-2, 2])
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [-1, 5, -3, 7, -9, 10, -15, 20, -3], [-1, 5])
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [-20, 10, -5, 15, 11, -8, -2, -15], [-2, 10])
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [-2, -7, 12, 2, -6, 2, 15, 2], [-2, 2])
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [10, 0, 0, 0], [nil, 10])
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [1, 3, -5, 7, 9, 2, 6, -7, -9, 5, 5, 3], [-5, 1])
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [0, 0, -1, -3, -7, 2, 4, 0, 6, -7, -7, -7], [-1, 2])
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [10, 0, 0, 0, 10], [nil, 10])
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 8, 9, -8, -7, -7, 5, 1, -8], [-7, 1])
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [6, -19, 3, -5, 4, 9, -8, -14, 5, -5], [-5, 3])
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [0, -3, -7, -9, 2, 3, 8, -9, 6, 6], [-3, 2])
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [10, 5, 10, -5, 4, 15, 11, -8, -2, 0, -15, 11], [-2, 4])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [1, 8, 9, -8, -7, -7, 5, 1, 1], [-7, 1])
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [0, 0, -1, 3, -3, 6, 4, 6, 2, -5, 6, 2], [-1, 2])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [2, 4, 6, -3, -8, -10, 1, -3, 0], [-3, 1])
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [0, 0, -1, 3, 2, 3, 1, 10, -2, -4, 0, 0, 2, 11, -1], [-1, 1])
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [-7, 1, -3, -7, -1, 15, -7, 2, 4, 6, -3], [-1, 1])
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [1, 10, 2, -2, 2, 0, 2, 9, 10, 15], [-2, 1])
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [-10, 5, 4, 10, 0, 0, 10], [-10, 4])
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [0, 6, -1, 2, 3, 1, 10, -2, 0, 0, 2, 11, -1, 3], [-1, 1])
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [15, -10, 7, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [1, 3, -14, 4, 6, 7, -15, -4, -3, 5, -4], [-3, 1])
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [-10, -2, 0, 2, 8, 10, 15, 1, 2], [-2, 1])
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [-2, 0, 2, 1, -6, 8, 15, 10, 15, 0], [-2, 1])
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [-20, 5, 10, -5, 15, 11, -8, 10, -15], [-5, 5])
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [6, -19, 3, -5, 4, 9, -8, -14, 5, -2], [-2, 3])
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [-7, 1, -5, 0, 0, -2, -16, 2, -9, 0, -9, -5], [-2, 1])
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [1, 10, 0, 0, 0, 0], [nil, 1])
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [5, -1, -10, -20, 5, 0, -20, -1], [-1, 5])
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [-10, -20, -19, 10, 0], [-10, 10])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [10, 0, 0, 0, 10, 0], [nil, 10])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [1, 3, -5, -3, 1, 7, 9, -8, -7, -9, 5], [-3, 1])
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [1, 10, 8, 9, -8, -7, -7, 5, 1, -8], [-7, 1])
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [-10, -20, -20, 1, 10, 0, -20], [-10, 1])
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [-19, 5, 10, -5, 4, 15, 11, -8, 7, -2, -15], [-2, 4])
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [6, 3, 5, -5, 7, -8, -7, 5, 6], [-5, 3])
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [0, -1, -3, -7, -2, 4, -2, 0], [-1, 4])
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [0, 0, -1, 2, 3, 20, -2, -1, -7, 0, 2], [-1, 2])
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [0, -1, 2, 3, 20, -2, 0, -7, 0, 2, -7], [-1, 2])
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [0, -7, 0, -7, 4, 6, -2], [-2, 4])
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [0, 0, -1, 3, 2, 3, 1, 7, -19, -2, 0, 0, 2, -1, 0], [-1, 1])
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [-11, -10, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [-19, 5, 10, -5, 4, 15, 11, -9, -2, -15], [-2, 4])
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [-19, 5, -5, 4, 15, 11, -8, 5, 15, 11, -15, 5, 5], [-5, 4])
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [0, 2, 1, -6, 8, 15, 10, 15, 0], [-6, 1])
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [-10, -2, -19, 2, -6, 8, 10, 15, 11], [-2, 2])
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [1, 3, -5, 1, 7, 9, -8, -7, -9, 5, 1], [-5, 1])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [0, 0, -1, 2, 3, 20, -2, -7, 0, 2, -2], [-1, 2])
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [0, 0, -1, -17, 3, -8, 2, 2, -2, -16, 0, 2, 2, 2, 2], [-1, 2])
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [6, -10, -20, 10, 5, 0, -20, 6], [-10, 5])
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [-1, -3, 7, -9, -14, 3, -15, 20], [-1, 3])
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [1, 1, -5, 9, -8, -7, 5, 1], [-5, 1])
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [0, 0, -1, -3, -7, 4, -8, -2], [-1, 4])
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [-1, -3, -9, -14, 3, -15, 20, -9], [-1, 3])
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [6, 5, -5, -16, 8, -8, -7, 5, 6, -7], [-5, 5])
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [0, 2, 1, -6, 8, 15, 10, -5, 15, 0], [-5, 1])
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [-1, 15, 0, 14, -3, -8, 2, 4, 6, 1, 2, 0], [-1, 1])
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [0, -1, 5, 7, -9, 19, 10, -16, 11, 20, -3], [-1, 5])
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [1, 2, 3, 4, 5, 6, 7, -2, -4, -6, 3], [-2, 1])
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [0, 6, -1, 2, 3, 1, 10, -2, 0, 0, 2, 11, -1, 3, 11], [-1, 1])
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [2, 4, 6, -10, 1, -3, 0, 1], [-3, 1])
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [0, 0, -1, 3, -8, 1, -2, 0, 2, -3, 1, 1], [-1, 1])
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [-19, 5, 10, -5, 4, 15, 11, -8, -2, 11, -15, 15], [-2, 4])
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [-1, 5, -3, 7, -9, 10, 20, 20], [-1, 5])
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [2, 4, 6, -10, 1, -3, 0, 1, 1], [-3, 1])
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [0, 0, -1, -7, 4, 6], [-1, 4])
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [0, 0, -1, 2, 9, 3, 20, -2, 0, -7, 0, 15, 3, 20], [-1, 2])
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [9, -7, -16, -7, -7, 2, 5, 0, 1], [-7, 1])
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [6, -14, -19, 3, -5, 4, 9, -8, -7, 5], [-5, 3])
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [1, 8, 9, -8, -7, -7, 1, -8], [-7, 1])
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [1, 3, 0, -5, 1, 7, 9, 2, -7, 5], [-5, 1])
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [-11, -10, -20, 10, 5, 0, -20, 10], [-10, 5])
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [1, 3, -5, 1, 7, 9, -8, 0, -7, -9, 5], [-5, 1])
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [6, -10, -20, 5, 0, -20], [-10, 5])
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [0, -1, 5, -3, 7, -9, 10, -15, 20, -3, -15], [-1, 5])
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [14, 8, 9, -8, -7, -7, 5, 1, 9], [-7, 1])
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [6, -10, -20, 10, 5, 0, -20, 10], [-10, 5])
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [-2, 0, 2, -6, 8, 4, 15, 10, 19, 15, 0], [-2, 2])
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [2, -9, -2, 0, 2, 10, 15], [-2, 2])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [0, 0, -1, 3, 2, 1, -2, 0, 0, 2, 2, 0], [-1, 1])
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [0, -1, 5, -3, 7, 6, -9, 10, -15, 20, -3, -15, -3], [-1, 5])
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [0, 0, -1, 2, 3, -2, 0, -7, 0, 3], [-1, 2])
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [-1, -3, 7, -9, -14, 3, -15, -16], [-1, 3])
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [-19, 5, -5, 4, 15, 11, -8, 5, 15, 11, -15, 5, 5, -15], [-5, 4])
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [-20, 5, 10, 15, 11, -8, -2, -15, 11], [-2, 5])
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [6, -1, 2, 3, 1, 10, -2, 0, 0, 2, 11, -1, 3], [-1, 1])
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [0, 0, -1, 3, -8, 2, 1, -2, 0, 0, 2, 2, -8], [-1, 1])
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [0, 0, -1, 3, -1, 2, 3, 1, 7, -19, -2, 0, 0, 2, -1, 0, 2], [-1, 1])
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [46, -41, 77, -2, -5, -2, 4, -10, -73, 2], [-2, 2])
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [-20, 5, -3, 10, -5, 15, 11, -2, -15, -15, -2], [-2, 5])
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [1, -10, -2, -73, 0, 2, 8, 10, 2, 15], [-2, 1])
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [15, -10, 7, -20, 10, 0, -20], [-10, 7])
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [0, -1, 3, -8, 1, -2, 0, 0, 2, -3, 1], [-1, 1])
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [0, 0, -1, 2, -1, 9, 3, 20, -2, 0, -7, 0, 15, 3, 20], [-1, 2])
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [-10, -20, -20, 1, 10, 0, -20, 0], [-10, 1])
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [-16, 10, 5, 10, -5, 4, 11, -8, -2, 0, -15, 11], [-2, 4])
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [15, -10, 7, -20, 10, 5, 0, -20, -20], [-10, 5])
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [-1, 15, 0, 14, -3, -8, 2, 4, 6, 1, 2, -2], [-1, 1])
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [0, 1, -5, 2, 9, -8, -7, 5, 1], [-5, 1])
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [0, -1, 5, -3, 8, -9, 10, -15, 20, 10], [-1, 5])
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [6, 8, -19, 10, 5, 0, -20], [-19, 5])
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [46, -41, 77, -2, -5, -2, -10, 6, -73, 2], [-2, 2])
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [5, 1, 2, 3, 4, 5, 6, 7, -2, -4, -6, 5, -2], [-2, 1])
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [-10, -15, -20, 10, 5, 0, 10], [-10, 5])
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [1, 3, 0, -5, 7, 0, 2, -7, 5, 7], [-5, 1])
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [5, -10, -20, -17, 10, 5, 0, -20], [-10, 5])
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [1, -10, -2, -10, 0, 2, 8, 10, 15], [-2, 1])
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [6, 3, -6, -5, 7, 8, -8, -7, 6, 6, 6, 6], [-5, 3])
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [1, -1, 2, 3, 20, -2, 0, -7, 0, 3], [-1, 1])
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [1, -5, 9, -8, -7, 6, 1], [-5, 1])
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [0, 0, -1, 3, 2, 3, 1, 10, -2, 0, 0, 2, -1, -2], [-1, 1])
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [0, 0, -2, -3, -7, -2, -9, 4, -2, 0], [-2, 4])
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [1, 2, 3, 10, 5, 20, 6, 7, -2, -4, -6, 7], [-2, 1])
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [-19, 5, 10, -5, 4, 5, 15, 11, -8, -2, 11, 5, 5], [-2, 4])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [0, 1, -5, 2, 9, -8, -7, 5, 1, -7], [-5, 1])
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [1, 10, 2, -10, -2, 15, 2, 0, 2, 9, 1, 10, 15], [-2, 1])
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [0, 0, -1, 3, 2, 3, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [-19, 10, -5, 4, 15, 10, -8, -2, 11, -15], [-2, 4])
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [1, 3, -5, 1, 7, 9, 2, -7, -9, -41, 5], [-5, 1])
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [-10, -20, -20, 1, 10, 3, 0], [-10, 1])
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [1, 2, 3, 10, 20, 20, 6, 7, -2, -4, -6, 7], [-2, 1])
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [-20, 5, 10, -5, 15, 11, -8, 10, -2, -15, -2], [-2, 5])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [46, -41, 77, -1, -5, -2, 4, -10, -73, 2], [-1, 2])
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [-19, 5, 10, -5, 4, -7, 15, 11, -8, -2, 11, 5, 5], [-2, 4])
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [6, 3, -5, 7, 8, -8, -7, 5, 6, 7, -8], [-5, 3])
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [3, 0, -5, 7, 0, 2, -7, 5, 7], [-5, 2])
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [0, 0, -1, 3, -8, 2, 1, 0, 0, 2, 2, -8, 0], [-1, 1])
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [-10, -20, -20, 1, 11, 0], [-10, 1])
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [9, -7, -16, -7, -16, -7, 2, 5, 0, 1], [-7, 1])
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [15, -10, 4, 7, -20, 10, 5, 0, -20, 10], [-10, 4])
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [0, 6, -1, 2, 1, 10, -2, 0, 0, 2, 11, -1, 3, 11], [-1, 1])
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [-10, -2, 0, -19, 2, -6, 8, 15, 1], [-2, 1])
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [1, 3, -5, -3, 1, 7, 9, -8, -7, -9, 5, 1], [-3, 1])
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [0, 0, -1, -1, 2, 3, -2, 0, -7, 0, 3], [-1, 2])
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [-10, -20, -20, 12, 10, 0], [-10, 10])
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [-2, 0, 2, 8, 10, -2, 1, 2], [-2, 1])
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [0, 6, -1, 2, 1, 10, -2, 0, 0, 2, 11, -1, 3, 11, -1], [-1, 1])
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [-10, -20, -20, 1, 10, -1], [-1, 1])
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [0, 0, -1, -8, 1, -2, 0, 0, 0, 2, 1], [-1, 1])
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [0, 0, -1, 3, -8, 2, 1, -2, 0, 2], [-1, 1])
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [-20, 6, 10, -5, 15, 11, -8, -2, -15, -20], [-2, 6])
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [0, 0, -1, 3, -8, 10, 0, 0, 2, 2, 2], [-1, 2])
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [2, 4, 6, -3, -8, -10, 1, -2, 0], [-2, 1])
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [2, -1, 2, 3, 20, -2, 0, 8, 0, 3], [-1, 2])
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [0, -1, 5, -3, 7, -9, 10, -15, 20, -14, 10], [-1, 5])
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [0, 0, -17, 3, -8, 2, 2, -2, -16, 0, 2, 2, 2, 2], [-2, 2])
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [-19, 5, 10, 4, -4, 4, 15, 11, -8, -2, 46, -15], [-2, 4])
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [-4, -7, 1, -5, 0, 0, -3, -16, 2, -9, 0], [-3, 1])
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [-10, -15, -20, 10, 5, 0, 10, -15], [-10, 5])
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [-1, 0, -1, -3, -7, 2, 4, 14], [-1, 2])
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [5, -11, -20, -17, 10, 5, 0, -20, -17], [-11, 5])
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [1, 8, 9, -9, -7, -7, 6, 1, 1], [-7, 1])
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [6, -1, 2, 3, 3, 1, 10, -2, 0, 0, 2, 11, -1, 3], [-1, 1])
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [9, 0, -1, -3, -7, 2, 4, 14], [-1, 2])
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [1, -10, -2, -10, -19, 2, 10, 15], [-2, 1])
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [0, -1, 5, -3, 8, -9, 10, -15, 20, 10, 0], [-1, 5])
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [0, 4, 5, -3, 8, -9, 10, -15, 20, 10, 0], [-3, 4])
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [1, -5, 20, 8, -8, -7, 5], [-5, 1])
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [0, 0, -1, 3, -3, 6, 4, 6, 2, 4], [-1, 2])
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [0, -1, 2, -9, 20, -2, -1, -7, 3, 0], [-1, 2])
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [1, -5, -5, -3, 1, 7, 9, -8, -7, -9, 5, -5], [-3, 1])
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [0, 7, 0, 0], [nil, 7])
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [1, -5, 9, -8, -4, 5, 1], [-4, 1])
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [-10, 7, 9, -20, 10, 5, 0, -20], [-10, 5])
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [14, 1, 3, -5, 1, 7, 9, 2, -7, -9, 5], [-5, 1])
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [6, 3, -5, 9, -8, -7, 5], [-5, 3])
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [-1, 1, -5, 0, 0, -2, -16, 2, -9, 0, -9, -5], [-1, 1])
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [5, 8, -19, 10, 5, 0, -19], [-19, 5])
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [10, 5, 10, -5, 4, 15, 11, -8, -2, 0, -15, 10], [-2, 4])
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [0, 0, -3, -8, 4, 4, 6, 2, 0], [-3, 2])
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1, 2, 3, 4, 5, 6, 7, -2, -4, -6, -20, 20, 3, 1], [-2, 1])
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [0, -1, 5, 7, -9, 18, 10, -16, 11, 20, -3, -1], [-1, 5])
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [-10, 3, 10, 5, 0, -20], [-10, 3])
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [9, 5, -1, -3, -7, 2, 4, 14], [-1, 2])
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [-20, -19, -15, -5, 15, 11, -8, 14, -2, -15], [-2, 11])
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [1, -10, -2, 0, 2, 8, 10, 15, 1], [-2, 1])
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [-10, -20, -20, 10, 0, 0], [-10, 10])
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [0, -1, 5, -3, 7, -9, 10, -15, 5, 20, -17, 10], [-1, 5])
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [0, 0, -1, 3, 2, 3, 10, -2, 0, 0, 2, -1, -2], [-1, 2])
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [1, 10, 2, -10, -2, 15, 2, 0, 2, 9, 1, 10], [-2, 1])
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [3, 0, 0, -2, -3, -2, -9, 4, -2, 0], [-2, 3])
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [-19, 5, -5, 4, 16, 11, -8, 5, 15, 11, -15, 5, 5], [-5, 4])
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [-20, 5, 10, -5, 15, 11, -8, 10, -2, -14, 5], [-2, 5])
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, -1, 5, -3, 7, 6, -15, 20, -3, -15, -3], [-1, 1])
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [0, 0, -3, -7, -9, 2, 4, 6, 0], [-3, 2])
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [15, -19, 5, 10, -5, 4, 15, 11, -8, -2, 11, -15], [-2, 4])
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1, 3, 5, 1, 7, 9, -8, 2, -7, -9, 5], [-7, 1])
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [1, 8, 9, 7, -8, -7, -7, 5, 1, 1], [-7, 1])
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [-19, 5, 10, -5, 4, 15, 11, -8, -2, 11, 5, 5], [-2, 4])
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [-20, 5, -3, 10, -5, 15, 11, -2, -15, -2], [-2, 5])
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [0, -15, 0, -3, -7, 4, 6, -3], [-3, 4])
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [0, 0, -1, 2, 20, -2, -1, -6, 0, 2], [-1, 2])
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [0, 0, -1, -16, -8, 2, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [0, 0, -1, 3, -8, 2, -2, 0, -5, 0, -2, 0, 0], [-1, 2])
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [2, -10, -2, 0, 2, 10, 15, -2], [-2, 2])
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [-11, -10, -20, 10, 0, -20, 10], [-10, 10])
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [-3, 0, -1, -3, -7, 4, -8, 0, -2, -3], [-1, 4])
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [-20, -10, -2, 0, -19, -20, 3, 2, -6, 8, 15, 1], [-2, 1])
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [6, -10, -20, 10, 4, 0, 6], [-10, 4])
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [5, -10, -20, 10, 5, 0, -20, 5], [-10, 5])
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [6, 5, -5, -16, -17, 8, -8, -7, 19, 5, 6, -7], [-5, 5])
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [0, 0, -1, 3, -8, 1, -2, 0, 0, 7, 2, -3, 1], [-1, 1])
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [0, -2, 2, -9, 20, -2, 0, 3, 0, 2], [-2, 2])
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [1, 10, 2, 3, -10, -2, 2, 0, -20, 9, 1, 10, 15], [-2, 1])
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [0, 0, -1, 3, 2, 3, 0, 10, -2, 0, 0, 2, -1, -2], [-1, 2])
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [12, -2, 0, 2, -6, 2, 15], [-2, 2])
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [-20, 5, 10, -5, 15, 11, 12, 16, -2, -15], [-2, 5])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [-20, 5, 10, -5, 15, 11, -7, 15, 14, -2, -15], [-2, 5])
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [-10, -2, 0, -19, 2, -6, 8, 15, 1, 0, 0], [-2, 1])
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [9, 0, -1, -3, -7, 2, 4, 14, -7], [-1, 2])
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 3, 5, 1, -7, 7, 9, -8, 2, -7, 5], [-7, 1])
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [0, -1, 3, -8, 1, -2, 0, 0, 2, -3, 1, 3], [-1, 1])
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [-1, 0, -1, -3, -7, 2, 4, 14, 0], [-1, 2])
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [-1, 0, 0, -3, -7, -9, 2, 4, 6, 6], [-1, 2])
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [6, 1, 4, -5, 7, 8, -8, -7, 5], [-5, 1])
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [-41, -20, 10, 0], [-20, 10])
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [-19, 5, 10, -5, 4, 15, 11, -9, 7, -2, -15], [-2, 4])
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [0, 6, -1, 2, 1, 10, -2, 0, 0, 2, 11, -1, 3, 11, 0], [-1, 1])
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [-20, -11, -20, -17, 10, 5, 0, -20, -17], [-11, 5])
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [0, -8, 0, -1, 3, -8, 1, -2, 0, 2, -3, 1, 1, 3], [-1, 1])
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [0, -1, 3, -3, 6, 4, 6, 2, -5, 6, 2, 6], [-1, 2])
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [-19, 5, 10, -5, 4, -8, 11, -2, -15], [-2, 4])
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [-7, 1, -3, -7, -1, 15, -7, 2, 4, 6], [-1, 1])
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [0, 0, -1, 2, 3, 20, -2, 0, 0, 2, 2], [-1, 2])
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [15, -10, 7, -20, 10, 5, -20], [-10, 5])
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [-20, 10, -5, 15, 11, -8, -15], [-5, 10])
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [-10, -15, -20, 10, 5, 0, 5], [-10, 5])
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [0, 0, -1, 2, 9, 20, -2, 0, 0, 2], [-1, 2])
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [0, -2, 2, -9, 20, -2, 0, 3, 0, 2, 0], [-2, 2])
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [-1, 0, 0, -3, -7, -17, 2, 4, 6, 6], [-1, 2])
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [0, 0, -1, -8, 1, -2, 0, 0, 2, 1], [-1, 1])
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [0, 0, -1, 2, 0, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [2, 10, 4, 6, -10, 11, -3, -5], [-3, 2])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [0, -1, 3, -3, 6, 4, 7, 2, -5, 6, 2, 6], [-1, 2])
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [0, 0, -1, 3, -8, -41, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [0, 0, -1, 3, -5, 3, 1, 10, -2, 0, 0, 2], [-1, 1])
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [-1, 2, 3, 3, 1, 10, -2, 0, 0, 2, 11, -1, 3, 11], [-1, 1])
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [0, 0, -3, -7, -9, 2, 4, 6, 0, 2], [-3, 2])
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [46, -41, 4, 2, -1, -5, -2, 4, -10, -73, 2], [-1, 2])
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [5, -11, 1, -17, 10, 5, 0, -20, -17], [-11, 1])
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [1, 0, 3, -5, 1, 7, 9, 2, -9, -41, 5], [-5, 1])
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [0, 0, -8, 4, 4, 6, 2, 0], [-8, 2])
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [0, 5, -3, -7, -9, 2, 4, 6, 6], [-3, 2])
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [-10, -20, -20, 2, 4, 0], [-10, 2])
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [1, 0, 3, -5, 1, 7, 9, 2, -9, -41], [-5, 1])
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [-1, -5, 0, 0, -2, -16, 2, -9, 0, -9, -5], [-1, 2])
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [0, 0, -10, -1, 2, 9, 3, 20, -2, 0, -7, 0, 3, 20], [-1, 2])
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [1, 0, 3, -5, 1, 7, 9, 20, -9, -41, 5], [-5, 1])
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [8, -19, 10, 5, 0, -20], [-19, 5])
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [0, 0, -1, 2, 3, 20, -2, 0, -7, 0, 15, 3, 20, 20], [-1, 2])
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [1, 0, -5, 7, 0, 2, -7, 5, 7], [-5, 1])
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [-17, 2, 4, -10, -9, 1, -3, -5], [-3, 1])
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [20, 0, -1, 2, 1, -2, 0, 0, 2, -2], [-1, 1])
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [46, -41, 77, -1, -5, -2, 4, -10, 2], [-1, 2])
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [15, -10, 4, 20, 7, -7, -20, 10, 5, 0, -20, 10], [-7, 4])
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [1, 2, 3, 4, 5, 6, 9, 7, -2, -4, -6, 5], [-2, 1])
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [6, -10, -20, 10, 4, 0, -20], [-10, 4])
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [0, 5, -3, 7, -9, 10, -15, 20, -3, 10], [-3, 5])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [1, 10, 8, -5, -8, -7, -7, 5, 1, -8], [-5, 1])
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [3, -5, 1, 7, 9, -8, -7, -9, 5, 1], [-5, 1])
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [-1, -3, -9, -14, 3, -15, 20, -9, -9], [-1, 3])
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [5, 1, 2, 3, 4, 5, 6, 7, -2, -4, -6, 5, 2], [-2, 1])
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [6, 2, 3, 10, 20, 20, 6, 7, -2, -4, -6, 7], [-2, 2])
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [-10, -2, 0, -19, 2, -6, -1, 15, 1, 0, 0], [-1, 1])
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [0, 0, 9, -4, -7, 2, 4, 6], [-4, 2])
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [5, -10, -20, 10, 5, 0, -20, 5, 5], [-10, 5])
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [4, 0, 0, -1, 3, -3, 6, 4, 6, 2, 4], [-1, 2])
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [1, 10, 8, 9, -8, -7, -7, 5, 1, -8, 9], [-7, 1])
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [0, 0, -1, 3, 2, 3, 1, -19, -2, 0, 0, 2, -1, 0], [-1, 1])
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [0, 0, -1, -3, -7, -2, 4, -2, 0, -2, -2], [-1, 4])
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [1, 3, -5, 2, 7, 9, -8, -7, -9, 5, 1], [-5, 1])
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [-19, 5, 10, -19, 15, 11, -8, -2, -15, 11, -15, 15], [-2, 5])
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [2, 4, 6, -10, -9, 1, -3, -5, -10], [-3, 1])
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [6, -10, -19, 5, 0, -21, -20, -20], [-10, 5])
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [1, 10, 2, -10, -2, 2, 0, 9, 1, 10, 15], [-2, 1])
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [9, 2, -7, -7, 5, 1, 9], [-7, 1])
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 2, 3, -14, 4, 6, 7, -15, -4, -6, 5, -4, 7], [-4, 1])
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [6, -1, 2, 3, 3, 10, -2, 0, 2, 11, -1, 3], [-1, 2])
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [-19, 5, 10, -5, 16, 11, -9, -2, -15], [-2, 5])
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, 3, 5, 1, 7, -8, 2, -7, -9, 5], [-7, 1])
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [0, 0, -1, 3, -8, 2, 1, -2, 0, 0, 1], [-1, 1])
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [-1, 0, 0, -3, -7, -9, 2, 4, 6, 5], [-1, 2])
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [-11, -20, 10, 5, 0, -20], [-11, 5])
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [0, 0, -1, -3, -7, 2, 4, 0, 6, -7, -7], [-1, 2])
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [0, 1, -1, 3, -9, -41, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [5, -10, -20, 10, 5, -4, 0, -20], [-4, 5])
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [0, 0, -1, 3, 2, 3, 1, -19, -2, 0, 0, 2, -1, 1, 0], [-1, 1])
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [9, -7, -19, -7, -16, -7, 2, 5, 0, 1], [-7, 1])
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [0, 1, -5, 2, 9, -8, 16, -7, 5, 1, -7, -8], [-5, 1])
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [0, -8, 0, -1, 3, -8, 1, -2, 0, 2, -3, 14, 1, 1, 3, -8], [-1, 1])
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [0, -3, -7, -9, 2, 3, 8, -9, 6], [-3, 2])
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [1, 2, 3, 10, 5, 6, 7, -2, -4, -6, 7], [-2, 1])
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [0, 0, -1, 3, -2, 6, 4, 6, 2, 4], [-1, 2])
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [15, -19, 5, 10, -5, 16, 4, 15, 11, -8, -2, 11, -15], [-2, 4])
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [0, 0, -1, 2, -20, 20, -2, 0, 0, 2], [-1, 2])
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-7, 1, -5, 0, 0, -16, 2, -9, 0, 0], [-5, 1])
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [-7, 1, -5, 0, 0, -16, 2, -9, 0], [-5, 1])
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [6, 1, 3, -10, -5, 7, 9, -8, -7, -9, 19, 5, -9], [-5, 1])
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [5, 11, 2, 3, 4, 5, 6, 7, -2, -4, -6, 5], [-2, 2])
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [-7, 0, -7, 4, 6, -2], [-2, 4])
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [0, 0, -1, 3, -8, 1, -2, 0, 0, 7, 2, -3, 1, 1], [-1, 1])
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [-7, 1, -5, 0, 0, -2, -16, -20, 2, -9, 0, -15, -5], [-2, 1])
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [10, 5, 10, 8, 4, 15, 11, -8, -2, 0, -15, 10], [-2, 4])
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [1, -10, -2, 0, 2, 9, 10, 15, 15], [-2, 1])
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [1, 10, 0, 0, -1, 0, 0, 0], [-1, 1])
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [0, 0, -1, 3, 2, 3, 46, 1, 10, -2, 0, 0, 2], [-1, 1])
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [-10, -2, 0, 1, 2, 10, 15, 15], [-2, 1])
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [5, 8, 20, 10, 5, 0, -19], [-19, 5])
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 8, 9, -9, -7, -7, 15, 1, 1], [-7, 1])
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [0, 0, -1, 3, -1, 2, 1, 7, -19, -2, 0, 0, 2, -1, 0, 2], [-1, 1])
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [0, -1, 3, 2, 1, -2, 0, 0, 2, 2], [-1, 1])
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [5, -17, 1, 2, 3, 4, 5, 6, 7, -2, -4, -6, 5, 2, 2], [-2, 1])
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [-1, 0, 1, -3, -7, -17, 2, 4, 6, 6, -7], [-1, 1])
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [0, 0, -15, 3, 2, 3, 1, 10, -2, 0, 0, 2, -1, -2], [-1, 1])
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 2, 3, 10, 5, 20, 6, 7, -2, -4, -6], [-2, 1])
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [-10, -2, 0, -6, 8, 10, 15], [-2, 8])
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [6, 5, 8, -19, 10, 5, 0, -20], [-19, 5])
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [0, 0, -1, 2, 3, 20, -2, 0, -7, 0, 2, 2], [-1, 2])
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [-1, 5, -3, 7, -9, 10, -15, 10, 10, -9], [-1, 5])
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [-19, 5, 10, -5, 4, 15, 11, -8, -2, 11, -8, -15, 15], [-2, 4])
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [-20, 5, -3, 10, -5, 15, 11, -2, 14, -2, -2, -2], [-2, 5])
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [6, 1, 3, 9, -5, 7, 8, -8, -7, 5], [-5, 1])
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [1, 3, -5, 1, 7, 9, 2, -9, -41, 5, -41], [-5, 1])
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [0, 0, 3, -8, 2, 1, -2, 0, 0, 2, 2, 2], [-2, 1])
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [0, -3, -7, -9, 2, 3, 8, 6, 6, -7], [-3, 2])
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [-10, -20, -20, 1, 3, 0], [-10, 1])
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [-19, 5, -5, 4, 16, 11, -8, 5, 15, 11, -15, 5, 5, 11], [-5, 4])
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [-6, 8, -19, 10, 5, 0, -20], [-6, 5])
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [4, 6, -10, 1, -3, 0, 1], [-3, 1])
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 3, 5, 1, 7, 9, -8, 2, -7, -9, 5, 5], [-7, 1])
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [0, 0, -1, -3, -7, -2, -9, 4, -2, 0, -2], [-1, 4])
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [3, -5, 7, 9, -8, -15, -7, -9, 5], [-5, 3])
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [6, -5, 7, 8, -8, -7, 5, 6, 7, -8], [-5, 5])
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [-7, 1, -5, 0, 0, -16, 2, -9, 0, 1], [-5, 1])
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [0, -1, 3, -3, 6, 4, 2, -5, 6, 2, 6], [-1, 2])
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [-1, 15, 0, 14, -3, 2, -8, 2, 6, 1, 2, 0, 0], [-1, 1])
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [0, 0, -1, 3, 2, 3, 46, 1, 10, -2, 0, 0, 2, -2], [-1, 1])
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [-73, -2, 0, 2, 8, 10, 15, 15], [-2, 2])
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [-20, -11, -20, -17, 10, 5, 0, -20], [-11, 5])
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [-20, 5, 10, -5, 4, 11, 12, 16, -2, -15, 16], [-2, 4])
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [-1, 2, 3, 3, 1, 10, 0, 0, 2, 11, -1, 3, 11], [-1, 1])
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [12, -2, 2, -6, 2, 15], [-2, 2])
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, -5, 20, 8, -8, -7, 4], [-5, 1])
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [-20, -5, 0, 0, -5, -2, -16, 2, -9, 0, -5], [-2, 2])
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [-10, -15, -20, 10, 5, 0, 5, -20], [-10, 5])
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1, -10, -2, 46, 0, 2, 9, 10, 15, 15], [-2, 1])
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [0, 1, -10, -10, -19, 2, 10, 15], [-10, 1])
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [-1, 5, -3, 7, -9, 10, -15, 20, -3, 5], [-1, 5])
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [-8, 1, -1, 2, 3, 20, -2, 0, -7, 0, 3], [-1, 1])
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [-21, 5, -10, -20, 10, 5, 0, -20, 5], [-10, 5])
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [-1, 3, -3, 6, 4, 7, 2, -5, 6, 2, 6], [-1, 2])
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [0, 0, -1, 3, -1, -19, 2, 1, 7, -19, -2, 0, 0, 2, -1, 0, 2, 2], [-1, 1])
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [15, -19, 5, 10, -5, 4, 11, -8, -2, 11, -15, 15], [-2, 4])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [1, -5, 0, 0, -16, 2, -9, 0, 0], [-5, 1])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [6, -19, 12, -10, -19, 5, 0, -21, -20, -20, 0], [-10, 5])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [0, 0, -1, 3, 2, 3, 1, 7, -19, -2, 0, 14, 2, -1, 0, 1], [-1, 1])
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [0, 0, -1, 3, 2, 3, 1, 7, -19, -2, 0, 14, 2, -1, 0, 1, -2], [-1, 1])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [-1, 15, 0, 14, -3, 2, -8, 2, 77, 1, 2, 0, 0, -1], [-1, 1])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [10, 5, 10, -5, 4, 15, 11, -8, -2, 0, 18, -15, -8, 16, 10], [-2, 4])
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [6, 5, -5, -16, 8, -8, -7, 5, 6, -7, 6, -7], [-5, 5])
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [-10, -20, 10, 0, 10], [-10, 10])
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [0, 0, 12, -1, 2, 3, 20, -2, 0, -7, 0, 2, 0], [-1, 2])
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [-19, 5, 10, -19, 15, 11, 8, -8, -2, -15, 11, -15, 15], [-2, 5])
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [4, 6, 5, -5, -16, 8, -8, -7, 5, 4, 6, -16], [-5, 4])
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [7, -19, 10, 5, -20], [-19, 5])
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [1, -5, 9, -8, -7, -7, 1, -5], [-5, 1])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [3, -5, 2, 7, 9, -8, -7, -9, 5, 1], [-5, 1])
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [-5, 0, 5], [-5, 5])
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [-5, 0, 5, 0, -5], [-5, 5])
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [0, 0, 0], [nil, nil])
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [-1, -2, -3], [-1, nil])
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 2, 3], [nil, 1])
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [-1000000, 0, 1000000], [-1000000, 1000000])
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [-9, -6, -3, -1, -8], [-1, nil])
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [-10], [-10, nil])
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [-5, 10], [-5, 10])
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 2, 3, 4], [nil, 1])
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [0, 0, -1, 2, 1, 2, -2, 0, 0, 2], [-1, 1])
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3], [-3, 1])
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [-2, -4, -6, 0, -4, -10, 0, -1], [-1, nil])
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [0, -1, -1, 2, 1, -2, 0, 0, 2], [-1, 1])
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [7, 1, 3, -5, 7, 9, -8, -7, -9, 5], [-5, 1])
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [0, 2, -1, -1, 2, 1, -2, 0, 0, 2, 0], [-1, 1])
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [0, -1, 5, -3, 7, -9, 10, -15], [-1, 5])
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [0, 0, -1, 2, 1, -2, 0, 0, 2, -1], [-1, 1])
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [-10, -15, -20, 10, 5, -20, 0], [-10, 5])
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [-20, 5, 10, -5, -4, 15, 11, -8, -2, -15], [-2, 5])
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [-20, 5, 10, -5, 16, -4, 15, 11, -8, -2, -15], [-2, 5])
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [0, 2, -1, -1, 2, 1, -2, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [5, 10, -5, 15, 11, -2, -15], [-2, 5])
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [0, 2, -1, -1, 2, 1, -2, 0, 0, 8, 2, 0], [-1, 1])
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [-2, -4, -6, 0, -4, -10, 0, -1, -10], [-1, nil])
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [5, 10, -5, 15, 6, -2, -15], [-2, 5])
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [-20, 5, -5, -4, 15, 11, -8, -2, -15, -20], [-2, 5])
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [2, 4, 1, 6, -8, -10, 1, -3, -5], [-3, 1])
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [1, 3, -5, 7, 9, -8, -7, -9, 5, -9], [-5, 1])
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 3, 3], [-3, 1])
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [0, 2, -1, -1, 2, 1, -2, 0, -7, 2, 0, 0, 0], [-1, 1])
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [0, 2, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0], [-1, 1])
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [0, 2, -1, -1, 2, 1, -2, 0, -7, 2, 0, 0, 0, -7], [-1, 1])
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [2, 4, 6, -8, -10, 1, -3], [-3, 1])
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [0, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0], [-1, 1])
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [0, 2, -1, -1, 2, -2, 0, 0, 2, 0, -1], [-1, 2])
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 0, 0, 0, -7], [-1, 1])
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [2, 4, 6, -10, 1, -3, -5], [-3, 1])
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [2, 4, 6, -10, 1, -3, -5, 1], [-3, 1])
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [-20, 5, -5, -4, 15, 11, -8, -2, -15, -20, -20], [-2, 5])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [0, 2, -1, -1, 2, -2, 0, 0, 2, 0], [-1, 2])
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [-20, 0, 10, -5, 15, 11, -8, -2, -15], [-2, 10])
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [0, -1, 2, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0], [-1, 1])
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [-2, -4, -6, -4, -10, -8, 0, -1, -6], [-1, nil])
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [0, -4, 0, -1, -1, 2, -2, 0, 0, 2, 0, -4], [-1, 2])
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [-2, -4, -6, 16, -4, -10, 0, -1], [-1, 16])
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [0, 5, -3, 7, -9, 10, -15, 6, 20], [-3, 5])
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [0, -2, -1, 5, -3, 7, 10, -15], [-1, 5])
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [-20, 0, -5, 5, 15, 11, -2, -15, -20], [-2, 5])
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [-1, -4, -6, 16, -4, -10, 0, -1], [-1, 16])
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [1, 5, -5, -4, 15, 11, -8, -2, -15, -20], [-2, 1])
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [2, 4, 1, 6, -8, -9, -6, -3, -5], [-3, 1])
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [2, 5, 6, -10, 1, -3, -5, 1], [-3, 1])
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [-10, -15, -20, 5, -20, 0, 0], [-10, 5])
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [2, 5, 6, -10, 1, -3, -3, -5, 20], [-3, 1])
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 0, -7], [-1, 1])
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [1, 2, 3, 5, 6, 7, -2, -4, -6], [-2, 1])
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 0, -7, -7, -7], [-1, 1])
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [1, 2, 3, 5, 4, 5, 6, 7, -2, -4, -6, 6], [-2, 1])
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, -10], [-3, 1])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [2, -1, -1, 2, 1, -2, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [1, 2, 3, 5, -1, 6, 7, -2, -4, -6], [-1, 1])
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [0, 2, -1, -1, 2, 1, 15, -2, -1, 0, 8, 16, 0], [-1, 1])
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [-6, 0, 0, -1, 2, 1, 2, -2, 0, 0, 2], [-1, 1])
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [3, 2, 4, 6, -8, -10, 1, -4, -5, 3], [-4, 1])
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [1, 2, -6, 3, 5, -8, 6, 7, 16, -6], [-6, 1])
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [0, 2, 1, -1, -1, 2, 1, -2, 0, 2, 0, 0, 0, -7, -7], [-1, 1])
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [0, 2, -1, -1, 2, -2, 0, 0, 2, -3], [-1, 2])
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [0, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0, 1], [-1, 1])
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [-10, -15, -20, 4, 10, 0], [-10, 4])
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [-10, -15, -20, 10, 5, -20, 0, 0], [-10, 5])
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [-20, 0, 10, -5, 15, 11, 0, -8, -2, -15], [-2, 10])
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 3, 0, -7, 0], [-1, 1])
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [-20, 5, -5, 15, 11, 4, -2, -15, -20, -20], [-2, 4])
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [-20, 0, -5, -20, 15, 11, -2, -15, -20], [-2, 11])
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [3, 2, 4, 6, -8, -7, -10, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [0, 5, 6, -3, 7, -9, 10, -15, 6, 20, 20], [-3, 5])
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [0, 0, -1, 2, 1, 2, -2, 0, 8, 2], [-1, 1])
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [0, 2, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0, 1, 0], [-1, 1])
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, -7, -7, -7], [-1, 1])
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [2, 5, 6, -10, 1, -3, -5, 20], [-3, 1])
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [2, -1, -1, 2, 1, -2, 0, 2, 0, 0], [-1, 1])
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [0, 2, -1, -1, 2, 2, 1, -2, 0, -7, 2, 0, 0, -7], [-1, 1])
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [-20, 5, 10, -5, 15, 11, -8, -2, 4, -15], [-2, 4])
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, -8], [-3, 1])
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [-10, -15, -20, -15, 10, 5, 0], [-10, 5])
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [7, 1, 3, -20, 7, 9, -8, -6, -9, 5, -8], [-6, 1])
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [-1, -1, 2, 1, -2, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [0, 0, -1, 2, 1, 2, -2, 0, 0, 2, 0, 2], [-1, 1])
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [0, -1, 2, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0, 0], [-1, 1])
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [0, 0, -1, 2, 1, 2, -2, 0, 0, 2, 0, 2, 2], [-1, 1])
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [0, -1, 5, -3, 7, -9, 10, -15, 2], [-1, 2])
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [2, 4, 1, 6, -8, -9, -6, -3], [-3, 1])
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 3], [-3, 1])
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [2, 4, 6, -8, -10, -2, 1, -3], [-2, 1])
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [-7, -10, -15, -20, 10, 5, -20, 0, 0, -15], [-7, 5])
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [-2, -4, -6, 0, -4, -10, 0, -1, -10, -10], [-1, nil])
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [2, 4, 6, -10, 1, -3, -5, 0], [-3, 1])
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, -7, -7, 0], [-1, 1])
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [1, 2, -6, 3, 5, -8, 6, -2, 16, -6], [-2, 1])
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [3, 2, 4, 6, -8, -7, -10, 1, -3, -5, -4, 3, -8], [-3, 1])
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [2, 4, 6, -8, 4, 1, -3, -5, 4], [-3, 1])
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 3, 0, 3], [-3, 1])
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [-6, 0, -1, 2, 1, 2, -2, 0, 0, 2], [-1, 1])
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [0, 2, -1, -1, 2, 1, 8, -2, -95, 0, -7, 2, 2, 0, 0, 0, -7, 0, 8], [-1, 1])
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [2, 7, 1, 3, -5, 7, 9, -8, -7, -9, -4, 5], [-4, 1])
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [2, 5, 6, 2, 1, -3, -5, 1], [-3, 1])
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [2, 5, 6, 2, -95, -3, -5, 1], [-3, 1])
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [-10, -15, -20, 10, 5, -20, -19, 0], [-10, 5])
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [-10, -15, -20, 10, 5, -15, -20, 0, -10], [-10, 5])
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [-10, -20, -15, -20, 4, 10, 0], [-10, 4])
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [0, -1, 5, -3, 0, 7, -9, 10, -15, 2, 5], [-1, 2])
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [2, -10, 4, 1, 6, -8, -9, -6, -3, -5], [-3, 1])
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [-20, -5, 10, -5, 16, -4, 15, 11, -8, -2, -15], [-2, 10])
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [-10, -15, -11, 9, 10, 5, -20, 0], [-10, 5])
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [2, 11, 4, 6, -10, 1, -3, -5, 10, 1], [-3, 1])
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [2, 4, 6, -8, -7, -10, 1, -3, -5, -4, 3, -8, -3, -3], [-3, 1])
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [2, 2, 4, 6, -8, -10, 1, -3, 15, 3, 3, 0, 3, 4], [-3, 1])
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [0, -1, 5, -3, 7, -9, 10, 20], [-1, 5])
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [2, 5, 6, -10, 1, -3, -5, 20, 2], [-3, 1])
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [2, -10, 4, 1, 6, -8, -9, -6, -3, -5, 2], [-3, 1])
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [-10, -15, -20, 4, 10, 0, 10, 4, -10], [-10, 4])
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [0, 2, -1, -1, 1, 8, -2, -95, 0, -7, 2, 2, 0, 0, 0, -7, 0, 8], [-1, 1])
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 3, 4], [-3, 1])
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [0, -1, 5, -3, 7, -9, 20, -3], [-1, 5])
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, 2, 10, 3, 5, -8, 6, -2, 16, -6, 6], [-2, 1])
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [-20, 0, -5, -20, 15, 11, -2, -15, 2], [-2, 2])
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [3, 2, 4, 6, 7, -10, 1, -3, -5, 3, 3], [-3, 1])
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [-20, 5, -5, -4, 15, 11, -8, -2, -15, -20, -20, -5], [-2, 5])
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [-10, -15, -20, 10, 5, 0, 0, -20, -10], [-10, 5])
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [2, 4, 6, -8, -10, -2, 1, -3, 6, -2], [-2, 1])
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [3, 2, 4, 6, -8, -10, 20, -3, -5, 3, 3, 0, 3], [-3, 2])
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [2, -1, -1, 2, 1, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 0, -7, 0], [-1, 1])
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [0, 0, -1, 1, 2, 1, 2, -2, 0, 0, 2, 0, 2, 2], [-1, 1])
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [3, 2, 4, 6, -11, -10, 2, -3, -5, 3, 2], [-3, 2])
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [0, -1, 5, -3, 7, -9, 10, -15, -16, 2], [-1, 2])
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [0, 0, -1, 2, 1, 2, -2, -1, 0, 2, 0, 2], [-1, 1])
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [-20, 5, 10, -5, 15, 11, -8, -2, -15, 14], [-2, 5])
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [2, 5, 5, 6, 6, -10, 1, -3, -5], [-3, 1])
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [0, -1, 2, 1, -2, -1, 0, 8, 2, 0, 1], [-1, 1])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [2, 4, -8, -10, 1, -3, -5, -4, 3, -8, -3, -3], [-3, 1])
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [1, 2, 10, 3, 5, -8, 6, -2, -6, 6, 1], [-2, 1])
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [0, 2, -1, -1, 2, 1, -2, 0, -7, 2, 0, 0, 0, -11, -7], [-1, 1])
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [-20, 0, 10, -5, 15, 11, 0, -4, -2, -15], [-2, 10])
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [-2, -4, -6, 0, -4, -10, 0, -1, -10, -10, 0], [-1, nil])
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [0, -1, 2, -1, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0, 0], [-1, 1])
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [2, 4, 6, -8, 4, 1, -3, -5, 4, -3, 6], [-3, 1])
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [-20, 5, 10, -5, 15, 11, -8, -2, 4, -15, -20], [-2, 4])
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [0, 5, 6, -3, 7, -9, -4, 10, -15, 6, 20, 20], [-3, 5])
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [0, -1, -10, 5, -3, -9, 10, -15], [-1, 5])
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [3, 2, 4, 6, -11, -10, 2, -5, 3, 2], [-5, 2])
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [0, -1, -10, 5, -3, 10, -15], [-1, 5])
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [2, 5, 5, 6, 6, 3, -10, 1, -3, -5], [-3, 1])
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [3, 2, 4, 6, -9, -10, 1, -4, -5, 3], [-4, 1])
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [1, 2, 10, 3, 5, -8, 6, -2, -6, 6, 1, 6], [-2, 1])
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [0, 2, -1, 2, 1, 15, -2, -1, 0, 8, 16, 0, 0, -1], [-1, 1])
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [2, 4, 6, -8, -10, 1, -3, -5, 1], [-3, 1])
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [-20, 5, -5, -4, 15, 20, 11, -8, -2, -15, -20], [-2, 5])
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [-2, -4, -6, 16, -4, -10, 0, -1, -4], [-1, 16])
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [2, -1, -1, 2, 1, -2, 0, 9, 0, 2, 0, 0], [-1, 1])
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [-15, -20, 5, -20, 0], [-15, 5])
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [-2, -4, -6, -20, -4, -10, -2, 0, -1, -6], [-1, nil])
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [1, 5, -5, -4, 15, 11, -8, -2, -15, -20, 3], [-2, 1])
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [5, 6, -3, 7, -9, -4, 10, -15, 6, 20, 20], [-3, 5])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [2, 4, 6, -10, -2, 1, -3], [-2, 1])
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [2, 5, -6, 15, 6, 3, 1, -3, -5, 6], [-3, 1])
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [3, 2, 4, 6, -8, -10, 1, -5, -5, 3], [-5, 1])
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [1, 9, 2, 10, 10, 3, 5, -8, 6, -2, -6, 6, -4, 1], [-2, 1])
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [2, 2, 4, 6, -8, 3, -10, 1, -3, 15, 3, 3, 0, 3, 4], [-3, 1])
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [4, 6, -10, -3, -5, -5], [-3, 4])
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [7, 1, -10, 3, -20, 7, 9, -8, -6, -11, -9, 5, -8], [-6, 1])
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [2, 5, 6, -10, 1, -15, 20, -3, -5, 20], [-3, 1])
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [0, -1, -3, 7, -9, 10, -15, 20], [-1, 7])
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [2, 5, 6, -10, -19, -15, 20, -3, -5, 20], [-3, 2])
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [9, 5, 6, 2, 1, -3, -5, 1], [-3, 1])
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [-20, 5, 10, -5, 16, -4, 15, 11, -8, -2, 1], [-2, 1])
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [-15, 85, 0, 0, -1, 2, 1, 2, -2, 0, 0, 2], [-1, 1])
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [2, 4, 1, 6, -9, -6, -3, -5], [-3, 1])
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [4, 5, -10, -3, -5, -5, 4], [-3, 4])
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [0, -1, -1, 1, 8, -2, 0, -7, 2, 2, 0, 7, 0, 0, -7, -7, -7], [-1, 1])
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [-20, 5, 10, -5, -4, 15, 11, -8, -2, -15, 5], [-2, 5])
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [3, 2, 2, 4, 6, -8, -10, 1, -4, -5, 3], [-4, 1])
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [0, 2, -1, -1, 2, 1, -2, 0, 0, 2, 0, 0, 0], [-1, 1])
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [2, 4, 6, -10, 1, -3, -5, -3], [-3, 1])
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 0, -7, -7, 0], [-1, 1])
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [0, -6, 2, -1, -1, 2, 1, 8, -2, -95, 0, -7, 2, 2, 0, 0, 0, -7, 0, 8], [-1, 1])
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [-15, 2, 4, 1, 6, -9, -6, -3], [-3, 1])
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [0, 2, -1, -1, 2, 0, 0, 2], [-1, 2])
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [2, 4, 6, -8, -10, 1, 8], [-8, 1])
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [-20, 5, 10, -5, 15, -6, 11, -8, -2, 4, -15], [-2, 4])
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [-10, -15, -20, 10, 5, -20, -15, -20, 0, -10], [-10, 5])
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [0, -1, 2, -1, -1, -1, 2, 1, -2, -1, 0, 8, 2, 0, 0, -1], [-1, 1])
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [2, -1, -1, 2, 0, 0, 2, 0, -1], [-1, 2])
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [2, 5, 6, -10, -19, -15, 20, -3, -3, -5, 20], [-3, 2])
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [1, 9, 2, 10, 10, 3, 5, -8, 5, -2, -6, 6, -4, 1], [-2, 1])
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [2, 2, 4, 6, -8, 3, -10, 1, -3, 15, 3, 3, 0, 3, 4, 3, 15], [-3, 1])
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [3, 2, 4, 6, -8, -10, 1, -5, -5, 3, -5], [-5, 1])
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [5, 6, -3, -2, 7, -9, -4, 10, -15, 6, 20, 20], [-2, 5])
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [5, 6, -3, -2, 7, -9, 2, -4, 10, -15, 6, 20, 20, 6], [-2, 2])
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [-2, 2, 5, 5, 6, 4, -10, 1, -3, -5, 6], [-2, 1])
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [1, 9, 2, -16, 10, 3, 6, -8, 5, -2, -6, 6, -4, 1], [-2, 1])
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [0, 0, 2, -1, 2, 1, 2, -2, 0, 0, 2], [-1, 1])
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 0, -7, 1], [-1, 1])
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 6, 3, 3], [-3, 1])
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [2, -1, -1, -95, 2, 1, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [2, 4, -8, -7, -10, 1, -3, -1, -4, 3, -8, -3, -3], [-1, 1])
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [-20, 0, -5, -20, 15, 11, -2, -15, -20, -20], [-2, 11])
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [0, -1, -1, 2, 1, -2, 0, -1, 0, 8, 2, 0, 1, 1], [-1, 1])
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [-2, -4, -6, -4, -10, -9, 0, -1, -6], [-1, nil])
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 3, 0, -7, 0, 0], [-1, 1])
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [2, 5, 6, -10, 1, -15, 20, -3, -5, 20, -15], [-3, 1])
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [2, 4, 6, -10, 1, -3, 9, 1], [-3, 1])
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [3, 2, 6, -8, -7, -10, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [0, -1, -1, 1, 8, -2, 0, -7, 2, 2, 0, 7, 0, 0, -7, -7, -7, 0], [-1, 1])
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [0, -2, -1, 5, -3, 7, -2], [-1, 5])
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [0, 5, -3, 7, 10, -15, -16, 2], [-3, 2])
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [2, 5, 6, -10, 1, -15, 20, -3, -5, 20, 8, -15], [-3, 1])
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [2, 4, 1, 6, 2, -9, -6, -3, -5, -9], [-3, 1])
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [3, 2, 6, -8, -7, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [3, 2, 4, 6, -9, -10, 1, -5, -5, 3], [-5, 1])
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [1, 2, 10, 3, -16, 11, 6, -2, 16, -6, 6], [-2, 1])
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [-20, 0, 10, -5, 15, 11, -2, -15], [-2, 10])
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [-10, -15, -20, -9, 4, 10, 0], [-9, 4])
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [0, 2, -1, 2, 1, 15, -2, 4, 0, 8, 16, 0, 0, -1], [-1, 1])
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [2, -1, 2, 0, 0, 2, -1], [-1, 2])
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [0, 2, -1, 2, 1, 15, -2, 4, 0, 8, 16, 0, -7, -20, -1], [-1, 1])
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [3, 6, 4, 6, -9, -10, 1, -4, -5, 3], [-4, 1])
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [-20, 5, -5, -4, 15, 11, -8, -15, -20, -20, -5], [-4, 5])
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [2, 4, 6, -8, 4, 1, 3, -5, 4, -3, 6], [-3, 1])
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [-20, 0, -5, -20, 15, 11, -2, -15, -20, -20, -20], [-2, 11])
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [3, 2, 6, -8, -7, -4, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [2, 4, 6, 15, -8, -10, 1, -3, -5, 1, 1], [-3, 1])
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [2, 6, 1, 6, 2, -9, -6, -3, -5, -9], [-3, 1])
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [2, -10, 4, 1, 6, -8, -9, -6, -3, 2, -5, 2], [-3, 1])
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [-20, 5, 10, -2, 15, -6, 11, -8, -2, 4, -15], [-2, 4])
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [1, 2, 11, 3, 5, -8, 6, -2, -6, 6, 1], [-2, 1])
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [-7, -15, -20, 10, 5, -15, -20, 0, -10], [-7, 5])
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, -7, 0], [-1, 1])
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [1, 2, -16, 10, 3, 6, -8, 5, -2, -6, 6, -4, 1], [-2, 1])
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [0, 0, 2, -1, 2, 1, 8, -2, 0, -7, 2, 2, 0, 0, 0, -7, -7, -7], [-1, 1])
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [3, 2, 6, -8, -7, -4, 7, 1, -4, -5, -4, 3, -10, -8], [-4, 1])
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [-20, 5, 10, -5, 16, -4, 15, 11, -8, -2, 1, 1, -20], [-2, 1])
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [0, 2, -1, -1, 1, 8, -2, -95, 0, -7, 2, 2, 0, 0, 0, -7, 0, 8, 1], [-1, 1])
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [0, 0, -1, 2, 1, 2, -2, 0, 0, 2, 0, 2, 2, 4], [-1, 1])
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [0, -7, 0, -1, 2, 1, 2, -2, 0, 2, 0, 2], [-1, 1])
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [0, 5, 6, 7, -9, 10, -15, 6, 20, 20], [-9, 5])
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [1, 2, 10, 7, 3, 5, -8, 6, -2, -6, 6], [-2, 1])
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [3, -95, 6, -8, -7, -10, 1, -3, -5, -4, 3, -10, -8, -8], [-3, 1])
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [2, 2, 4, 6, -8, -10, 1, -3], [-3, 1])
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [4, 5, -10, -3, -5, -5], [-3, 4])
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [2, 4, -8, -10, 1, -3, -4, 3, -8, -3, -3, -3], [-3, 1])
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, 2, 0, 0, -7, 0, 8], [-1, 1])
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [3, 2, 6, -8, -10, 1, -3, -5, 3, 6, 3, 3, 6], [-3, 1])
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [5, 6, -3, -2, 7, 11, -9, 2, -4, 10, -15, 6, 20, 20, 6, 6], [-2, 2])
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [-20, 5, 10, -5, 15, 11, -8, -2, 4, -15, -20, 10], [-2, 4])
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [-20, 5, 10, -4, -4, 16, 15, 11, -8, -2, -15, 15], [-2, 5])
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [9, -20, 5, 10, -5, 15, -6, 11, 1, 11, -8, -2, 4, -15], [-2, 1])
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [2, -11, 4, 6, -8, -10, 1, 8], [-8, 1])
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [2, -1, 2, 1, -2, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [5, 10, -4, -4, 15, 11, -2, 11, -15], [-2, 5])
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [-2, -4, -6, 0, -4, -10, -10, 0, -1, -10, -10, 0], [-1, nil])
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [0, -1, 5, -3, 7, -9, 10, -15, -16, 2, 0], [-1, 2])
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [2, 4, 6, -10, 1, -3, 9, 85, 1], [-3, 1])
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 6, 3, 3, 3], [-3, 1])
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [0, 2, -1, -1, 2, 1, 8, -2, -95, 0, -7, 2, 2, 0, 0, 0, -7, 0, 8, 2], [-1, 1])
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [-20, 5, 10, -5, 16, -4, 15, 12, -8, -2, -15], [-2, 5])
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [0, 0, -1, 1, -2, 0, 0, 2, 0, -5, 85, 2], [-1, 1])
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [2, 2, 4, 6, -8, 3, 1, -3, 15, 3, 3, 0, 3, 4], [-3, 1])
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [2, -1, 2, 1, -2, 0, -4, 0, 2, 0, 0], [-1, 1])
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [0, 5, 6, 7, 7, -9, 10, -15, 6, 20, 20], [-9, 5])
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [1, 3, -5, 7, 9, 3, -8, -7, -9, 5], [-5, 1])
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [0, 2, -1, -1, 2, 0, 0, 2, -3], [-1, 2])
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [-1, -1, 2, 1, -2, -1, 0, 0, 2, 0, 0], [-1, 1])
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [0, -3, 7, 10, -15, -16, 2], [-3, 2])
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [0, 5, -3, -9, 10, -15, 20], [-3, 5])
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [-20, 5, 10, -5, 16, -4, 15, 12, -8, -2, -15, -5], [-2, 5])
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [3, -95, 6, -8, -7, -10, 1, -3, -5, -4, 3, -10, -8, -6, -8], [-3, 1])
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [0, -2, -1, 5, -3, 7, 10, -15, -1], [-1, 5])
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [2, -8, -1, 2, 0, 0, 2, -1, -1, -1], [-1, 2])
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [-2, -4, -6, 16, -4, -10, 0, -1, -4, -1], [-1, 16])
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [3, 2, 6, -8, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [-20, 5, -5, -4, 11, -8, -2, -15, -20], [-2, 5])
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [1, 9, 2, 10, 10, 3, -10, -8, 5, -2, -6, 6, -4, 1], [-2, 1])
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [-10, -15, -20, -9, 4, 10, 0, 10, 10], [-9, 4])
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [1, 2, 10, 3, 5, -8, 6, -2, -20, -6, 6], [-2, 1])
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [0, 2, -1, 2, 1, -2, 0, 0, 8, 2, 0], [-1, 1])
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [2, -11, 4, -8, -10, 1, 8], [-8, 1])
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [-20, 5, 10, -5, 16, -4, 15, 12, -8, -2, -15, -5, 10], [-2, 5])
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [0, 5, -3, 7, 10, -15, -16, 2, -16], [-3, 2])
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [2, -1, -1, 2, 1, -2, 0, 0, 2, 0, 0, -2], [-1, 1])
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [1, 2, 3, 5, 6, 7, -2, -3, -6, -6], [-2, 1])
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [2, 6, -10, 1, -3, -5, -3], [-3, 1])
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [-9, -10, -15, -20, 4, 0], [-9, 4])
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [3, 16, 2, 4, 6, -8, -10, 1, -3, -5, 3, 3, 3, 4, -8], [-3, 1])
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [3, 2, 6, -8, 1, -3, -5, -4, 3, -10, -4], [-3, 1])
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [3, 2, 4, 6, -8, -10, 0, -3, -5, 3, 3], [-3, 2])
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [2, -1, -1, 2, 1, -2, 0, 2, 0, 0, 0, 0], [-1, 1])
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [-10, -15, -20, 10, 5, 0, 0, -20, 4, -10], [-10, 4])
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [0, -1, 2, -1, -1, 2, 1, -2, -1, 0, 8, 2], [-1, 1])
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [-1, -10, -16, -20, 4, 0], [-1, 4])
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [-20, 5, 10, -4, -4, 16, 15, 11, -8, -2, 15], [-2, 5])
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [0, 0, -1, 85, 1, 2, -3, 0, 0, 2], [-1, 1])
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [1, -5, 7, 9, -8, -7, -9, 5, -9, 1], [-5, 1])
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [-6, 0, 2, 2, 2, -2, 0, 0, 2], [-2, 2])
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [2, 5, 6, -10, 1, -9, -3, -5, 1, -10, -10], [-3, 1])
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [2, 7, 1, 3, -5, 7, 9, -7, -7, -9, -4, 5], [-4, 1])
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [-20, 5, 10, -5, 16, -4, 15, 12, -8, -2, -15, -15], [-2, 5])
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [0, -2, -1, 11, 5, -3, 7, 10, -15, -1], [-1, 5])
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [-15, -20, 10, 5, -20, -19, 0], [-15, 5])
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [0, 0, -4, -1, 2, 1, 2, -2, 0, 0, 2], [-1, 1])
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [-15, 85, 0, 0, -1, 2, 1, 2, -1, 0, 0, 2], [-1, 1])
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [0, -1, 4, -3, 7, -9, 20, -3], [-1, 4])
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [1, -11, 4, 6, -8, -10, 1, 8], [-8, 1])
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [1, 2, 10, 10, 3, 5, -8, 5, -2, -6, 6, -4, 1], [-2, 1])
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [2, 2, 4, -8, -10, 1], [-8, 1])
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [0, 2, 0, -1, -1, 2, 1, 8, -2, -95, 0, -7, 2, 2, 0, 0, 0, 0, -7, 0, 8, -1, 8], [-1, 1])
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [-1, -1, 2, 1, -2, -1, 0, 2, 0, 0], [-1, 1])
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [3, 2, 4, 6, 2, 7, -10, 1, -3, -5, 3, 3], [-3, 1])
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [0, -1, -1, 1, 8, 0, -7, 2, 2, 0, 7, 0, -7, -7, -7], [-1, 1])
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [7, 1, 7, -20, 7, 9, -6, -9, 5, -8], [-6, 1])
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [3, 2, -9, -8, -7, -10, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [2, 6, 1, 6, 2, -9, -6, -3, -5, -5, -9, -6], [-3, 1])
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [2, 4, 6, -11, 4, 1, 3, -5, 4, -3, 6], [-3, 1])
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [0, 5, 6, -3, 7, -9, -4, 10, -15, 6, 20, 20, -3], [-3, 5])
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [0, 3, 0, -1, 2, 1, 2, -2, 0, 0, 2, 0, 2, 2, 4, 0, 2], [-1, 1])
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [0, 2, -1, -1, 2, 0, 0, 1, -3], [-1, 1])
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [1, 2, 10, 3, -8, 6, -2, -6, 6, 1], [-2, 1])
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [-20, 5, -5, -4, 15, 11, -8, -2, -15, -20, -20, 5], [-2, 5])
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [2, 4, 1, 6, -8, -8, -9, -6, -3, -5], [-3, 1])
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [2, 4, 6, -10, -2, -3], [-2, 2])
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [1, 2, 10, 10, 3, 5, -8, 5, -2, -6, 6, -4], [-2, 1])
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [9, -20, 5, 10, -5, 15, -6, 11, 1, 11, -8, -2, 4, -15, -15], [-2, 1])
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [-20, 5, 10, -5, 16, -4, 15, -8, -8, -2, -15, -5], [-2, 5])
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [3, 2, 4, 6, -8, 1, 6, -3, -5, 3, -8], [-3, 1])
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [2, 2, 4, 6, -8, 3, -10, -3, 15, 3, 3, 0, 3, 4, 4], [-3, 2])
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [0, -1, 5, -3, 7, -9, 10, -15, -16, 2, -16], [-1, 2])
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [2, -20, 5, -6, 15, 6, 11, 3, 1, -3, -5, 6], [-3, 1])
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [3, 2, 4, 6, -8, -10, 1, -3, -5, 3, 3, 0, 3, 2], [-3, 1])
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [0, -2, 0, -1, 5, -3, 7, -2], [-1, 5])
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [-2, -4, -6, -4, -10, 0, -1, -4], [-1, nil])
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [-1, -4, -6, 16, -4, -10, 0, -1, 0], [-1, 16])
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [2, 2, 6, -8, 3, 0, -3, 15, 3, 3, 0, 3, 4], [-3, 2])
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [3, 0, 2, 3, 6, -8, 1, 6, -3, -5, 3, -8], [-3, 1])
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [20, -20, 5, -20, 0], [-20, 5])
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [0, -1, 5, -3, -9, 10, -15], [-1, 5])
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [1, 9, 2, 10, 10, 3, 5, -8, 7, -2, -6, 6, -4, 0, 1, -2], [-2, 1])
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [2, 7, 1, 3, -5, 9, -8, -7, -9, -4, 5], [-4, 1])
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [-2, -4, -6, -4, -10, -8, 0, -1, -6, -8], [-1, nil])
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [20, -6, 16, -4, -10, 0, -1, 16, -4, -1], [-1, 16])
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [0, 0, -1, 2, 1, 2, -2, -1, 0, 2, 1], [-1, 1])
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [0, 5, -3, 7, -9, 10, -15, 7, 20], [-3, 5])
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [0, 2, -1, -1, 2, 0, 6, 2], [-1, 2])
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [2, 11, 6, -10, 1, -3, -5, 10, 1], [-3, 1])
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [20, 7, 5, 0], [nil, 5])
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [0, 3, -1, -1, 2, 0, 0, 2], [-1, 2])
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [0, 5, 6, 7, 7, -9, 10, -15, -8, 6, 20, 20, -15], [-8, 5])
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [-1, 2, -1, 2, -4, 0, 2], [-1, 2])
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [0, 2, -1, -1, 2, 1, 8, -2, -95, 15, 0, -7, 2, 2, 0, 0, 0, -7, 0, 7, 8, -2], [-1, 1])
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [-2, -3, -6, 16, -4, -10, 0, -1, -4], [-1, 16])
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [2, 4, -8, -8, -10, -2, 1, -3, 6, -2], [-2, 1])
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [0, 5, 7, -9, 10, -15, 4, 7, 20], [-9, 4])
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [3, 2, 4, 6, 2, 7, -10, 1, -3, -5, 3, -8], [-3, 1])
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [2, 4, 6, -10, 1, -3, 5, -5, 2], [-3, 1])
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [0, 0, -1, 2, 1, 2, -2, 0, 3, 8, 2], [-1, 1])
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [2, 4, 6, -8, -7, -10, 1, -3, -5, -4, -8, -3, -3], [-3, 1])
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [-2, -4, -4, -10, -8, 0, -1, -6], [-1, nil])
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [1, 2, 3, -3, 5, -8, 6, -2, 16, 6, 1], [-2, 1])
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [0, -4, 0, -1, -1, 2, -2, -16, 0, 2, 0, -4], [-1, 2])
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [0, 2, -1, -1, 2, 1, -2, 0, 0, 8, 2, 0, 2], [-1, 1])
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [0, 2, -1, 2, -2, 0, 0, 8, 2, 0, 2], [-1, 2])
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [-20, -20, 0, -5, -20, 15, 11, -2, -15, -20, -20, -20], [-2, 11])
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [0, -1, 2, -1, -1, 2, 1, -2, -1, 0, 8, 2, 1, 0], [-1, 1])
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [0, 0, -1, 9, 1, 2, -2, 0, 3, 8, 2], [-1, 1])
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [3, 2, 6, -8, -8, -7, 1, -3, -5, -4, 3, -10, -8], [-3, 1])
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [0, 2, -1, -1, 2, 1, 8, -2, 0, -7, -1, 2, 2, 0, 0, 0, -7, 0], [-1, 1])
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [-20, 0, -5, -2, 5, 15, 11, -2, -15, -20], [-2, 5])
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [-2, -4, -6, -4, -10, -8, 0, -1, -8, -8], [-1, nil])
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [2, 2, 4, 6, -8, -10, 1, -3, 6], [-3, 1])
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [1, 5, -5, -4, 15, 11, -8, -2, -15, -20, 1], [-2, 1])
    puts "ok 997 HEP_OK_TOKEN"
    check(998, [-2, -4, -6, -4, -10, -8, 0, -1, -8, -8, -8], [-1, nil])
    puts "ok 998 HEP_OK_TOKEN"
    check(999, [0, -1, -1, 1, -4, 8, -2, 0, -7, 2, 2, 0, 7, 0, 0, -7, -7, 1, -7, 0], [-1, 1])
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, [4, 1, 6, -8, -9, -6, -3, -5], [-3, 1])
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, [0, 2, -1, 2, -2, 0, 0, 8, 2, 0, 2, 0], [-1, 2])
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, [1, 2, 3, 5, -1, 7, -2, -4, -6], [-1, 1])
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, [1, 5, -5, -4, 15, 11, -8, 10, -2, -15, -20, -15], [-2, 1])
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, [-20, 5, 10, -5, 15, 11, -8, -2, 4, 85, -15], [-2, 4])
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, [-20, 5, 10, -6, 15, 11, -8, -2, 4, -15, -20, 5], [-2, 4])
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, [0, -4, 0, -1, -1, 2, -2, -16, 0, 2, 0, -4, -4], [-1, 2])
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, [0, 0, -1, -95, 1, 2, -2, 0, 3, 8, 2], [-1, 1])
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, [-20, 5, 10, -5, -4, 15, 11, -8, -5, -15], [-4, 5])
    puts "ok 1008 HEP_OK_TOKEN"
  end
end
