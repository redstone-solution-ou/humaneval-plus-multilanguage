require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = get_positive(numbers)
    assert(same_list?(got, expected), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def same_list?(got, expected)
    got.is_a?(Array) &&
      got.length == expected.length &&
      got.zip(expected).all? { |g, e| same_number?(g, e) }
  end

  def same_number?(got, expected)
    return false unless got.is_a?(Integer) || got.is_a?(Float)
    return true if got == expected

    expected.is_a?(Float) && (got - expected).abs <= 1e-06 + 1e-7 * expected.abs
  end

  def test_0000
    check(0, [-1, -2, 4, 5, 6], [4, 5, 6])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [5, 3, -5, 2, 3, 3, 9, 0, 123, 1, -10], [5, 3, 2, 3, 3, 9, 123, 1])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [-1, -2], [])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [], [])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [0, 1, -1, 2, -2, 3, -3, 4, -4], [1, 2, 3, 4])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1, -1, 2, -2, 3, -3, 4, -4, 0], [1, 2, 3, 4])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [1, 2, 3, 4], [1, 2, 3, 4])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [0, 0, 0], [])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [-1, -2, -3, -4], [])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [-5, -4, -1, 0, 1, 4, 5], [1, 4, 5])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [7, 8, 10, 11, 12, 15, 17, -1], [7, 8, 10, 11, 12, 15, 17])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [5, 9, -3, -6, 2, 3, 8, 1, 0], [5, 9, 2, 3, 8, 1])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [-2, -4, -6, 0, 2, 4, 6], [2, 4, 6])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [10, -10, 15, -15, 20, -20, 25, -25], [10, 15, 20, 25])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [10, -10, 15, -3, 20, -20, 25, -25], [10, 15, 20, 25])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [-1, -1, -3, -4, -1], [])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [1, 0, 0], [1])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [-2, -1, -1, -3, -4, -1], [])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [-5, -4, -1, 0, 1, 4], [1, 4])
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [0, -1, 2, -2, 3, -3, 4, -4, -2], [2, 3, 4])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [-5, -4, -1, 0, 1, 4, 1], [1, 4, 1])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [0, 1, 1, 2, -2, 3, -3, 4, -4], [1, 1, 2, 3, 4])
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [10, -10, 15, -3, 20, -20, 25, -25, -20], [10, 15, 20, 25])
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [5, 9, -3, -6, 2, 3, 8, 1, 1], [5, 9, 2, 3, 8, 1, 1])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [0, 0], [])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [-5, -4, -1, 1, 4], [1, 4])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [-5, 8, -1, 0, 1, 4], [8, 1, 4])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [1, 2, 4, 4], [1, 2, 4, 4])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [-1, -3, -1], [])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [-5, 0], [])
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [7, 8, 11, 12, 15, 17, -1], [7, 8, 11, 12, 15, 17])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [10, 15, -3, 20, -20, 8, -25], [10, 15, 20, 8])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [1, 17, 2, 2, 4, 4], [1, 17, 2, 2, 4, 4])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [-5, -4, -1, 9, 0, 1, -10, 5], [9, 1, 5])
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [0, -5, -4, -1, 5, 0, 4, 1], [5, 4, 1])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [-1, -3, -2, -1], [])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [-1, -3, -2, -1, -1], [])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [5, 9, -4, -6, 2, 8, 1, 1], [5, 9, 2, 8, 1, 1])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [-1, -1, -3, -4, -2, -1], [])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [0, -5, -4, -1, 5, 0, 4, 1, 4, 0], [5, 4, 1, 4])
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [-2, -1, -1, -3, -4, -1, -1], [])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [-1, 8, -3, -15, -1, -1], [8])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [-2, -1, -1, -3, 10, -1], [10])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [10, -10, 15, -3, 20, -20, 25, -20], [10, 15, 20, 25])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [5, 9, -6, 2, 3, 8, 0], [5, 9, 2, 3, 8])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [-2, -1, -1, -3, -4, -1, -3, -1], [])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [0], [])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [-5, -4, 0, 1, 4], [1, 4])
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [-5, 8, -1, 0, 4, -5], [8, 4])
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [7, 8, 11, 12, 15, 17, -1, 11], [7, 8, 11, 12, 15, 17, 11])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [-2, -1, -1, -3, 6, 9, -4, -1], [6, 9])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [10, -10, 15, -3, 20, -20, 25, -20, -10], [10, 15, 20, 25])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [1, -1, 2, -2, 3, 4, -4, 0], [1, 2, 3, 4])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [10, -10, 3, -3, 20, -20, 25, -20, -10, 3], [10, 3, 20, 25, 3])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [-5, 8, -1, 0, 1, 4, -1], [8, 1, 4])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [-1, -1, -3, -4, -1, -1, -1, -1], [])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [10, -10, 15, -3, 20, -20, 25, -20, -20, 15], [10, 15, 20, 25, 15])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [1, -1, 2, 3, 4, -4, 0], [1, 2, 3, 4])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [1, -1, 2, 3, 4, -4, 0, 4], [1, 2, 3, 4, 4])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [5, 9, -3, -6, 2, 3, 10, 1], [5, 9, 2, 3, 10, 1])
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [1, -1, 2, -2, -3, 4, -4, 0], [1, 2, 4])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [-20, -5, -4, -1, 0, 1, 4], [1, 4])
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [5, -3, -6, 2, 3, 10, 1, 5], [5, 2, 3, 10, 1, 5])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [10, 15, -3, 20, -20, 8, -25, 20], [10, 15, 20, 8, 20])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [1, -1, 2, -2, -3, 4, -4, 0, 1], [1, 2, 4, 1])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [3, -3, 20, -20, 25, -20, -10, 5, 3], [3, 20, 25, 5, 3])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [10, -10, 15, -3, 20, -20, 25, -20, -5], [10, 15, 20, 25])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [10, -10, 15, -3, 20, -20, 19, 25, -20, -5, 15], [10, 15, 20, 19, 25, 15])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [10, -10, 10, 3, -3, 20, -20, 25, -20, -10, 3], [10, 10, 3, 20, 25, 3])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [-2, -1, -1, -3, -1], [])
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [1, -1, 2, -2, -3, 4, -4, 0, 4], [1, 2, 4, 4])
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [10, 10, -10, 15, -15, 20, -20, 25, -25, 25], [10, 10, 15, 20, 25, 25])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [-5, 8, 1, -1, 0, 1, 4, -1], [8, 1, 1, 4])
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [0, -5, -4, -1, 5, 0, -10, 1], [5, 1])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [-1, -1, -1, -3, -4, -1, -1, -1, -1], [])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [5, 9, -3, -6, 2, 3, 8, 1, -4, 2], [5, 9, 2, 3, 8, 1, 2])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, -1, 2, -2, -3, 4, -4, 0, 4, -3], [1, 2, 4, 4])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [-3, 20, -20, 25, -20, -10, 5, 3], [20, 25, 5, 3])
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [1, -1, 2, -2, -3, 4, -4, 0, 0], [1, 2, 4])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [9, -2, -1, -1, -3, 6, 9, -4, -1], [9, 6, 9])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [-5, -4, -1, 0, 1, 5, 4, 5, 4], [1, 5, 4, 5, 4])
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [-2, -1, -1, -3, -4, -2, -1], [])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [1, -1, 1, -2, 3, -3, 4, -5, -4, 0], [1, 1, 3, 4])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [-2, -1, -1, -3, -4], [])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [-5, -4, -1, 1, 1, 4], [1, 1, 4])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [10, -10, 15, -3, 20, -20, 26, -20, -10], [10, 15, 20, 26])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, -1, 2, 4, 4, -4, 0, 4], [1, 2, 4, 4, 4])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [-1, -3, -2, -1, 0, -1], [])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [1, -1, 2, -2, -3, 4, -4, -1, 4], [1, 2, 4, 4])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [0, -5, -4, -1, 5, 0, -10, 1, -10], [5, 1])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [1, -1, 2, -2, -3, 4, -4, 0, 0, 0], [1, 2, 4])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [-5, -4, -1, 0, 1, 6, 1], [1, 6, 1])
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [1, -1, 1, 3, -3, 4, -5, -4, 0], [1, 1, 3, 4])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [-4, -4, -1, 0, 1, 5, 6, 1, 1, -1], [1, 5, 6, 1, 1])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [1, -1, 2, -2, -3, 4, -4, 0, -1], [1, 2, 4])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [5, 7, 8, 11, 12, 15, 17, -1], [5, 7, 8, 11, 12, 15, 17])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-2, -1, -1, -4, -1], [])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [5, 5, 9, -3, -6, 2, 3, 8, 1, 1], [5, 5, 9, 2, 3, 8, 1, 1])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [1, -1, 3, 4, -4, 0, 4], [1, 3, 4, 4])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-4, -5, -4, -1, 0, 1, 4, 5], [1, 4, 5])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [-1, 8, -3, -15, -1], [8])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [-5, 8, -1, 0, 4], [8, 4])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [5, 9, -3, -6, 2, 3], [5, 9, 2, 3])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [0, -1, -2, -3, -4, -5], [])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [1, 2, -4, -5, 0, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [-1, -2, -3, -4, 5, 0, 6, 7, -9, 10], [5, 6, 7, 10])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [-5, -4, -3, -2, -1], [])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 1, 1, 1, 1, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [-1], [])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [0, -1], [])
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [0.5, 0, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5], [0.5, 2.5, 5, 7.7, 9.9])
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6], [])
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [5], [5])
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [0, -1, -3, -4, -5], [])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [1, 2, -4, -5, 0, 6, 7, 2, -9, 10], [1, 2, 6, 7, 2, 10])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 2, -4, -5, 0, 6, 7, -9, 10, 10], [1, 2, 6, 7, 10, 10])
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [0.5, -4, 2.5, 5, -2.2, -8, -7, -10.5, 9.9, -10.5], [0.5, 2.5, 5, 9.9])
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 2, -4, -5, 0, 6, -9, 10, 6], [1, 2, 6, 10, 6])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [1, 2, -4, -5, 0, 0, 6, 7, -9, 10, 10], [1, 2, 6, 7, 10, 10])
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [-1, -2, -3, -4, 6, 0, 6, 7, -9, 10], [6, 6, 7, 10])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [-5, -1], [])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [-1, -7, -1, -1], [])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [-1, -2, -3, 5, -5, 6, 7, -9, 10], [5, 6, 7, 10])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 1], [1, 1])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10], [6, 6, 7, 10])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 7], [6, 6, 7, 10, 7])
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [-1, -2, -5, -3, 2, -4, 6, 0, 6, 7, -9, 10], [2, 6, 6, 7, 10])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [-2, -3, -4, 6, 0, 6, 7, -9, 10, -3], [6, 6, 7, 10])
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [-1, 2, -9, -4, -4, 7, -100, 1, 0], [2, 7, 1])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [-1, -2, -5, -3, -3, -4, 6, 0, 6, 7, -9, 8, 10], [6, 6, 7, 8, 10])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [1, 2, -1, -5, 0, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [0, -9], [])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [-9], [])
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, 2, 3, -4, -5, 0, 6, 7, -9, 10], [1, 2, 3, 6, 7, 10])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [0.5, -4, 2.5, 5, -2.2, -8, -4, -7, -10.5, 9.9, -10.5], [0.5, 2.5, 5, 9.9])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [6, -5, -4, -3, -2, -1, -5, -1], [6])
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [-8, -8], [])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [-2, 10, -4, 6, 0, 6, 7, -9, 10, -3], [10, 6, 6, 7, 10])
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, 1, 2, -1, -5, 0, 6, 7, -9, 10], [1, 1, 2, 6, 7, 10])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [6, -5, -4, -1, -3, -2, -1, -5, -1], [6])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, -9], [6, 6, 7, 10, 5])
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [8, -7, -1, -1], [8])
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [-2, -3, -4, 6, 0, 6, 7, -9, 10, -3, -9], [6, 6, 7, 10])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [1, 1, 1, -8, 1, 1, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [0, -5, -1, -3, -4, -5], [])
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -3, -2.25], [])
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1], [1])
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6, 0], [])
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [1, 1, 1, 1, 1, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 2, 2, 2, 1, 2])
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9], [6, 6, 7, 10, 5, 10])
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [1, 2, 3, -4, -5, 0, 6, -9, -5, 10], [1, 2, 3, 6, 10])
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5], [6, 6, 7, 10, 5])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 2])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1, 2, -4, -5, 0, 6, 7, -9, 10, 9], [1, 2, 6, 7, 10, 9])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [-5, -4, -3, 5, -1], [5])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [-9, -9], [])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [0, -1, -3, -4, -5, -4], [])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [1, 2, -4, 1, -5, 0, 0, 6, 7, -9, 10, 10], [1, 2, 1, 6, 7, 10, 10])
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [6, -5, -4, 8, -3, -2, -1, -5, -1], [6, 8])
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [1, 2, -4, -5, 0, 0, 6, 7, -9, 10, 10, 6], [1, 2, 6, 7, 10, 10, 6])
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [-1, -2, -5, -3, -4, 6, -3, 0, 6, 7, -9, 10, 5], [6, 6, 7, 10, 5])
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [-1, -2, -3, -4, 5, 0, 6, 7, -9], [5, 6, 7])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [-9, -9, -9], [])
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [-1, -2, -4, 5, 0, 5, 7, -9], [5, 5, 7])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [1, 2, -4, -5, 0, 6, -9, 10, -4], [1, 2, 6, 10])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [6, -5, -4, 8, -8, -2, -1, -5, -1], [6, 8])
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [1, 2, -4, -5, 0, 7, -9, 10, -4], [1, 2, 7, 10])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [1, 2, -4, -5, 0, 1, 6, 7, -9, 10], [1, 2, 1, 6, 7, 10])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [-2, 10, -4, 6, 0, 6, 7, -9, 10, -3, -4], [10, 6, 6, 7, 10])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [0.5, -4, 2.5, 5, -2.2, -8, -4, -7, 9.9, -11.18889279027017, -10.5], [0.5, 2.5, 5, 9.9])
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [-8, -8, -8], [])
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6, 0, 0], [])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [-1, 2, -9, -4, -4, 7, -100, 1, 0, 2], [2, 7, 1, 2])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [1, 2, -1, -5, 0, 6, 7, 10], [1, 2, 6, 7, 10])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, 0, -1], [1])
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [-1, -5, -5, -3, -4, 6, 0, 6, 7, -9, 10, 7], [6, 6, 7, 10, 7])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [1, 1, 2, -1, -5, 11, 6, 7, -9, 10], [1, 1, 2, 11, 6, 7, 10])
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1], [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, 2, -4, -5, -5, 6, -9, 10, 6], [1, 2, 6, 10, 6])
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 2, -4, -5, 0, 1, 2, 6, 7, -9, 10], [1, 2, 1, 2, 6, 7, 10])
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [6, -5, -4, 8, -3, 6, -2, -1, -5, -1], [6, 8, 6])
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [0.5, -4, 2.5, 5, -2.2, -8, -4, -7, 9.9, -11.18889279027017, -10.5, 2.5], [0.5, 2.5, 5, 9.9, 2.5])
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [1, 1, 1], [1, 1, 1])
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [1, 2, -2, -5, 0, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [-1, -2, -5, -3, 8, -4, 6, 0, 11, -6, -9, 10, 7, 7], [8, 6, 11, 10, 7, 7])
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [1, 2, -4, -5, 0, 1, 2, 6, 7, -9, 10, -5], [1, 2, 1, 2, 6, 7, 10])
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [1, 1, 1, 1, 1, 2, 2, 2, 2, -8, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2])
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, 2, 1, 1], [1, 2, 1, 1])
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [1, 1, 2, -1, 9, -5, 0, 6, -100, -9, 10], [1, 1, 2, 9, 6, 10])
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [-1, -2, -3, 5, 10, -5, 6, 7, -9, 7], [5, 10, 6, 7, 7])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [6, -5, 8, -3, 6, -2, -1, -4, -1], [6, 8, 6])
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [2, -4, -5, 0, 1, 2, 6, 7, -9, 10], [2, 1, 2, 6, 7, 10])
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [0, -1, -3, -4, -5, -3], [])
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [1, 2, -4, -5, 0, 0, 6, 7, -9, 10, 10, 2], [1, 2, 6, 7, 10, 10, 2])
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [-1, -7, -1], [])
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [11, 2, -4, -5, 0, 1, 2, 6, 7, -9, 10], [11, 2, 1, 2, 6, 7, 10])
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [-1, -100, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10], [6, 6, 7, 10])
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 2, -3, -5, 0, 6, 7, 2, -9, 10], [1, 2, 6, 7, 2, 10])
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [-1, -5, -5, -3, -4, 6, 6, 5, 7, -9, 10, 7], [6, 6, 5, 7, 10, 7])
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [-1, -2, -3, 0, -4, 6, 6, 7, -9, 10], [6, 6, 7, 10])
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [1, 2, -4, -5, 0, 6, -9, -2, 10, 6, -9, 10], [1, 2, 6, 10, 6, 10])
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [-8], [])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [-8, -7], [])
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [11, -1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9], [11, 6, 6, 7, 10, 5, 10])
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [1, 2, 3, -4, -5, 0, 6, -9, -5, 10, -9], [1, 2, 3, 6, 10])
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [7, 1], [7, 1])
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [-1, -3, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9], [6, 6, 7, 10, 5, 10])
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [6, -5, -4, 8, -3, 6, -1, -1, -5, -1], [6, 8, 6])
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9, -1], [6, 6, 7, 10, 5, 10])
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [-5, 5], [5])
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [-1, -2, -4, 6, 0, 6, 7, -9, 10, 0], [6, 6, 7, 10])
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [-2, -3, -4, 6, 0, 6, -5, 7, -9, 10, -3, -9], [6, 6, 7, 10])
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [1, 1, 1, -8, 1, 1, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2])
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 2])
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [11, 1, 1, -8, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2], [11, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2])
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [8, -1, -7, -1, -1], [8])
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [1, 2, -4, -5, 0, 6, -9, 11, 6], [1, 2, 6, 11, 6])
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [10, 2, -4, -5, 0, 2, 2, 6, 7, -9, 10], [10, 2, 2, 2, 6, 7, 10])
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 2, -4, -3, -5, 0, 0, 6, 7, -9, 10, 10, 1], [1, 2, 6, 7, 10, 10, 1])
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [1, 2, -100, -1, -5, 0, 6, 7, 10], [1, 2, 6, 7, 10])
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [-5, -2, -3, -4, -5], [])
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [1, 2, -1, -2, -5, 0, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [-1, -2, -5, -9, -3, -3, -4, 6, 0, 6, 7, -9, 8, 10], [6, 6, 7, 8, 10])
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [-3, 0.5, -4, 2.5, 5, -2.2, -8, -4, -7, -10.5, 9.9, -10.5], [0.5, 2.5, 5, 9.9])
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [11, 1, 2, -4, -5, 0, 1, 2, 6, 7, -9, 10], [11, 1, 2, 1, 2, 6, 7, 10])
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [0.5, -4, 2.5, 5, -8, -4, -7, 9.9, -11.18889279027017, -10.5, 2.5], [0.5, 2.5, 5, 9.9, 2.5])
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, 2, -3, -5, 0, 7, 6, 7, 2, -9, 10], [1, 2, 7, 6, 7, 2, 10])
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [6, -5, -4, -6, -3, 6, -1, -1, -5, -1], [6, 6])
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [0, -1.25, -0.75, -2.25, -1, -2, -3, -4, -5, -6, 0], [])
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [1, 2, -100, -1, -5, 0, 6, 7, 2], [1, 2, 6, 7, 2])
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [1, 2, -4, -5, 0, 2, 6, 7, -9, 7], [1, 2, 2, 6, 7, 7])
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [6, -5, -4, 8, -3, 6, -1, -5, -1], [6, 8, 6])
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [2, 1, 1, 1], [2, 1, 1, 1])
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [-1, -2, -5, -3, -4, -1, 6, 0, 6, 7, -9, 10, 5], [6, 6, 7, 10, 5])
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, 1, 1, 0, 1], [1, 1, 1, 1])
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [-1, -2, -5, -3, -3, -3, 2, -4, 6, 0, 6, 7, -9, 8, 10], [2, 6, 6, 7, 8, 10])
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [10, 1, 0, -1, -1, 0], [10, 1])
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [1, 2, -4, -5, 0, 3, 6, 7, 2, -9, 10], [1, 2, 3, 6, 7, 2, 10])
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [-2, 10, -4, 6, 0, 6, 7, -9, 10, -3, -4, -4], [10, 6, 6, 7, 10])
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [-1, -2, -3, 5, 10, -5, 7, -9, 7], [5, 10, 7, 7])
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [1, 2, -4, -5, 0, 6, -9, 10, 6, -4], [1, 2, 6, 10, 6])
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [1, 1, 0], [1, 1])
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [1, 2, -4, -5, 0, 3, 6, 7, 2, -9, 10, 2], [1, 2, 3, 6, 7, 2, 10, 2])
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [6, 8, -3, 6, -2, -1, 6, -4, -1, 8], [6, 8, 6, 6, 8])
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, 2, -4, -5, 0, 6, 7, -9, 10, 1, 0], [1, 2, 6, 7, 10, 1])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [-1, -5, -5, -3, -4, 6, 6, 7, -9, 10, 7], [6, 6, 7, 10, 7])
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [1, -2, 1, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2], [1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2])
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -3, -2.25, 0], [])
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [1, -100, -1, -5, 0, 6, 7, 2], [1, 6, 7, 2])
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [0.5, -4, 2.5, 5, -11.18889279027017, -8, -4, -7, 9.9, -11.18889279027017, -10.5], [0.5, 2.5, 5, 9.9])
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -4, -5, -3, -2.25, 0], [])
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6, 0, 0, -2.25], [])
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [-2, -3, -4, 6, 0, 6, -5, 7, -9, 10, -3, -9, 6], [6, 6, 7, 10, 6])
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [6, -5, -4, -3, -2, -1, -5], [6])
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [1, 3, -1, -2, -5, 0, 6, 7, -9, 10, 6], [1, 3, 6, 7, 10, 6])
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [-1, -2, -5, -3, -4, 6, 0, 6, 7, 0, -9, 10, 5, -5], [6, 6, 7, 10, 5])
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [6, -5, -8, -4, 8, -8, -2, -1, -5, -7], [6, 8])
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 2, -3, -1, -5, -1, 6, 7, 2, -9, 10], [1, 2, 6, 7, 2, 10])
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [0.5, 0, 2.5, 5, -2.2, -8, -0.75, 7.7, 9.9, -10.5], [0.5, 2.5, 5, 7.7, 9.9])
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [11, -3, -9, -9], [11])
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [11, -3, -9, -8, -9], [11])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [-1, -2, -3, 0, -4, 6, 6, -8, 7, -9, 10, -2], [6, 6, 7, 10])
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [6, -5, 8, -3, 6, -2, -1, -4, -1, -1], [6, 8, 6])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 2, 3, -5, 0, 6, 7, -9, 10], [1, 2, 3, 6, 7, 10])
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [1, 2, -2, -5, 0, 6, 7, -9, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [-1, -2, -5, -4, -7, -3, 0, 6, 7, -9, 10, 5], [6, 7, 10, 5])
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [1, 1, 1, 1, 1, 2, 2, 2, 3, 1, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 3, 1, 2, 2])
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [9, -8, -7], [9])
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [10, 2, -4, -5, 0, 2, 2, 6, 6, -9, 10, -5], [10, 2, 2, 2, 6, 6, 10])
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [8, 0], [8])
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [0.5, 0, 2.5, -3.144306649398891, 5, -2.2, -8, -0.75, 7.7, 9.9, -10.5], [0.5, 2.5, 5, 7.7, 9.9])
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [6, -5, -4, 8, -3, -100, 6, -1, -1, -5, -1], [6, 8, 6])
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [7, -5, -4, -3, -2, -1, -5], [7])
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [-1, -3, -5, -3, -4, 6, 0, 6, 7, -9, -100, 10, 5, 10, -9], [6, 6, 7, 10, 5, 10])
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [1, 2, -4, -5, 0, 3, 6, 7, 2, 10, 2], [1, 2, 3, 6, 7, 2, 10, 2])
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [-1, -2, -5, -3, -4, -1, 6, 11, 0, 6, 7, -9, 10, 5, 10], [6, 11, 6, 7, 10, 5, 10])
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [-1, -2, -5, -3, 2, -4, 6, -9, 6, 7, -9], [2, 6, 6, 7])
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [-2, 1], [1])
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [6, -5, -4, -1, -3, -4, -1, -5, -1], [6])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [-2, -3, -4, 6, 0, 7, -9, 10, -3], [6, 7, 10])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [1, 2, -4, -5, 0, 0, 6, 7, -9, 10, 6], [1, 2, 6, 7, 10, 6])
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [-100, -101, 1, 1, 1], [1, 1, 1])
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [-1, -100, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 6], [6, 6, 7, 10, 6])
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [1, 2, -2, -5, 0, 6, 7, -9, -9, 10, 7], [1, 2, 6, 7, 10, 7])
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [9, -8, -8], [9])
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [-1, -2, -5, -4, -7, -3, 0, 6, 7, -9, 10, 6, -4], [6, 7, 10, 6])
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [6, 8, 7], [6, 8, 7])
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, 2, -7, -4, -4, -5, 0, 6, -9, 10, 6, -4], [1, 2, 6, 10, 6])
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [-5, -5, -3, 5, -1], [5])
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [-1, -2, -5, -4, -7, -3, 0, 6, 7, -9, 10, 5, -4], [6, 7, 10, 5])
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [-2, 10, -4, 1, 0, 6, 7, -9, 10, -3], [10, 1, 6, 7, 10])
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [11, 2, -4, -5, 0, 1, 2, 6, 7, -9, 10, 2], [11, 2, 1, 2, 6, 7, 10, 2])
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 0, 5, -9], [6, 6, 7, 10, 5])
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [1, 2, -4, -3, -5, 0, 0, 6, 7, -9, 10, 10, 1, 10], [1, 2, 6, 7, 10, 10, 1, 10])
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [-1, -2, -5, -4, 6, 0, 6, 7, -9, 10, 5, -7, -9], [6, 6, 7, 10, 5])
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [1, 2, -4, -5, 1, 2, 7, -9, 10], [1, 2, 1, 2, 7, 10])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [1, 2, -100, -1, -5, 0, 6, 2, 7, 2], [1, 2, 6, 2, 7, 2])
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 2, -1, -5, 0, 6, 7, -9, 11], [1, 2, 6, 7, 11])
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [-3, 0.5, -4, 2.5, 5, -2.2, -8, -4, -7, -10.5, 9.9, -10.5, -4], [0.5, 2.5, 5, 9.9])
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [1, 3, -1, -2, -5, 0, 6, 7, -9, 10, 6, 3], [1, 3, 6, 7, 10, 6, 3])
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [1, 9], [1, 9])
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [-5, -2, -3, -5], [])
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [1, 2, -1, -5, 0, 6, 10], [1, 2, 6, 10])
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [-5, -2, -3, -4, -5, -5], [])
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [1, 2, -4, -5, 0, 6, -9, 10, -4, -4], [1, 2, 6, 10])
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [0, 7.7, -1.5, -0.75, -2.25, -1, -2, -4, -5, -3, -2.25, 0, -0.75], [7.7])
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [11, -1, -2, -5, -3, -4, 6, 0, 6, 7, -3, 6, 10, 5, 10, -9], [11, 6, 6, 7, 6, 10, 5, 10])
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [1, -9, 2, 3, -4, -5, 0, 6, -9, -5, 10, -9], [1, 2, 3, 6, 10])
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [2, 3, 0, -5, 0, 6, -9], [2, 3, 6])
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [-1, -2, -5, -3, 8, -4, 6, 0, 11, -6, -9, 10, 7, 7, 10], [8, 6, 11, 10, 7, 7, 10])
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [0.5, 0, 2.5, 5, -2.2, -8, -0.75, 7.7, 9.9, -10.5, 5], [0.5, 2.5, 5, 7.7, 9.9, 5])
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [-100, -101, 1, 1, 1, 1], [1, 1, 1, 1])
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [-8, -7, -7], [])
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [-5, -2, -3, -4, -5, -3], [])
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9, -1, 10], [6, 6, 7, 10, 5, 10, 10])
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [8, -4, -101, -7, -1, -1], [8])
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [10, 2, -4, -5, 0, 2, 6, 7, -9, 10], [10, 2, 2, 6, 7, 10])
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [11, 2, -4, -5, 0, 1, 2, 6, 7, -9, 11, 2], [11, 2, 1, 2, 6, 7, 11, 2])
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [1, -1, -1, -5, 0, 6, 7, 1, 10, -5], [1, 6, 7, 1, 10])
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [-4, -2, -2, -1], [])
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [-5, -4, -3, 5], [5])
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [1, 3, -1, -2, -5, 0, 0, 6, 7, -9, 10, 6, 6, -9], [1, 3, 6, 7, 10, 6, 6])
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [-1, -5, -5, -3, -4, 6, 6, 5, 7, -9, 10, 7, -4], [6, 6, 5, 7, 10, 7])
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [8, -6, 0, 8], [8, 8])
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [-100, -101, 1, 1, 1, 1, -101], [1, 1, 1, 1])
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [0, 1, 2, -4, -3, -5, 0, 0, 6, 7, -10, 10, 10, 1, 10, 6, 6], [1, 2, 6, 7, 10, 10, 1, 10, 6, 6])
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [2, 1, 1, 2, 1, 1], [2, 1, 1, 2, 1, 1])
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [1, 3, -1, -2, -5, 0, 6, 7, 10, 6, 6, -9, -5], [1, 3, 6, 7, 10, 6, 6])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [-2, -3, -3, -5, -2], [])
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [-1, -2, -5, -3, -4, 6, 6, 7, -9, 10, 5, 10, -9], [6, 6, 7, 10, 5, 10])
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [1, 2, 3, -4, -2, 0, -3, 6, -9, -5, 10], [1, 2, 3, 6, 10])
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [1, 2, -4, 10, 0, -3, 0, 6, 7, -9, 10, 10], [1, 2, 10, 6, 7, 10, 10])
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [0, -1.25, -1.5, -0.75, -2.25, -2, -3, -4, -5, -6], [])
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [6, 1, -4, 8, -3, 6, -1, -5, -1], [6, 1, 8, 6])
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [10, -5, 0, 2, 2, 6, 7, -9, 10], [10, 2, 2, 6, 7, 10])
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [-1, -2, -5, -3, -4, 6, 0, 6, -100, 7, 0, -9, 10, 5, -5, -1], [6, 6, 7, 10, 5])
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [6, -5, 11, -1, -3, -4, -1, -5, -1], [6, 11])
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [-1, -2, -5, -3, 6, 6, 7, -9, 6, 5, 10, -9], [6, 6, 7, 6, 5, 10])
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [1, 2, -4, -5, 0, 6, 7, 10, 9, 6], [1, 2, 6, 7, 10, 9, 6])
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [-1, -4, 6, 0, 6, 7, -9, 10, 0], [6, 6, 7, 10])
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [-1, -2, -3, -4, 6, 0, 6, 7, -9, 10, 6], [6, 6, 7, 10, 6])
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [8, -1, -2, -1], [8])
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [-1, -7], [])
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [1, -100, -1, -2, -5, 0, -5, 6, 7, 2], [1, 6, 7, 2])
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [-8, -1, -3, -4, -5, -3], [])
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [-1, 3, -5, -3, -4, 6, 6, 7, -9, 10, 5, 10, -9], [3, 6, 6, 7, 10, 5, 10])
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [-5, -5, -3, -4, 6, 6, 5, 7, -9, 10, 7, -4, -1], [6, 6, 5, 7, 10, 7])
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [-1, -2, -3, 5, -5, 7, -9, 10], [5, 7, 10])
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [-2, 10, -4, 6, 0, 6, 7, -9, 10, -3, -4, -4, -9], [10, 6, 6, 7, 10])
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [-1, -5, -5, -3, -4, 6, 6, 8, -9, -5, 10, 7], [6, 6, 8, 10, 7])
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [1, 3, -1, -2, -5, 0, 8, 6, 7, -9, 10, 6, 3], [1, 3, 8, 6, 7, 10, 6, 3])
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [2, 2, -4, -3, -5, -100, 0, 0, 6, 7, -9, 10, 10, 1], [2, 2, 6, 7, 10, 10, 1])
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [1, 1, 1, 1, 9, 1, 2, 2, 2, 2, 1, 2], [1, 1, 1, 1, 9, 1, 2, 2, 2, 2, 1, 2])
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [2, 1, 0, 1, 1], [2, 1, 1, 1])
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [-2, -3, -10, -4, 6, 0, 6, -5, -9, 10, -3, -9, -2], [6, 6, 10])
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [5, -1, -2, -5, -4, 6, 0, 6, 7, -9, 10, 5, -7, -9], [5, 6, 6, 7, 10, 5])
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [1, 2, -3, -5, 0, 6, 7, 2, -9, 10, 10], [1, 2, 6, 7, 2, 10, 10])
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [1, 2, -4, -5, 0, -4, 6, 7, 2, -9, 10], [1, 2, 6, 7, 2, 10])
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [1, 1, 1, 1, 2, 2, 2, 1, 2], [1, 1, 1, 1, 2, 2, 2, 1, 2])
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [-5, -4, 8, -3, 6, -2, -1, -5, -1], [8, 6])
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [-1, -2, -5, -3, -4, 6, 6, 7, -9, 10, 5, 10, -9, -2, 10, -9], [6, 6, 7, 10, 5, 10, 10])
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [0, -1.25, -1.5, -2.25, -2, -3, -5, -6], [])
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 3, -1, -2, -5, 0, 6, 7, -9, 10, 10, 6, 3], [1, 3, 6, 7, 10, 10, 6, 3])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [2, -10, -7, 1, 1], [2, 1, 1])
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, -2, 5], [6, 6, 7, 5])
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [-1, -5, -5, -3, -4, 6, 6, 6, 5, 7, -9, 10, 7, -4], [6, 6, 6, 5, 7, 10, 7])
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [1, 2, -4, -5, -5, 0, 0, 6, -9, 10, 10], [1, 2, 6, 10, 10])
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [-2, -3, -4, 6, 0, 6, 7, -9, 10], [6, 6, 7, 10])
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [10, 2, -4, -4, -5, 0, 2, 2, 6, 7, -9, 10, 0], [10, 2, 2, 2, 6, 7, 10])
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [0, 1, 0, 0, 1], [1, 1])
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [1, 2, -4, 1, -5, 0, 0, 6, 7, 9, -9, 10, 10], [1, 2, 1, 6, 7, 9, 10, 10])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [1, 2, 2, -4, 1, -5, 0, 0, 6, 7, 9, -9, 10, 10], [1, 2, 2, 1, 6, 7, 9, 10, 10])
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [1, 5, 3, -1, -2, -5, 0, 6, 7, 10, 6, 6, -9, -5], [1, 5, 3, 6, 7, 10, 6, 6])
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [1, 2, -1, -5, 0, 6, 7, -9, 11, 0], [1, 2, 6, 7, 11])
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [6, 8, -5, 6, -2, -1, 6, -4, -1, 8], [6, 8, 6, 6, 8])
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, 1, 1, -8, 1, 2, 2, 2, 2, 2, 2, -100, 2], [1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2])
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [1, 7, 3, -4, -5, 0, 6, -9, -5, 10, -9], [1, 7, 3, 6, 10])
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 2, -4, -3, -5, 0, 0, 6, 7, -9, 10, 10, 1, 7], [1, 2, 6, 7, 10, 10, 1, 7])
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [-1, -2, -5, 0, -9, -3, -3, -4, 6, 0, 6, 7, -9, 8, 10], [6, 6, 7, 8, 10])
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [1, 2, -4, -5, 0, 6, -9, 10, -4, -4, -4], [1, 2, 6, 10])
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [1, 2, 10, 1, -5, 0, 0, 6, 10, 9, -9, 10, 10, 0], [1, 2, 10, 1, 6, 10, 9, 10, 10])
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -2, 5], [6, 6, 7, 5])
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [-1, -2, -3, 6, 5, 10, -5, 6, 7, -9, 7], [6, 5, 10, 6, 7, 7])
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [-5, -4, -3, 5, -5], [5])
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [1, 2, -101, -1, -5, 0, 6, 7, -9, 11], [1, 2, 6, 7, 11])
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [-1, -3, -5, -3, -4, 6, 0, 6, 7, -9, 9, 10, 10, -9], [6, 6, 7, 9, 10, 10])
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [-5, -3, 5, -1], [5])
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [-1.25, -0.75, -2.25, -1, -2, -3, -4, -5, -6, 0], [])
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [6, 8, -5, -4, 8, -3, -100, 6, -1, -1, -5, -1], [6, 8, 8, 6])
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [1, 2, -4, -5, 0, 6, -9, -1, 11, 6], [1, 2, 6, 11, 6])
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [-7, -1, -1], [])
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [-8, -1, -3, -5, -3], [])
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [-5, -3, -5], [])
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [6, -5, 11, -1, -3, -4, -1, -5, -1, 11], [6, 11, 11])
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [-7, -1], [])
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [-7, -8, -6], [])
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [6, -5, 11, -1, -3, -1, -5, -1, 11], [6, 11, 11])
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [8, -1, 0], [8])
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [1, -1, -1, -5, 0, 6, 7, 1, 10, -5, -1], [1, 6, 7, 1, 10])
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [-3, 0.5, -4, 2.5, 5, -2.2, 0.3470794389448922, -8, -4, -7, -10.5, 9.9, -10.5], [0.5, 2.5, 5, 0.3470794389448922, 9.9])
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6, -0.75, -0.75], [])
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [2, 9, -10, -7, 1, 1], [2, 9, 1, 1])
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [1, 2, -3, -5, 0, 6, 7, 2, -9, 10, 10, -5], [1, 2, 6, 7, 2, 10, 10])
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [6, 8, -5, 6, -2, -1, 6, -4, -1, 8, -1], [6, 8, 6, 6, 8])
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [7, -4, -3, -2, -1], [7])
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [6, -5, -4, -100, -2, -1, -5, -1], [6])
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [1, 2, -4, -5, 6, -9, 10, 6], [1, 2, 6, 10, 6])
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [1, 2, -100, 1, -5, 0, 0, 6, 7, 9, -9, 10, 10], [1, 2, 1, 6, 7, 9, 10, 10])
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 2, -4, -5, 6, -9, 10, 6, -4, -9], [1, 2, 6, 10, 6])
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [6, -5, 11, -1, -3, -4, -1, -5, -1, 6], [6, 11, 6])
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [-2, 2], [2])
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [-1, -2, -3, -4, 6, 0, 6, 7, -9, 10, 5, -9], [6, 6, 7, 10, 5])
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 2, -3, -5, 0, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [6, -5, -4, 8, -3, -2, -1, -5, -1, -1, -2], [6, 8])
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [1, 2, -1, -5, 0, 6, 10, 2], [1, 2, 6, 10, 2])
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [-3, 0.5, -4, 2.5, 5, -2.2, -8, -4, -7, -10.5, 9.9, -10.5, 2.5], [0.5, 2.5, 5, 9.9, 2.5])
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [5, -1, -2, -5, -4, 6, 0, 6, -8, -9, 10, 5, -7, -9], [5, 6, 6, 10, 5])
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [6, -4, -3, -2, -1, -5, -1], [6])
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [1, -100, -5, 0, 6, 7, 2], [1, 6, 7, 2])
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [-5, -1, -3, -4, -5], [])
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [-1, -2, -3, 5, -5, 2, 7, -9, 10, 10, 10], [5, 2, 7, 10, 10, 10])
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [8, -1, -2, -1, -1], [8])
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [-1, -2, -3, 0, -4, 6, 6, 7, -7, -9, 10, 6], [6, 6, 7, 10, 6])
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [-1, -2, -5, -3, -4, 6, -3, -5, 0, 6, 7, -9, 10, 5], [6, 6, 7, 10, 5])
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [11, -1, -2, -5, -3, -4, 6, 6, 0, 6, 7, -9, 10, 5, 10, -9], [11, 6, 6, 6, 7, 10, 5, 10])
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [1, 6, 2, -7, -4, -4, -5, 0, 6, -9, 10, 6, -4], [1, 6, 2, 6, 10, 6])
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [1, 6, -5, -4, 8, -3, -100, 6, -1, -1, -5, -1], [1, 6, 8, 6])
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [-1, -2, -5, -3, -4, -1, 6, 0, 6, 7, -8, 10, 5], [6, 6, 7, 10, 5])
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [1, 1, 1, -8, 1, 1, 11, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 11, 2, 2, 2, 2, 2, 2])
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [8, -1, -2, -2, -1], [8])
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [1, 6, 2, -7, -4, -4, 0, 6, -9, 10, 6, -4], [1, 6, 2, 6, 10, 6])
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [8, 6, 8, 7], [8, 6, 8, 7])
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [6, 8, 7, 6, 6], [6, 8, 7, 6, 6])
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [-2, 10, 6, 0, 6, 7, -9, 10, -3, -4, -4, -1], [10, 6, 6, 7, 10])
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [0.5, -4, 2.5, 5, -8, -4, -7, -11.18889279027017, -10.5, 2.5], [0.5, 2.5, 5, 2.5])
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1, 2, -100, -1, -6, -5, 0, 6, 7, 2], [1, 2, 6, 7, 2])
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [1, 2, -3, -1, -101, -1, 6, 7, 2, -9, 10], [1, 2, 6, 7, 2, 10])
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [3, 1, 3, -1, -2, -5, 0, 0, 6, 7, -9, 10, 6, 6, -9], [3, 1, 3, 6, 7, 10, 6, 6])
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [-1, -2, -3, -4, 0, 6, 7, -9, 10, -3], [6, 7, 10])
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, 2, -3, -5, 0, 7, 6, 7, 10, -9, 10], [1, 2, 7, 6, 7, 10, 10])
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [1, -4, 8, -3, 6, -1, -5, -1], [1, 8, 6])
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [0, -9, 0], [])
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [-7, 5], [5])
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [0.5, -4, 2.5, 5, -2.2, -8, -4, -7, 9.9, -11.18889279027017, -10.5, 2.5, 9.9], [0.5, 2.5, 5, 9.9, 2.5, 9.9])
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [-101, -9, -9, -9, -9], [])
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [1, 2, -2, -5, 6, 7, -9, -9, 10, 7], [1, 2, 6, 7, 10, 7])
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [1, 2, -4, -5, 0, 6, 7, -1, -9, 10, 10], [1, 2, 6, 7, 10, 10])
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [-7, -1, -3, -4, -5], [])
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [5, -1, -2, -5, -100, 6, 0, 6, -8, -9, 10, 5, -7, -9], [5, 6, 6, 10, 5])
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [-1, -2, -3, 0, 6, 6, 7, -9, 10], [6, 6, 7, 10])
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [1, -100, -5, 6, 7, 2, -100], [1, 6, 7, 2])
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, -10], [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2])
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [1, 2, 1, 2, 1], [1, 2, 1, 2, 1])
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [0, -1.25, -1.6712853697787629, -0.75, -2.25, -1, -2, -4, -9, -5, -3, -2.25, 0], [])
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [1, 2, 1, 2, -7, 1], [1, 2, 1, 2, 1])
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [6, -5, -4, 8, -3, -100, 6, -1, -1, -5, -1, -4], [6, 8, 6])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [-100, 1], [1])
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [1, 1, 1, -5, 1, 1, 2, 2, 2, 2, 2, 1], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1])
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [6, 8, -5, -10, -2, -1, 6, -4, -1, 8], [6, 8, 6, 8])
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 2, 2, -4, 1, -5, 0, 0, 3, 6, 7, 9, -9, 10, 10], [1, 2, 2, 1, 3, 6, 7, 9, 10, 10])
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [1, 2, -4, -5, 0, 6, -9, 10, 6, 10], [1, 2, 6, 10, 6, 10])
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [-1, -2, -5, -3, -4, 6, 7, 7, -9, 10, 5, 10, -9], [6, 7, 7, 10, 5, 10])
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [11, -1, -2, -5, -3, -4, 5, 6, 0, 6, 7, -9, -9, 5, 10, -9], [11, 5, 6, 6, 7, 5, 10])
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [-8, -4, -3, 5, 0], [5])
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [-1, -2, -3, 5, -5, 7, -9, 10, -3], [5, 7, 10])
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [2, 1, 7, 1], [2, 1, 7, 1])
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [1, 1, 1, 1, 1, 2, 2, 2, 3, 1, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 3, 1, 2, 2, 2])
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [-1, -2, -3, 0, -4, 6, 7, -7, -9, 10, 6], [6, 7, 10, 6])
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1, 1], [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1, 1])
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [1, 1, 1, 1, 1, 2, 2, 2, 4, 1, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 4, 1, 2, 2, 2])
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [-1, -2, -5, -3, -4, 0, 6, 7, -9, 10, 0, 5, -9], [6, 7, 10, 5])
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [-1, 0, -7, -1, -1], [])
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [1, 2, -4, -5, 0, 7, -100, -9, 10, -4], [1, 2, 7, 10])
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [-101, 1, 1, 1, 1, -101], [1, 1, 1, 1])
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [0, -1, -2, -3, -4, -5, -3], [])
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [-6, 0, 8], [8])
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [-8, -7, -4], [])
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [6, -5, -4, 8, 8, -2, -100, 6, -100, -1, -1, -5, -1, 8, -100], [6, 8, 8, 6, 8])
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [-1, -5, -5, -3, -4, 6, 0, 7, -9, 10, 7, -3, -9], [6, 7, 10, 7])
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [3, -1, -2, -5, 0, 6, -5, 7, -9, 10, 10, 6, 3], [3, 6, 7, 10, 10, 6, 3])
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [0, -1.25, -1.5, -2.25, -2, -3, -5, -6, -3], [])
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [1, 2, -4, -5, 8, 6, 7, 7, -9, 10, 1, 0, 6], [1, 2, 8, 6, 7, 7, 10, 1, 6])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [1, 2, -1, 3, -5, 0, 6, 7, -9, 11, 0], [1, 2, 3, 6, 7, 11])
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [3, 1, 3, -1, -5, 0, 0, 6, 7, -9, 10, 6, 6, -9], [3, 1, 3, 6, 7, 10, 6, 6])
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [-1, 2, -9, -4, -1, 7, -100, 1, 0, 2], [2, 7, 1, 2])
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [-2, 10, -4, 6, 0, 6, -7, 7, -9, 10, -3, -4, 1, 0], [10, 6, 6, 7, 10, 1])
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [6, 8, -5, -10, -2, -1, 6, -4, -1, 8, -1], [6, 8, 6, 8])
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [0, -1.25, -1.5, -2.25, -2, 2, -5, -6, -3], [2])
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [1, 6, -7, -100, -4, -4, -4, 0, 6, -9, 10, 6, -4], [1, 6, 6, 10, 6])
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [-1, -2, -5, -2, -4, 6, 6, 1, 7, -9, 10, 5, 10, -9], [6, 6, 1, 7, 10, 5, 10])
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [-7, -5], [])
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [8, -1, -2, 1, -2, -1], [8, 1])
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [0, 7.7, -1.5, 7, -0.75, -2.25, -1, -2, -4, -5, -3, -2.25, 0, -0.75], [7.7, 7])
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [1, 9, -3, 2, -4, -5, 0, -100, -9, 10, -4], [1, 9, 2, 10])
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [1, -1, -1, -5, 0, 6, 7, 1, 10, -5, -1, -1], [1, 6, 7, 1, 10])
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [-1, -2, -3, -4, 0, 6, 7, -9, 10, -3, 0], [6, 7, 10])
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [-3, 0.5, -4, 2.5, 5, -2.2, 0.3470794389448922, -8, -4, -7, 9.9, -10.5], [0.5, 2.5, 5, 0.3470794389448922, 9.9])
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [1, 2, 2], [1, 2, 2])
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [7, 2, -4, -5, 0, 6, 7, -9, 10, 1, 0, 2, 0], [7, 2, 6, 7, 10, 1, 2])
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [-1, 2, -9, -4, -1, 7, -100, 1, 0, 2, -9, -4], [2, 7, 1, 2])
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [1, 2, -4, -5, 0, 0, 6, 7, -9, 10, 10, 3], [1, 2, 6, 7, 10, 10, 3])
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [0, -1.25, -1.5, -2, -3, -5, -6], [])
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [1, 2, -4, -5, -3, 0, 6, -9, 10, -4, -4], [1, 2, 6, 10])
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [-1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9, -4], [6, 6, 7, 10, 5, 10])
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [1, 3, -1, -2, -5, 8, 6, 7, -9, 10, 6, 3, 10], [1, 3, 8, 6, 7, 10, 6, 3, 10])
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [1, 6, -7, -9, -100, -4, -4, -4, 0, 6, -9, 10, 6, -4, 0], [1, 6, 6, 10, 6])
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [1, 2, -4, -5, 0, -4, 6, 7, 2, 10], [1, 2, 6, 7, 2, 10])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [-8, 9, -8, -7], [9])
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [-5, 6, 5], [6, 5])
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [-1, -5, -5, -3, -4, 6, 0, 6, 7, 10, 7], [6, 6, 7, 10, 7])
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [7, 5, 4], [7, 5, 4])
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [3, -1, -2, -5, 0, 6, -5, 7, -9, 10, 0, 6, 3], [3, 6, 7, 10, 6, 3])
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [8, -6, 0, 8, -6], [8, 8])
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [6, 8, -5, 6, -2, -1, 6, -4, -1, 8, -5], [6, 8, 6, 6, 8])
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [1, 2, -4, 1, -5, 0, 0, 6, 7, 9, -9, 10, 10, 10], [1, 2, 1, 6, 7, 9, 10, 10, 10])
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [-1, -2, -2, -5, -3, 2, -4, 6, -9, 6, 7, -9], [2, 6, 6, 7])
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [-2, -3, -4, -5, -3], [])
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [0.5, -4, 2.5, 5, -2.2, -8, -7, 9.9, -11.18889279027017, -10.5], [0.5, 2.5, 5, 9.9])
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [6, -9, -4, 8, -2, 6, -1, -5, -1, 6], [6, 8, 6, 6])
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [-7, -10, -1, -1], [])
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [8, 6, 7], [8, 6, 7])
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [0, -1.5, -2.25, -2, 2, -5, -6, -3, -2.25], [2])
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [8, -1, -2, -1, -1, -2, -1], [8])
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [10, -4, -5, 0, 2, 6, 7, -9, 10], [10, 2, 6, 7, 10])
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [-8, -3, -5, -3], [])
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 2, -4, -5, 8, 6, 7, 7, -9, 10, 1, 0, 6, 1], [1, 2, 8, 6, 7, 7, 10, 1, 6, 1])
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [6, 10, -3, -5, 11, -1, -3, -4, -1, -5, -1, 11], [6, 10, 11, 11])
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, -1, 1, 1, 1], [1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1, 1])
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, -3, 2, -4, -3, -5, 0, 0, 6, 7, -9, 10, 10, 1, 10, -3], [1, 2, 6, 7, 10, 10, 1, 10])
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [1, 2, -4, -4, 1, -5, 0, 0, 6, 7, -9, 10, 10], [1, 2, 1, 6, 7, 10, 10])
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [6, 8, 6, -2, -1, 6, -4, -1, 8, -5], [6, 8, 6, 6, 8])
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [1, -100, -5, 2, 6, 7, 2, -100], [1, 2, 6, 7, 2])
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [10, 2, -4, -5, 0, 6, 2, 2, 6, 6, -9, 10, -5, 2], [10, 2, 6, 2, 2, 6, 6, 10, 2])
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [2, -10, -7, 1, 1, 1], [2, 1, 1, 1])
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [-2, -8], [])
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [-2, -3, -8], [])
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, 2, -1, 9, -5, 0, 6, -100, -9, 10], [1, 2, 9, 6, 10])
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, -10, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 2])
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [-3, -5], [])
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [-1, 2, -9, -4, -1, 7, -100, 1, 0, 2, -9, -4, -4], [2, 7, 1, 2])
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [1, 1, 1, 1, 1, 1, 2, 3, 0, 2, 1, 2, -10], [1, 1, 1, 1, 1, 1, 2, 3, 2, 1, 2])
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 2, -2, -5, 0, 6, -1, 7, -9, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [11, 5, 4], [11, 5, 4])
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [-8, -1, -3, -5, -3, -8], [])
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-1, -2, 6, 5, 10, -5, 6, 7, -8, 7], [6, 5, 10, 6, 7, 7])
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [1, 2, -2, -5, 0, 6, 7, 4, -9, 10], [1, 2, 6, 7, 4, 10])
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [0, -1.25, -0.75, -2.25, -1, -2, -3, -4, -5, -6, 0, -2.25], [])
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [-1, -2, -5, -3, 6, 6, 7, -9, -1, 5, 10, -9], [6, 6, 7, 5, 10])
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [6, 1, -4, 8, -3, 7, 6, -1, -5, -1], [6, 1, 8, 7, 6])
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [0, 1, 2, -4, -3, -5, 0, 0, 6, 7, -10, 10, 10, 1, 10, 6], [1, 2, 6, 7, 10, 10, 1, 10, 6])
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [-1, -2, -3, 0, 6, 6, 7, -9, 10, -4], [6, 6, 7, 10])
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [0, 1, 0, 0, 1, 1], [1, 1, 1])
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [-1, -5, -5, -3, -4, 6, 0, 6, 7, 10, 7, -5, 0], [6, 6, 7, 10, 7])
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [-6, -5, -4, 8, 8, -2, -100, 6, -100, -1, -1, -5, -1, 8, -100, -4], [8, 8, 6, 8])
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [-1, -2, -3, -4, 5, 0, 6, 7, -9, 10, 10], [5, 6, 7, 10, 10])
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [0.5, 0, 2.5, 5, -2.2, -8, -0.75, 7.7, 9.9, -10.5, 5, -8], [0.5, 2.5, 5, 7.7, 9.9, 5])
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [8, -1, -2, -1, -1, -2, -1, -1], [8])
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [-6, -5, -4, 8, 8, -2, -100, 6, -100, -1, -1, -5, -1, 8, -100, -4, -2], [8, 8, 6, 8])
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [-1, -2, -5, -2, -4, 6, 6, 7, -9, 10, 5, 10, -9, -2, 10, -9], [6, 6, 7, 10, 5, 10, 10])
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, -100, -5, 0, 6, 7], [1, 6, 7])
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [2, 1, -10, 0, 1, 1], [2, 1, 1, 1])
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [-1, -2, -5, -3, 0, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9, -1, 10, 6], [6, 6, 7, 10, 5, 10, 10, 6])
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [-7, -1, -1, 11, -1], [11])
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 2, -100, -1, -5, 0, 6, 7], [1, 2, 6, 7])
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [10, 2, -4, -5, -2, 0, 6, 2, 2, 6, 6, -9, 10, -5, 2], [10, 2, 6, 2, 2, 6, 6, 10, 2])
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [7, 2, -4, -3, -5, -2, 0, 0, 6, 7, -9, 10, 10, 1, 10], [7, 2, 6, 7, 10, 10, 1, 10])
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [2, -4, 1, -5, -1, 0, 0, 6, 7, 9, -9, 10, 10, 10], [2, 1, 6, 7, 9, 10, 10, 10])
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [6, -5, -1, -4, -100, -2, -1, -5, -1], [6])
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [-1, -3, -4, 6, 0, 6, 7, -9, 10, 6, -9], [6, 6, 7, 10, 6])
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [-1, -2, -3, -4, 0, 6, 7, -9, 10, 6], [6, 7, 10, 6])
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [-1, 2, -9, -4, -1, 7, -100, 1, 2, -9, -4], [2, 7, 1, 2])
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [1, 2, -3, -5, 0, 6, 6, 2, -9, 10, 10, -5], [1, 2, 6, 6, 2, 10, 10])
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [8, -1, -2, 6], [8, 6])
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [-1, -2, -3, 5, 0, -5, 7, -9, 7], [5, 7, 7])
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [10, -4, 6, 0, 6, 7, -9, 10, -3, -4, -4], [10, 6, 6, 7, 10])
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [-3, 0.5, -4, 2.5, -10.5, -3.144306649398891, 5, -2.2, 0.5, -8, -4, -7, 9.9, -10.5], [0.5, 2.5, 5, 0.5, 9.9])
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [1, 3, -1, -2, -5, 8, 6, 7, -9, 10, 6, 10], [1, 3, 8, 6, 7, 10, 6, 10])
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [-1, -4, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, -5, 0, 5, -9], [6, 6, 7, 10, 5])
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [8, -1], [8])
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [-1, -100, -2, -1, -3, -4, 6, 0, 6, 7, -9, -3, 10, 6], [6, 6, 7, 10, 6])
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [-1, -3, -5, -3, -8], [])
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [0, -1.25, -1.5, -0.75, 9.9, -2.25, -1, -2, -3, -4, -5, 7, 0], [9.9, 7])
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [2, -4, -5, 0, 2, 6, 7, -9, 7, 7], [2, 2, 6, 7, 7, 7])
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [1, 2, -4, -5, 9, 0, -4, 6, 7, 2, -9, 10], [1, 2, 9, 6, 7, 2, 10])
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [0, -1, -3, -4, -5, -4, -1], [])
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [-1, -2, -5, 11, -3, -4, 6, -3, -5, 0, 6, 7, -9, 10, 5], [11, 6, 6, 7, 10, 5])
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [-2.25, -4, 2.5, 5, -8, -4, -7, -11.18889279027017, -10.5, 2.5, -11.18889279027017], [2.5, 5, 2.5])
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [-2, -3, -5, -2], [])
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [-1, -2, -5, -9, -1, -3, -3, -4, 6, 0, 6, 7, -9, 8, 10], [6, 6, 7, 8, 10])
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [10, 1, 0, -1, -1], [10, 1])
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [-1, -2, -5, -3, 8, -5, 6, 0, 11, -6, -9, 10, 7, 7], [8, 6, 11, 10, 7, 7])
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [11, -1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 5, 10, -9, 0], [11, 6, 6, 7, 5, 10])
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [1, 1, 1, -8, -10, 2, 2, 2, 2, 2, 2, -100, 2, -8], [1, 1, 1, 2, 2, 2, 2, 2, 2, 2])
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [1, 1, 1, 1, 1, 2, 2, 1, 2, 1, 1], [1, 1, 1, 1, 1, 2, 2, 1, 2, 1, 1])
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [6, 8, -3, 6, -2, -1, 6, -4, -1, 8, 8], [6, 8, 6, 6, 8, 8])
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [-1, -5, -5, -3, -4, 6, 6, 6, 5, 7, -9, 10, 7, -4, 7], [6, 6, 6, 5, 7, 10, 7, 7])
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [-1, -2, -5, -4, -7, 5, -3, 0, 6, 7, -9, 10, 6, -4], [5, 6, 7, 10, 6])
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [1, 1, 1, 1, 1, 2, 2, 2, -7, 2, 1, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2])
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 2, -4, -5, 0, 6, 7, 2, -9], [1, 2, 6, 7, 2])
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [5, -1, -2, -5, -100, 6, 0, 6, 10, -9, 10, 5, -7, -9, 0], [5, 6, 6, 10, 10, 5])
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [1, 3, -1, -2, 7, 0, 6, 7, 6, 6, -9, -5], [1, 3, 7, 6, 7, 6, 6])
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [11, -1, -2, -5, -3, -4, 6, 0, 6, 7, -9, 10, 5, 10, -9, -9], [11, 6, 6, 7, 10, 5, 10])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [10, 2, -4, -5, -2, 5, 0, 6, 2, 2, 6, 6, -9, 10, -5, 2, -9], [10, 2, 5, 6, 2, 2, 6, 6, 10, 2])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [11, -1, -2, -5, -3, -4, 6, 0, 7, -2, 5, 10, -9, 0], [11, 6, 7, 5, 10])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, -100, -5, 6, 7, 2, -101, -100], [1, 6, 7, 2])
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [1, 1, 1, 0, 1, 0], [1, 1, 1, 1])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [0, 1, 0, 1, 1, 1], [1, 1, 1, 1])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [0, -100, -5, -8, 7, 2, -100], [7, 2])
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [-5, -4, -3, -2, -1, 0], [])
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6])
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [0, 1, 2, 0, 3, 4, 5, 0, 0, 6, 0, 7], [1, 2, 3, 4, 5, 6, 7])
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [1, 2, 3, 4, 5], [1, 2, 3, 4, 5])
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [-1, -2, -3, -4, -5], [])
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [0, 0, 0, 0, 0], [])
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [1.5, 2.7, -3.6, 0, 5], [1.5, 2.7, 5])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [1.2, 2.5, 3.7], [1.2, 2.5, 3.7])
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [-2, -1], [])
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [-2, 2, -1], [2])
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2])
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [-2, -1, -1], [])
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 2, -4, -5, 0, 7, -9, 10, 0], [1, 2, 7, 10])
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [1, 1, 1, 1, 1, 2, 2, 1, -3, -3, 2, 2], [1, 1, 1, 1, 1, 2, 2, 1, 2, 2])
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [-89.04346588476734, 9.9, 32.97170491287429, -2.25], [9.9, 32.97170491287429])
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [9.9, 33.195768044846155, -2.25], [9.9, 33.195768044846155])
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [0, -1, -1], [])
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [1, 1, 1, 1, 1, 2, -1, 1, -3, -3, 2, 2], [1, 1, 1, 1, 1, 2, 1, 2, 2])
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [0, -1.25, -1.5, -2.25, -1, -6, -4, -3, -4, -5, -6, -3], [])
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [-1, -1, -1], [])
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [98, 99], [98, 99])
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [-89.04346588476734, 32.97170491287429, -2.25], [32.97170491287429])
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [-5, -4, -3, -2, -1, -5], [])
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [7], [7])
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [9.9, 25.221353337136023, 33.195768044846155, -2.25], [9.9, 25.221353337136023, 33.195768044846155])
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [-2, 99, -1], [99])
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [0.5, 0, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5, 9.9], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [9.9, 0.5, -2.25], [9.9, 0.5])
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [1, 1, 1, -2, 1, 99, 2, 2, 2, 2, -3, 1, -3, 2, 2], [1, 1, 1, 1, 99, 2, 2, 2, 2, 1, 2, 2])
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [-89.04346588476734, -2.651030586877352, 33.195768044846155, 32.97170491287429, -2.25], [33.195768044846155, 32.97170491287429])
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [-1, -2, 0, -3, -4, -5], [])
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [9.9, 25.12472520208241, 33.195768044846155, -2.25], [9.9, 25.12472520208241, 33.195768044846155])
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 2, 1, 1, 1, 2, -1, 1, -3, 3, -3, 2, 2], [1, 2, 1, 1, 1, 2, 1, 3, 2, 2])
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [-1, -2, -4, 5, 0, 6, 7, -9, 9], [5, 6, 7, 9])
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [0, -1, -2, -3, -4, 9], [9])
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [-1, -2, -3, -4, 5, 0, 6, 7, -9, 10, -9], [5, 6, 7, 10])
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [9.9, 25.221353337136023, 33.195768044846155, -2.25, -2.25, -2.25], [9.9, 25.221353337136023, 33.195768044846155])
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [-5, 3, -2, -1, -5], [3])
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [-5, -3, -2, -1], [])
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [0, -1, -6, -3, -4, 9], [9])
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [0, -1, -5, -3, -4, 9], [9])
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [2, -1, -2], [2])
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [1, 1, 1, 1, 1, 2, 2, 2, -3, -3, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [-2, 99], [99])
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [0, -2, -3, -4, -5], [])
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [1, 2, -4, -5, 0, 7, -9, 10, 0, 1], [1, 2, 7, 10, 1])
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [9.9, -2.6958053769612267, 33.195768044846155, -2.25], [9.9, 33.195768044846155])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [2, -4, -5, 0, 7, -9, 10, 0], [2, 7, 10])
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [0, -1, -1, -1, 5, -1], [5])
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [33.195768044846155, -2.25], [33.195768044846155])
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [0, 1, 1, 0, 1, 1], [1, 1, 1, 1])
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 2, -4, -5, 0, 7, -9, 10, 0, 1, -5], [1, 2, 7, 10, 1])
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [-3, -1, -1, 0, 5, -1], [5])
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [-1, -2, -3, 6, -4, 5, 0, 6, 7, -9, 10], [6, 5, 6, 7, 10])
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [-1, -1], [])
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [0, 99, -1, 6, -3, -4, -5], [99, 6])
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [-2, 2, -1, -1], [2])
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [0, 6], [6])
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [1, -1, 0], [1])
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [0.5, 0, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [-5, -9, -4, -2, -1, -5], [])
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [1, -1, 0, 0], [1])
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2])
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [-5, 3, -2, -1, -5, 3], [3, 3])
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [98, 0, 99, -1, 6, -9, -5], [98, 99, 6])
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [0, -2, -3, 2, -5], [2])
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155, -2.25], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [-5, -5, -9, -4, -2, -1, -5], [])
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [0, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5, 7.7], [2.5, 5, 7.7, 9.9, 7.7])
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [9.9, -2.6958053769612267, 9.9], [9.9, 9.9])
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [9.9, 24.93175152910768, 33.195768044846155, -2.25], [9.9, 24.93175152910768, 33.195768044846155])
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [0, -1, 7, -2, -3, -4, -2, 9], [7, 9])
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [1, 2, -4, -5, 0, 7, -9, 10, 0, 2, 1], [1, 2, 7, 10, 2, 1])
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155, -2.25, 33.195768044846155], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155, 33.195768044846155])
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [9.9, -2.6958053769612267, 25.12472520208241, 9.9], [9.9, 25.12472520208241, 9.9])
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [-89.04346588476734, 32.97170491287429, -2.6958053769612267, 7.7], [32.97170491287429, 7.7])
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [-1, -2, -2, -3, 6, -4, 5, 0, 6, 7, -9, 10], [6, 5, 6, 7, 10])
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [-5, -9, -4, -2, -1, -5, -5], [])
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [9.9, 25.12472520208241, 33.195768044846155, -2.25, 33.195768044846155, 25.12472520208241, -2.25], [9.9, 25.12472520208241, 33.195768044846155, 33.195768044846155, 25.12472520208241])
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [9.9, 25.12472520208241, 33.195768044846155, -2.25, 9.9], [9.9, 25.12472520208241, 33.195768044846155, 9.9])
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1])
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [-1, 1, -3, -4, 5, 0, 6, 7, -9, 10], [1, 5, 6, 7, 10])
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [0, -1, -2, -9, -3, -6, -4, 9], [9])
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [-3, -1, -1], [])
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [-5, -9, -4, -2, -5], [])
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [7.878953248636265, 25.12472520208241, 33.195768044846155, -2.25, 33.195768044846155], [7.878953248636265, 25.12472520208241, 33.195768044846155, 33.195768044846155])
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [1, 2, -4, -5, 0, 7, -9, 10, 0, 3, 1, 0, -4], [1, 2, 7, 10, 3, 1])
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [1, -3, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [-3, -1, -1, -1], [])
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [0, -3, -8, -5], [])
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, 10, -5, -6], [10])
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [1, 2, -4, -5, 0, 7, -9, 10], [1, 2, 7, 10])
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155, -3.1836537136945844, -1.5], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [0.5, 0, -4, -13.662203687087855, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5, 9.9, -13.662203687087855], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [0, -3, -5], [])
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [24.93175152910768, 33.195768044846155, -2.25], [24.93175152910768, 33.195768044846155])
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [-4, 1], [1])
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [-3, -8, -5, -5], [])
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [-89.04346588476734, -2.25, -2.6958053769612267, 7.7], [7.7])
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [1, 2, -5, -5, 0, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [9.9, 25.221353337136023, 24.93175152910768, -3.1836537136945844, -3.1836537136945844, -0.75, -1.5], [9.9, 25.221353337136023, 24.93175152910768])
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [1, 2, -4, -5, 6, 7, -9, 10, 2, 1, 2], [1, 2, 6, 7, 10, 2, 1, 2])
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [1, 1, -6, 1, 1, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [-9, -5, -4, -3, -2, -1, -5], [])
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [5, -3, -5], [5])
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [0, 1, 1, 0, 0, 1], [1, 1, 1])
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 2, 1, 2])
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [99, 3, -2, -1, -5], [99, 3])
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [1, 1, 1, 6, 1, 1, 2, 1, 2, 2, 2], [1, 1, 1, 6, 1, 1, 2, 1, 2, 2, 2])
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [1, 1, 1, 1, 99, 2, 2, 2, -3, 2, 2], [1, 1, 1, 1, 99, 2, 2, 2, 2, 2])
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [0.5, 0, -4, 5, -2.6307909667819085, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9], [0.5, 5, 7.7, 9.9, 9.9])
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [0, -1.25, -1.5, -0.75, -2.25, -1, 3, -2, -3, 10, -5, -6], [3, 10])
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [1, 0, -1, -1], [1])
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [0, -1.25, -1.5, -2.25, -1, -6, -4, -3, -4, -5, -7, -3], [])
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [0, -2.651030586877352, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9, -2.2], [2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [0.5, 0, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9, 9.9], [0.5, 2.5, 5, 7.7, 9.9, 9.9, 9.9])
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [-4, 2, -4, 0, 7, -9, 10, 0], [2, 7, 10])
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [0, -2, -3, -4, -5, -3, -4], [])
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [0.5, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [-5, 3, -2, -1, -5, 4], [3, 4])
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [1, 2, 1, 1, 1, 1, 2, -1, 1, -3, 3, -3, 2, 2], [1, 2, 1, 1, 1, 1, 2, 1, 3, 2, 2])
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [-3, -1, 0, -1, 0, 5], [5])
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 1, 2])
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [-2.651030586877352, -4, 2.5, 5, -2.651030586877352, -8, 8.193677988449515, 7.7, 9.9, -10.5, 9.9, -2.2], [2.5, 5, 8.193677988449515, 7.7, 9.9, 9.9])
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [1, 2, -4, -5, 0, 7, -9, 10, 0, 98, 3, 1, 0, -4], [1, 2, 7, 10, 98, 3, 1])
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [1, 2, -4, -5, 0, 7, -9, -2, 10, 0, 98, 3, 1, 0, -4, 3], [1, 2, 7, 10, 98, 3, 1, 3])
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [0, -1, 0, 5, -1], [5])
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [9.9, -2.6958053769612267, 25.12472520208241, 0.5, -2.6958053769612267], [9.9, 25.12472520208241, 0.5])
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [-6, 0, -1.25, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6], [])
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [9.9, 25.221353337136023, 33.195768044846155, -2.25, -2.25, -2.25, 9.9], [9.9, 25.221353337136023, 33.195768044846155, 9.9])
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [1, 2, -4, 0, 7, -9, 10, 0, 2, 1], [1, 2, 7, 10, 2, 1])
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [0, -1, -1, 0, 0], [])
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, 1, 1, 1, 2, 2, 1, 2, 2, 2], [1, 1, 1, 1, 2, 2, 1, 2, 2, 2])
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [1, 1, 1, -2, 1, 2, -1, 1, -3, -3, 2, 1, 2, 1], [1, 1, 1, 1, 2, 1, 2, 1, 2, 1])
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [0, -3, -4, -5, -3, -4], [])
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [98, 0, 99, -1, 6, -9, -6], [98, 99, 6])
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [2, 3, -2, -1, -5, 4], [2, 3, 4])
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [1, 1, 1, 1, 99, 2, 2, 2, -3, 1, 2], [1, 1, 1, 1, 99, 2, 2, 2, 1, 2])
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [0, -1, 0, 5, -1, 0], [5])
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [9.9, -2.6958053769612267, 33.195768044846155, -1.9199320509072952], [9.9, 33.195768044846155])
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [9.9, 25.221353337136023, 24.93175152910768, -3.1836537136945844, -3.1836537136945844, -0.42322814636615796], [9.9, 25.221353337136023, 24.93175152910768])
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [9.9, 25.221353337136023, 24.93175152910768, -0.42322814636615796, 33.195768044846155, -2.6307909667819085, -2.25], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [2, -4, -5, 0, 7, -9, 10, 0, 1, -5, 1, 7], [2, 7, 10, 1, 1, 7])
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [0, -1, -3, 9], [9])
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [0, -2, 0, -3, -4, -5], [])
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [1, 2, -4, -5, 6, 7, -9, 10, 2, 1, 2, 2], [1, 2, 6, 7, 10, 2, 1, 2, 2])
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [-5, -4, -3, -2, -1, -1], [])
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [5, 3, -2, -1, -5, 4], [5, 3, 4])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [1, 1, 1, 1, 99, 0, 2, 2, 2, -3, -5, 2, 1, 2, 1], [1, 1, 1, 1, 99, 2, 2, 2, 2, 1, 2, 1])
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [0, -1.25, -1.5, -2.25, -1, -6, -4, -3, -4, -5, -6, -3, -4], [])
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [0.5, 0, 24.93175152910768, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9, -8], [0.5, 24.93175152910768, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [-6], [])
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [-3, -8, -5, -5, -8], [])
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [98, 0, 99, -1, 6, 4, -9, -6], [98, 99, 6, 4])
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [-5, -9, -2, -5], [])
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [1, 1, 1, 1, 2, 2, 2, 2, 2], [1, 1, 1, 1, 2, 2, 2, 2, 2])
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [2, 3, -1, -5, 4], [2, 3, 4])
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [1, 1, 6, 1, 1, 2, 1, 2, 2, 2], [1, 1, 6, 1, 1, 2, 1, 2, 2, 2])
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [3, 0, -1, -2, -9, -3, 4, -6, -4, 7, 9], [3, 4, 7, 9])
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [3, -1, -2, 2], [3, 2])
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [5, 3, -6, -2, -1, -5, 4, -1], [5, 3, 4])
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [0, -1.25, -1.5, -0.75, -2.25, -1, -3, -4, -5, -6], [])
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [2, -1, -1, -2], [2])
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [-2.25, -2.25, 33.195768044846155], [33.195768044846155])
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [-1, -3], [])
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [-2, 99, -1, -2, -2], [99])
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [6, -1, -3], [6])
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [-1, 0, -1, -1], [])
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [7, 99, 3, -2, -1, -5, -5], [7, 99, 3])
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [-2, -1, -2], [])
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [-1.3426789806479305, 32.97170491287429, -2.25], [32.97170491287429])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [3, 0, -1, -2, -9, -3, 4, -6, -4, 7, 9, 4], [3, 4, 7, 9, 4])
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [3, -1, -2, -2, 2], [3, 2])
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 2, 2, 1, 2])
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [-5, -6, 99, -1, 99], [99, 99])
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [-6, 98, 0, 99, -2, 6, -9, -6], [98, 99, 6])
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [1, 1, 6, 1, 1, 2, 1, 2, 2, 2, 2], [1, 1, 6, 1, 1, 2, 1, 2, 2, 2, 2])
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [1, 6, 1, 1, 2, 1, 2, 2, 2, 2], [1, 6, 1, 1, 2, 1, 2, 2, 2, 2])
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [9.9, 24.93175152910768, -3.1836537136945844, -3.1836537136945844, -0.42322814636615796], [9.9, 24.93175152910768])
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [1, -1, 0, -1], [1])
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [-5, -5, -9, -4, -9, -2, -1, -5, -5], [])
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [9.9, 25.12472520208241, -2.6958053769612267, 33.195768044846155, -1.9199320509072952], [9.9, 25.12472520208241, 33.195768044846155])
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [0, -8, -3, -4, -5, -3, -4], [])
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [1, 2, -4, -5, 0, -9, 10, 0, 98, 3, 1, 0, -4], [1, 2, 10, 98, 3, 1])
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [-5, -5, -9, -9, -2, -1, -5, -5, -9], [])
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [0, 1, 2, -4, -5, 0, 7, -9, -2, 10, 0, 98, 3, 1, 0, -4, 3], [1, 2, 7, 10, 98, 3, 1, 3])
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [21.28666897792971, 9.9, 25.12472520208241, 33.195768044846155, -2.25, 33.195768044846155, 25.12472520208241], [21.28666897792971, 9.9, 25.12472520208241, 33.195768044846155, 33.195768044846155, 25.12472520208241])
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [2, -1, -1], [2])
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [0, -3, -4, -5, -3, -4, -3], [])
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [0.5, 0, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5, -10.338878645170468, -8], [0.5, 2.5, 5, 7.7, 9.9])
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [1, -1, 1, 1, 1, 1, 2, -1, 1, -3, -3, 2, 2], [1, 1, 1, 1, 1, 2, 1, 2, 2])
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [1, 1, 1, 1, 1, 1, -3, 2, 2, 2, 1, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2])
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [9.9, 25.221353337136023, 33.195768044846155, -2.25, 33.195768044846155], [9.9, 25.221353337136023, 33.195768044846155, 33.195768044846155])
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [0.5, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [0, -1.25, -1.5, -2.25, -1, -6, -4, -4, -5, 4, -3], [4])
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [3, -1, 2, -2, 2], [3, 2, 2])
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [0, -1, 10], [10])
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [-6, 0, -1.25, -1.5, -0.75, -1, -2, -3, -4, -5, -6], [])
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [-5, 3, -4, -4, -1, -5, 3], [3, 3])
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [-1, -4, 5, 0, 6, 7, -9, 9], [5, 6, 7, 9])
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [-1, -1.25, -1.5, -2.25, -1, -6, -4, -3, -4, -5, -7, -3], [])
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [-2.651030586877352, -4, 2.5, 5, -2.651030586877352, -8, 8.193677988449515, 7.7, 9.9, -10.5, -0.42322814636615796, -2.2], [2.5, 5, 8.193677988449515, 7.7, 9.9])
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [-5, -9, -4, -2, -1, -2, -5], [])
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [7, 99, 3, -2, -5, -1, -5, -5], [7, 99, 3])
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [-4, -3, -2, -1], [])
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [24.93175152910768, -2.25], [24.93175152910768])
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [-9, -9, -4, -2, -1, -5], [])
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [-2, 2, -2], [2])
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [1, 2, 1, 1, 2, 1, 2, -1, 1, -3, 3, -3, 2, 2], [1, 2, 1, 1, 2, 1, 2, 1, 3, 2, 2])
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [1, 1, 1, 1, 1, 1, -3, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 2])
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [-2.651030586877352, 37.590357356685196, 33.195768044846155, -2.25], [37.590357356685196, 33.195768044846155])
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [0, -9, -1, 7, -3, -3, -4, -2], [7])
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [-4, 0, -1, -2, -3, -4, -5], [])
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [-5, -6, 99, -2, 99], [99, 99])
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [-2], [])
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [0, -2, -3, 2, -5, -3, -2], [2])
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [9.9, -2.4785868920126473, 9.9], [9.9, 9.9])
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [9.9, 25.221353337136023, 24.93175152910768, 12.829932365585156, 33.195768044846155, -3.1836537136945844, -1.5], [9.9, 25.221353337136023, 24.93175152910768, 12.829932365585156, 33.195768044846155])
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [98, -2, 99], [98, 99])
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [-5, -9, -4, -2, 0, -5, -5], [])
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [0, -1, 7, -2, -3, -4, -7, -2, 9], [7, 9])
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [1, 1, 1, 1, 1, 2, 2, 1, -3, -3, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2])
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [0, -1.25, -1.5, -0.75, -2.25, -1, -3, -4, -6], [])
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [6, -1], [6])
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [2, -4, 0, 7, -9, 10, 0], [2, 7, 10])
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [-5, 3, -2, 4, -5], [3, 4])
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [5.803598881698951, 25.221353337136023, 33.195768044846155, -2.25, -2.25, -2.25], [5.803598881698951, 25.221353337136023, 33.195768044846155])
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [-1, -2, -3, 6, -4, 5, 0, 6, 7, -9, 10, -1], [6, 5, 6, 7, 10])
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [-5, -9, -2, -5, -5], [])
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [-5, -9, -4, -2, -1, -2, -5, -1], [])
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2])
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [-5, -9, -2, -10, -5], [])
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [0, -6, -1, -1, 0, 0], [])
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [98, 0, 99, -9, 6, -9, -5], [98, 99, 6])
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [9.9, -2.25, 9.9], [9.9, 9.9])
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [0, -1.25, -1.5, -2.25, -1, -6, -4, -4, -5, 4, -3, -5, -4, -5], [4])
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [0.5, 0, -1.6451572106484336, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5, 9.9, -13.662203687087855], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155, -2.25, -10.338878645170468, 33.195768044846155], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155, 33.195768044846155])
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [3, 0, -1, -2, -9, -3, 4, -6, -4, 7, 9, 0], [3, 4, 7, 9])
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [9.9, 25.221353337136023, 33.195768044846155, -2.25, -2.25, -2.25, 25.221353337136023], [9.9, 25.221353337136023, 33.195768044846155, 25.221353337136023])
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [-5, -5, -9, -4, -6, -2, -1, -5], [])
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [0.5, 0, 10.538283343362641, 24.93175152910768, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, 9.9, -8, 7.7], [0.5, 10.538283343362641, 24.93175152910768, 2.5, 5, 7.7, 9.9, 9.9, 7.7])
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [0, -1, -2, -3, -4, 98, 9], [98, 9])
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [-9, -4, -2, 98, -1, -5, -5, -9], [98])
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [-2, 98, -2], [98])
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [-1.492221190549314, 0, -1.25, -1.5, -0.75, -2.25, -1, 3, -4, -3, 10, -5, -6], [3, 10])
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [-2.651030586877352, 9.9, 25.221353337136023, 24.93175152910768, -0.42322814636615796, 33.195768044846155, -2.6307909667819085, -2.25], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [-9, -4, 4, -2, 98, -1, -5, -5, -9], [4, 98])
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [1, 2, -10, -4, 6, -5, 0, 7, -9, 10, 0, 1, -5], [1, 2, 6, 7, 10, 1])
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [1, 0, -1, 0, 0], [1])
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [0.5, 0, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, 11.253319035677885, -10.5, 10.800982930222133], [0.5, 2.5, 5, 7.7, 9.9, 11.253319035677885, 10.800982930222133])
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [0, -1.5, -2.25, -1, 3, -2, -3, 10, -5, -6], [3, 10])
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [0.5, 0, -4, 2.5, 5, -2.2, -8, 7.7, 9.9, -10.5, -2.2, 0.5], [0.5, 2.5, 5, 7.7, 9.9, 0.5])
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [20.235836471463873, -89.04346588476734, -2.651030586877352, 33.195768044846155, 32.97170491287429, -2.25], [20.235836471463873, 33.195768044846155, 32.97170491287429])
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [9.9, 25.221353337136023, 24.93175152910768, -0.42322814636615796, 33.195768044846155, -0.5037419809615695, -2.6307909667819085, -2.25], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [6, -1, -3, -3], [6])
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [1, 1, -6, 1, 1, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2])
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [7, 98, 99], [7, 98, 99])
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [1, 1, 1, -2, 1, 2, -1, 1, -3, -3, 2, 2, 2, 1], [1, 1, 1, 1, 2, 1, 2, 2, 2, 1])
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [5.803598881698951, 25.221353337136023, -2.25, 8.193677988449515, -2.25], [5.803598881698951, 25.221353337136023, 8.193677988449515])
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [1, 2, 2, -3, 0, 7, -9, 10, 0, 1], [1, 2, 2, 7, 10, 1])
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [-4, 0, -1, -2, -1, -3, -4, -5], [])
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [-3, -2, -1], [])
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [1, 1, 6, 1, 2, 1, 2, 2, 2], [1, 1, 6, 1, 2, 1, 2, 2, 2])
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [-5, -9, -4, -2, -5, -4], [])
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [1, 0, 1, 1, 1, 2, 2, 1, -3, -3, 2, 2, 2], [1, 1, 1, 1, 2, 2, 1, 2, 2, 2])
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [-5, 3, -4, -1, -5, 3], [3, 3])
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [0, -9, -1, 7, -3, -3, -4, 10], [7, 10])
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [1, -1, -1], [1])
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [0, -1, -1, 7, -2, -3, -4, -7, -2, 9], [7, 9])
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [2, -2, -1, -1], [2])
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [-5, -9, 6, -5, -5], [6])
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [0, 0, -1, -1, -1], [])
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [2, 4, -1], [2, 4])
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [2, -1, -1, -1, -1], [2])
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 4, 1, 2], [1, 1, 1, 1, 1, 6, 1, 2, 2, 2, 4, 1, 2])
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [0, -2, -3, 2, -5, 3, -3, -2, 2], [2, 3, 2])
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [-2, 7], [7])
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2], [1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2])
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [-1, -1, -1, -1], [])
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [3, 0, -1, -2, -9, -3, 4, -6, -4, 7, 9, 2, 4], [3, 4, 7, 9, 2, 4])
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [0, 1, 0, 1, 0, 1, 1], [1, 1, 1, 1])
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [3, 0, -1, -2, -9, -3, 4, -4, 9, 0], [3, 4, 9])
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [1, 3, 6, 1, 1, 2, 1, 2, 2, 2, 2, 3], [1, 3, 6, 1, 1, 2, 1, 2, 2, 2, 2, 3])
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [0, -1, 98, -1, 5, -1], [98, 5])
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [-5, 3, -1, -5, 4], [3, 4])
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [-3], [])
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [5.803598881698951, 25.221353337136023, 33.195768044846155, -2.25, -2.25], [5.803598881698951, 25.221353337136023, 33.195768044846155])
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [1, 2, 1, 1, 1, 1, 2, -1, 1, -3, 3, -3, 2, 2, 2], [1, 2, 1, 1, 1, 1, 2, 1, 3, 2, 2, 2])
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [9.9, 33.195768044846155, 10.538283343362641, -2.25], [9.9, 33.195768044846155, 10.538283343362641])
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [-2, 4, 5], [4, 5])
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [-1, -2, -4, 5, 0, 6, 7, -9, 9, -9], [5, 6, 7, 9])
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [-89.04346588476734, -2.6958053769612267], [])
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [-1, -2, -4, 5, 0, 6, 7, -9, 9, -4], [5, 6, 7, 9])
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [-6, 0, -1.25, -1.5, -0.75, -1, -3, -4, -5, -6], [])
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [0, -1, -2, 0, -9, -3, -6, -4, 9], [9])
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [9.9, -2.8683444012540678, 25.12472520208241, 9.9, 12.997289062694836], [9.9, 25.12472520208241, 9.9, 12.997289062694836])
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [1, 1, 1, 99, 1, 1, 6, 1, 2, 2, 2, 1, 2], [1, 1, 1, 99, 1, 1, 6, 1, 2, 2, 2, 1, 2])
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [0, -3, -3], [])
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [0, -1, -6, -3, -4, 9, -3], [9])
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [1, 1, -6, 1, 1, 2, 2, 2, 10, 2, 2], [1, 1, 1, 1, 2, 2, 2, 10, 2, 2])
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [0, -1, -1, -1, 99, 5, -1], [99, 5])
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [-1, 1, 4, -3, -4, 5, 0, 6, 7, 4, 10], [1, 4, 5, 6, 7, 4, 10])
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [9.9, -2.8683444012540678, 25.12472520208241, 9.9], [9.9, 25.12472520208241, 9.9])
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [7, 97], [7, 97])
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [2, -1], [2])
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [-5, 4, -2, -1, -5], [4])
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [-5, -2, -10, 4, -4], [4])
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [-10.5, 25.12472520208241, -1.5, -2.25], [25.12472520208241])
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [9.9, 25.221353337136023, 25.376288083829433, -3.1836537136945844, -1.5], [9.9, 25.221353337136023, 25.376288083829433])
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [21.28666897792971, 25.221353337136023, 24.93175152910768, 33.195768044846155, -3.1836537136945844, -1.5], [21.28666897792971, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [10.791699079028088, 25.221353337136023, 25.376288083829433, -3.1836537136945844, -2.6958053769612267, -1.5], [10.791699079028088, 25.221353337136023, 25.376288083829433])
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [0, -6, -1, -1, 0, 0, 0], [])
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [-2.25, -2.25, 33.195768044846155, -2.25], [33.195768044846155])
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [-1, -2, -4, 5, 7, 0, 6, 7, -9, 9, -4], [5, 7, 6, 7, 9])
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [0.5, -1, 24.93175152910768, -4, 2.5, 5, -2.2, -2.651030586877352, -8, 7.7, 9.9, -10.5, -8, 9.9], [0.5, 24.93175152910768, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [0, -2, 0, -3, -4, -5, 0], [])
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [1, 2, -4, -5, 0, 7, -9, -6, 0, 2, 1], [1, 2, 7, 2, 1])
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [-5, 3, -2, 97, -1, -5, 4], [3, 97, 4])
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [0, -2, -3, 2, -5, 3, -3, -2, 2, 0], [2, 3, 2])
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [0, -1, -1, 0, 0, 0], [])
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [-5, -5, -10, -9, -4, -6, -2, -1, -5], [])
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [2, -4, -5, 0, 7, -9, 10, 0, 7], [2, 7, 10, 7])
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [-6, 0, -1.25, -2, -1.5, -0.75, -2.25, -1, -2, -3, -4, -5, -6], [])
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [-2, 1, 2, -10, -4, 6, -5, 0, 7, -9, 10, 0, 1, -5], [1, 2, 6, 7, 10, 1])
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [6, -7, -1, -3, -4, -3], [6])
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [1, 2, -4, -5, 6, 7, -9, 10, 2, 1, 2, 10], [1, 2, 6, 7, 10, 2, 1, 2, 10])
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [-9, -4, 7, 4, -2, 98, -1, -8, -5, -5, -9, -5], [7, 4, 98])
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [1, 2, 1, 1, 1, 1, 2, -1, -3, 3, -3, 2, 2, 2], [1, 2, 1, 1, 1, 1, 2, 3, 2, 2, 2])
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 2])
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [-5, -6, -4, -2, -1, -2, -5], [])
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [-5, -9, -4, -2, 1, -5, -5], [1])
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [1, 1, -6, 1, 2, 2, 2, 2, 2, 2], [1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [1, 3, 1, 1, 2, 2, 2, 2], [1, 3, 1, 1, 2, 2, 2, 2])
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [-3, -8, -5, 97, -8], [97])
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [0, 10.538283343362641, -1.25, -1.5, -0.75, -2.25, -1, -2, 2, -4, -4, -5, -6], [10.538283343362641, 2])
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [1, -9, 1, 1, 1, 2, 2, 1, -3, -3, 2, 2, 2], [1, 1, 1, 1, 2, 2, 1, 2, 2, 2])
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [1, 1, 1, 1, -7, 1, 1, -3, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 2, 2, 2, 2])
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [0, -9, -1, 7, -3, -3, -4, 10, -4], [7, 10])
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [3, -2, 2], [3, 2])
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [-2.6958053769612267, 33.195768044846155, -2.25], [33.195768044846155])
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [1, 2, -10, -4, 6, -5, 0, 7, -9, 10, 0, 1, -5, 1], [1, 2, 6, 7, 10, 1, 1])
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [9.9, 25.221353337136023, 33.195768044846155, -2.25, 25.12472520208241, -2.25], [9.9, 25.221353337136023, 33.195768044846155, 25.12472520208241])
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [-3, -1], [])
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [0, -8, -3, -4, -10, -3, -4], [])
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [1, 1, 1, 1, 1, 2, 2, 1, -3, -3, 2, 2, 1], [1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 1])
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [0.5, 2.5, 5, -2.2, -2.651030586877352, -8, 9.9, -10.5, 9.9], [0.5, 2.5, 5, 9.9, 9.9])
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [9.9, 25.12472520208241, 25.12472520208241, 29.75618118087544, 33.195768044846155, -2.25, 33.195768044846155, 25.12472520208241, -2.25], [9.9, 25.12472520208241, 25.12472520208241, 29.75618118087544, 33.195768044846155, 33.195768044846155, 25.12472520208241])
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [-6, 0, 0.5, -1.5, -0.75, -1, -3, -4, -5, -6], [0.5])
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [-5, -9, -2, -10, -4, -9], [])
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [7, -1, -2], [7])
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [0, -1, -5, -3, -4, 9, -5, -5, 0], [9])
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [-5, -4, -3, 0, -5, -1, -1], [])
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [1, 1, 1, 1, 99, 1, 2, 2, 1, -3, -3, 2, 2, 2, 2], [1, 1, 1, 1, 99, 1, 2, 2, 1, 2, 2, 2, 2])
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [0, -1, -2, -1, -9, -3, -6, -4, -4, 0], [])
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [6, 99, 3, -2, -5, -5], [6, 99, 3])
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [1, 1, 1, 1, 2, -7, 1, 2, 6, 5, -1, 1, -3, -3, 2, 2], [1, 1, 1, 1, 2, 1, 2, 6, 5, 1, 2, 2])
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [1, 1, 1, 1, 1, 2, 1, -3, -3, 2, 2, 1], [1, 1, 1, 1, 1, 2, 1, 2, 2, 1])
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [21.28666897792971, 9.9, 21.859816644520016, 25.12472520208241, 33.195768044846155, -2.25, 33.195768044846155, 25.12472520208241, 33.195768044846155], [21.28666897792971, 9.9, 21.859816644520016, 25.12472520208241, 33.195768044846155, 33.195768044846155, 25.12472520208241, 33.195768044846155])
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [24.93175152910768, -2.25, 24.93175152910768, -2.25], [24.93175152910768, 24.93175152910768])
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [7, -7, 99, 3, -2, -1, -5, -5], [7, 99, 3])
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [0.5, -1.6451572106484336, -4, 2.5, -8, 7.7, 9.9, -10.5, 9.9, -13.662203687087855], [0.5, 2.5, 7.7, 9.9, 9.9])
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [0.5, -1, 24.93175152910768, -4, 2.5, 5, -2.651030586877352, -8, 7.7, 9.9, -10.5, -8, 9.9], [0.5, 24.93175152910768, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [-1, -2, -4, 5, 7, 0, 6, 7, -9, -4], [5, 7, 6, 7])
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [1, 2, -4, -5, 6, 7, -9, 10], [1, 2, 6, 7, 10])
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [9.9, 25.221353337136023, 24.93175152910768, -0.42322814636615796, 33.195768044846155, -0.5037419809615695, -2.25], [9.9, 25.221353337136023, 24.93175152910768, 33.195768044846155])
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [-1, -10], [])
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [1, 3, 6, 1, 1, 2, 1, 2, 2, 2, 2, 3, 1], [1, 3, 6, 1, 1, 2, 1, 2, 2, 2, 2, 3, 1])
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [1, 1, 1, 1, 1, 98, 1, -3, 2, 2, 2], [1, 1, 1, 1, 1, 98, 1, 2, 2, 2])
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [98, -1], [98])
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [-2.6958053769612267, -3.1836537136945844, 33.195768044846155, -2.25], [33.195768044846155])
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [0, -1, -1, 7, -2, -3, -4, -7, -2, 9, 7], [7, 9, 7])
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [7.878953248636265, 7.1018462924316985, 25.12472520208241, 33.195768044846155, -2.25, 33.195768044846155, 33.195768044846155, 33.195768044846155], [7.878953248636265, 7.1018462924316985, 25.12472520208241, 33.195768044846155, 33.195768044846155, 33.195768044846155, 33.195768044846155])
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [1, 1, 1, 1, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 2, 2, 2, 2, 2, 2])
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [98, -2, 99, 99], [98, 99, 99])
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [-1.3426789806479305, 32.97170491287429, -2.25, 32.97170491287429], [32.97170491287429, 32.97170491287429])
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [2, 0, -1, -2, -9, -3, 4, -6, -4, 7, 9], [2, 4, 7, 9])
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [-1, -2, -3, -4, 5, -1, 6, 7, 10], [5, 6, 7, 10])
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [1, 2, -4, -5, 0, 7, -10, -6, 0, 2, 1], [1, 2, 7, 2, 1])
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [9.9, 33.195768044846155, 5.803598881698951], [9.9, 33.195768044846155, 5.803598881698951])
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [-3, 5, -2, -5], [5])
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [7, 98, 99, 99], [7, 98, 99, 99])
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [7, 1, 99], [7, 1, 99])
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [-5, -9, -4, -2], [])
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [1, 1, 6, 1, 1, 2, 1, 2, 2, 2, 0, 2], [1, 1, 6, 1, 1, 2, 1, 2, 2, 2, 2])
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [0.5, 0, -4, 2.5, 5, -2.2, -8, 7.7, -10.5, -10.338878645170468, -8], [0.5, 2.5, 5, 7.7])
    puts "ok 997 HEP_OK_TOKEN"
    check(998, [0.5, 0, -4, -13.662203687087855, 2.5, 5, -1.2888053553154275, -8, 7.7, 9.9, -10.5, 9.9, -13.662203687087855, 9.9], [0.5, 2.5, 5, 7.7, 9.9, 9.9, 9.9])
    puts "ok 998 HEP_OK_TOKEN"
    check(999, [0, -1, -1, -1, 5, -9], [5])
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, [-5, -2, -10, 4, -4, -10], [4])
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, [0.5, -1.6451572106484336, -4, 2.5, 5, 7.7, 9.9, -10.5, 9.9, -13.662203687087855], [0.5, 2.5, 5, 7.7, 9.9, 9.9])
    puts "ok 1001 HEP_OK_TOKEN"
  end
end
