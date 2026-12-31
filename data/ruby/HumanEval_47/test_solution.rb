require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = median(numbers)
    ok =
      if expected.is_a?(Float)
        (got.is_a?(Integer) || got.is_a?(Float)) &&
          (got == expected || (got - expected).abs <= 1e-06 + 1e-7 * expected.abs)
      else
        got == expected
      end
    assert(ok, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, [3, 1, 2, 4, 5], 3)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [-10, 4, 6, 1000, 10, 20], 8.0)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [5], 5)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [6, 5], 5.5)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [8, 1, 3, 9, 9, 2, 7], 7)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [10, 20, 30, 40, 50], 30)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [-5, -3, 0, 3, 5], 0)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [1, 3, 7, 8, 10, 10], 7.5)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [2, 2, 2, 2, 2, 2], 2.0)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [2, 5, 8, 11, 14], 8)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [1, 1, 1, 2, 3, 4], 1.5)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [-1, 0, 1], 0)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [100], 100)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [7, 9, 3, 5], 6.0)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [0, 0, 0, 0, 0, 0, 1], 0)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, 11, 3, 7, 8, 10, 10], 8)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [1, 1, 1, 3, 4], 1)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [0, 0, 0, 0, 1], 0)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [1, 1, 2, 2, 3, 4, 1], 2)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [100, 100], 100.0)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [1, 3, -1, 7, 8, 8, 10, 10, 8, 8], 8.0)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [1, 1, 1, 2, 2, 3, 4, 1, 1], 1)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 3, 8, 10, 10], 8)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [1, 1, 2, 2, 3, 4, 1, 4], 2.0)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [1, 3, -1, 7, 8, 8, 10, 10, 8], 8)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [0, 0, 0, 0, 0, 0, 1, 0], 0.0)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, 11, 1, 3, 7, 8, 10, 10, 7], 7)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [1, 3, -1, 7, 8, 0, 10, 10, 8], 7)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [1, 1, 1, 2, 2, 3, 4, 1, 1, 1], 1.0)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [0, 0, 0, 1], 0.0)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [0, 0, 0, 11, 0, -1, 0, 1, 0], 0)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [0, 0, 10, 9, 0], 0)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [14, 100], 57.0)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [13, 15, 100], 15)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [10, 20, 4, 30, 40, 50], 25.0)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [1, 11, 4, 7, 8, 10, 7, 10], 7.5)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [7, 5, 9, 3, 5], 5)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [10, 20, -1, 30, 40, 50], 25.0)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [13, 0, 0, 1, 1, 0], 0.5)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [0, 0, 100, 1], 0.5)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [-5, -3, 0, 3, 5, 0], 0.0)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [1, 1, 1, 3, 4, 1], 1.0)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [14, 1, 3, 7, 8, 10, 10], 8)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [10, 20, 4, 30, 13, 2, 40, 50], 16.5)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [1, 1, 1, 4, 9, 1], 1.0)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [10, 20, 4, 30, 13, 2, 40, 50, 30], 20)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [14, 15, 100], 15)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 11, 4, 7, 8, 10, 7, 10, 8], 8)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [100, 99, 100], 100)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [1, 1, 1, 2, 3, 4, 4], 2)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [10, 4, 30, 40, 51], 30)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [1, 1, 1, 3, 1, 1, 4], 1)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [0, 0, 2, 0, 0, 0, 0, 1, 0], 0)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [0, 2, 2, 2, 2, 2, 2], 2)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [7, 9, 3, 3, 5, 3], 4.0)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [-5, -3, 0, 3, 6], 0)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [1, 1, 2, 2, 3, 4, 1, 4, 4], 2)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [7, 10, 3, 3, 5, 3, 3], 3)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [7, 5], 6.0)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [7, 10, 3, 3, 3, 5, 3, 3, 3], 3)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [1, 1, 1, 2, 3, 4, 1, 4, 4], 2)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 1, 1, 0, 9, 1], 1.0)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [1, 1, 8, 2, 8, 3, 5, 1], 2.5)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 1, 2, 2, 3, 4, 1, 3, 4], 2)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [1, 1, 1, 2, 3, 6, 99, 4, 4], 3)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [1, 1, 4, 8, 8, 3, 5, 1], 3.5)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [1, 30, 2, 3, 4, 1, 3, 4, 4], 3)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [1, 3, 7, 8, 8, 10, 8], 8)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [6, 1, 3, -1, 7, 8, 8, 10, 10, 8, 8], 8)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [0, 0, 40, 2], 1.0)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [2, 5, 40, 8, 11, 14], 9.5)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [-5, -3, 0, 3, 5, -5], -1.5)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [-5, -3, 0, 4, 5], 0)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [0, 0, 0, 11, 0, -1, 0, 1, 6, 0], 0.0)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [0, 0, 14, -1, 0, 1], 0.0)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [-5, -3, 0, 4, 5, 0], 0.0)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [10, 1, 1, 1, 3, 4], 2.0)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [-5, 50, 0, 3, 6], 3)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [1, 3, -1, 9, 7, 8, 0, 10, 10, 8], 7.5)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [1, 4, 1, 8, 2, 8, 3, 5, 1], 3)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, 1, 20, 2, 3, 6, 99, 4, 4, 1, 2], 3)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [1, 1, 1, 3, 1, 4], 1.0)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [1, 3, 7, 8, 3, 10], 5.0)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [1, 1, 1, 2, 2, 3, 4, 1, 1, 3], 1.5)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [-1, -3, 0, 3, 5, -6, 0, 0], 0.0)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [1, 1, 2, 3, 4, 4], 2.5)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, 51, 1, 1, 4, 9, 1], 1)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [10, 20, 30, 40, 50, 50], 35.0)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [1, 4, 30, 8, 2, 8, 3, 5, 1], 4)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [-5, -3, 0, 3, -5], -3)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [7, 8, 5], 7)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [1, 1, 1, 14, 2, 2, 3, 4, 1, 4], 2.0)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [0, 0, 9, 0, 0, 0], 0.0)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [19, 7, 9, 3, 5], 7)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [1, 1, 2, 5, 2, 3, 4, 1, 3, 4], 2.5)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [7, 5, 9, 3, 5, 5], 5.0)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [1, 3, -1, 7, 8, 8, 10, 10, -3], 7)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [10, 20, -1, 40, 50, -1], 15.0)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [9, 3, 5], 5)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [0, 2, 2, 1, 2, 2, 2, 2], 2.0)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [7, 5, 9, 3, 5, 4], 5.0)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [-5, 51, 50, 0, 3, 6], 4.5)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [2, 5, 8, 11, 14, 14], 9.5)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [-5, 51, 50, 0, 6], 6)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [9, 11, 1, 2, 6, 8, 3, 15, 15], 8)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [10, 9, 8, 7, 6, 5, 4, 3], 6.5)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [2, 4, 5, 6, 8, 10, 12, 14, 20, 22], 9.0)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 10.5)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 10.5)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 1)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 19.7], 11.25)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [2.7, 3.8, 7, 13, 74, 108.3], 10.0)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99], 50.0)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [2, 4, 5, 6, 8, 10, 12, 14, 20, 22, 8], 8)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [10, 9, 8, 6, 5, 4, 3, 4], 5.5)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1], 11)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [2, 4, 5, 6, 8, 10, 12, 14, 20, 22, 8, 2], 8.0)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [3.5, 5.7, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 19.7, 6.1], 8.6)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8], 8.0)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 2, 9, 8, 7, 6, 4, 3, 2, 1], 10.5)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [10, 8, 6, 5, 4, 3], 5.5)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 2, 3, 4, 5, 6, 8, 9, 10, 77, 12, 13, 14, 15, 16, 17, 18, 19, 20, 2], 11.0)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [2, 3, 5, 6, 8, 10, 12, 14, 20, 22], 9.0)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [2, 5, 6, 8, 10, 12, 14, 19, 22, 8, 2], 8)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [10, 8, 6, 5, 4, 3, 4], 5)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [2, 4, 5, 99, 8, 10, 12, 14, 20, 22, 8, 6], 9.0)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [3.5, 5.7, 6.1, 7.2, 13.0, 14.5, 19.7, 6.1], 6.65)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [3, 4, 5, 8, 12, 14, 20, 22, 8, 2, 4], 8)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [2, 4, 65, 5, 6, 8, 12, 14, 20, 22, 8, 2], 8.0)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2], 8.0)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [10, 9, 8, 7, 4, 6, 5, 4, 3], 6)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [2, 4, 6, 8, 10, 12, 14, 20, 22], 10)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [10, 9, 8, 6, 5, 4, 11, 3, 4, 8], 7.0)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 55, 20], 10.5)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [49, 2, 6, 5, 6, 8, 10, 12, 14, 20, 22, 8, 2, 14, 14], 10)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [49, 2, 6, 5, 6, 10, 12, 14, 20, 22, 8, 2, 14, 14], 11.0)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [2, 5, 6, 8, 10, 12, 14, 19, 22, 8, 2, 12], 9.0)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 5], 8)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20], 10)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 6], 8)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [3.5, 5.7, 108.3, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 19.7, 6.1], 10.0)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [2, 4, 6, 10, 12, 47, 20, 22], 11.0)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [10, 9, 8, 7, 4, 6, 6, 4, 3], 6)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [10, 9, 8, 8, 4, 6, 5, 4, 3], 6)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [2, 4, 5, 6, 8, 10, 12, 14, 20, 22, 10], 10)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [6, 5, 4, 3], 4.5)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81], 50.0)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 59, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81], 52.0)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [2, 4, 5, 65, 5, 6, 8, 12, 14, 20, 22, 8, 66, 2], 8.0)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [10, 9, 8, 6, 5, 63, 4, 3, 4], 6)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [2, 4, 5, 6, 8, 25, 12, 14, 20, 22], 10.0)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [20, 19, 18, 17, 16, 15, 14, 13, 12, 13, 10, 2, 9, 8, 7, 6, 4, 3, 2, 1], 11.0)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [6, 5, 4, 2, 77, 77], 5.5)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [2, 4, 5, 6, 8, 10, 12, 14, 21, 21, 22, 8, 2, 21, 8], 8)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 4, 3, 0, 2, 1], 10.5)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [10, 3, 8, 17, 6, 5, 63, 4, 3, 4], 5.5)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [3.5, 5.7, 6.1, 7.2, 13.0, 14.5, 19.7, 20.313196843325887, 6.1], 7.2)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 6, 10], 8.0)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [2, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 5], 8.0)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 10)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 6, 4], 7.0)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 16.8, 19.7], 10.0)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 11)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [2, 5, 6, 8, 10, 12, 14, 19, 22, 8, 12], 10)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [10, 9, 8, 6, 5, 4, 3], 6)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [2, 4, 5, 6, 11, 8, 10, 12, 14, 20, 22, 8, 2], 8)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [6, 5, 4, 2, 77, 7, 77, 7], 6.5)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [10, 9, 8, 7, 6, 5, 4, 3, 5], 6)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [10, 9, 74, 8, 6, 5, 63, 4, 3, 4], 7.0)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [2, 4, 5, 8, 10, 14, 11, 20, 22, 8, 2, 6, 4], 8)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [11, 10, 9, 8, 6, 4, 3, 6], 7.0)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [2, 5, 6, 8, 10, 12, 13, 19, 22, 8, 2, 8], 8.0)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [20, 19, 33, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 4, 3, 0, 2, 1], 11)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [10, 3, 8, 17, 6, 5, 63, 4, 4], 6)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [2, 3, 5, 6, 8, 10, 12, 14, 20, 22, 8], 8)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 17], 11)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [10, 9, 2, 74, 8, 6, 5, 63, 4, 3, 4], 6)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 2, 17], 12)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [3.5, 5.7, 6.1, 21.08302178845001, 7.2, 13.0, 14.5, 19.7, 20.313196843325887, 6.1], 10.1)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [49, 2, 6, 5, 69, 6, 10, 12, 14, 20, 22, 8, 2, 14, 14, 6], 11.0)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [2, 5, 6, 8, 25, 12, 14, 20, 22], 12)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [10, 9, 2, 35, 74, 8, 6, 5, 63, 3, 3, 4], 7.0)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [4, 5, 6, 8, 10, 14, 21, 20, 22, 8, 2], 8)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [10, 9, 7, 8, 7, 4, 6, 5, 4, 3], 6.5)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5], 8.0)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [2, 4, 6, 8, 12, 14, 20, 22, 10], 10)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [2, 5, 8, 10, 14, 11, 20, 22, 8, 2, 6, 4], 8.0)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [49, 2, 6, 5, 6, 10, 12, 14, 20, 22, 8, 33, 2, 14, 14], 12)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [2, 4, 5, 65, 5, 6, 12, 14, 20, 22, 8, 66, 2, 14], 10.0)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [2, 4, 65, 8, 5, 6, 8, 12, 14, 20, 22, 8, 2], 8)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [10, 9, 74, 6, 5, 63, 4, 3, 4], 6)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [10, 9, 8, 7, 6, 5, 83, 4, 3], 7)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [2, 4, 65, 5, 6, 8, 12, 14, 20, 22, 8, 2, 14], 8)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [2, 5, 6, 8, 10, 12, 13, 19, 22, 8, 8], 8)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [2, 4, 6, 8, 10, 13, 14, 20, 22, 8], 9.0)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [10, 9, 7, 6, 5, 45, 83, 4, 3], 7)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 79, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [2, 31, 5, 65, 5, 6, 12, 14, 73, 22, 8, 66, 2, 14], 13.0)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [10, 9, 8, 6, 5, 4, 3, 6], 6.0)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [7, 2, 5, 6, 8, 10, 12, 13, 19, 22, 8, 8], 8.0)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [3.5, 8.444288359340977, 6.1, 7.2, 10.0, 12.209142157602413, 13.0, 16.8, 19.7], 10.0)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [9, 8, 8, 4, 6, 5, 4, 3], 5.5)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [7, 8, 7, 55, 4, 6, 5, 4, 3], 6)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [2, 13, 4, 65, 8, 5, 6, 8, 12, 14, 20, 4, 22, 8, 2], 8)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [2, 4, 6, 8, 12, 14, 91, 20, 22, 10], 11.0)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 14], 8)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [20, 19, 33, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 4, 3, 0, 2, 1, 0, 10], 10)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [2, 4, 5, 6, 11, 8, 10, 12, 14, 20, 8, 12, 2], 8)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [10, 9, 7, 7, 7, 4, 6, 5, 4, 3], 6.5)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [2, 4, 6, 8, 10, 13, 14, 20, 22, 8, 10], 10)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [10, 9, 74, 6, 5, 63, 5, 3, 4, 3], 5.5)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [10, 9, 8, 0, 6, 5, 4, 3, 9], 6)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 16, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81], 49)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [19, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 9.5)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [2, 4, 6, 8, 12, 14, 20, 22, 10, 2], 9.0)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [2, 4, 5, 6, 8, 10, 12, 14, 20, 22, 6], 8)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [2, 4, 6, 8, 10, 14, 20, 22, 8, 10, 2], 8)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [4, 5, 6, 8, 10, 14, 21, 20, 8, 2], 8.0)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [10, 3, 8, 17, 6, 5, 4, 4], 5.5)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [2, 4, 5, 6, 8, 10, 14, 20, 8, 2, 6], 6)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [14, 5, 6, 8, 10, 14, 20, 22, 8, 5, 8, 6], 8.0)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [6, 5, 4, 2, 77, 7, 53, 7], 6.5)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [10, 3, 8, 17, 6, 5, 4, 4, 3, 4], 4.5)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [3.5, 5.7, 5.94681395028438, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1], 7.2)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [10, 3, 8, 17, 6, 5, 18, 4, 4], 6)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 6, 10, 14], 8)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [10, 9, 8, 7, 5, 83, 4, 3], 7.5)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [10, 9, 8, 7, 4, 6, 6, 4, 3, 9], 6.5)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [2, 4, 5, 6, 8, 3, 12, 14, 20, 22, 8, 5, 3], 6)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [20, 19, 18, 17, 16, 15, 14, 13, 13, 10, 2, 9, 8, 7, 6, 4, 3, 2, 1], 10)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [2, 4, 5, 8, 6, 8, 10, 14, 20, 22, 8, 2, 8], 8)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 5], 8)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0], 1.0)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [3.5, 4.972052479951237, 5.7, 5.94681395028438, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1], 6.65)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [2, 4, 5, 11, 8, 10, 12, 14, 20, 22, 8, 2], 9.0)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 31, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99], 49)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [2, 4, 5, 8, 6, 8, 10, 14, 20, 8, 2, 15, 8], 8)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [2, 4, 6, 8, 87, 13, 14, 20, 22, 8, 8], 8)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [1, 2, 3, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 10.5)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [9, 8, 8, 4, 6, 5, 4, 67, 3], 6)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [2, 5, 6, 8, 10, 12, 14, 19, 22, 67, 2, 12, 2], 10)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [63, 9, 8, 7, 6, 5, 4, 3, 5], 6)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [3.5, 5.7, 5.94681395028438, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1, 14.5], 8.6)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [2, 4, 5, 11, 8, 10, 12, 14, 22, 8, 2], 8)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [1, 2, 3, 4, 5, 6, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 11.5)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 79, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 4], 5)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [10.12356677785131, 3.5, 5.128879860111899, 108.3, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 19.7, 3.660183044477323, 6.1], 10.0)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 10, 14], 9.0)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 1)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 14], 8)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [10, 9, 8, 8, 4, 6, 5, 4, 3, 6], 6.0)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [2, 4, 6, 8, 10, 13, 14, 20, 22, 8, 20], 10)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 14, 12], 9.0)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [1, 2, 3, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 7], 10)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [10, 9, 8, 7, 6, 5, 4, 3, 9], 7)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [4, 6, 8, 10, 12, 14, 20, 22, 22], 12)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [2, 4, 6, 11, 8, 10, 12, 14, 20, 8, 12, 2], 9.0)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [2, 31, 5, 65, 5, 6, 12, 14, 73, 22, 8, 66, 2], 12)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [2, 5, 4, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5], 8)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [10, 9, 8, 7, 6, 5, 83, 9, 4, 3], 7.5)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [2, 4, 5, 6, 11, 8, 10, 12, 20, 8, 12, 2], 8.0)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [2, 4, 5, 6, 8, 10, 12, 14, 15, 22], 9.0)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [6, 4, 2, 77, 77], 6)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [8, 4, 5, 7, 8, 57, 12, 14, 15, 22], 10.0)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 6, 1], 9.5)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20], 10.5)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [20, 19, 18, 17, 16, 15, 14, 13, 13, 10, 2, 9, 8, 7, 6, 4, 3, 2], 11.5)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [9, 8, 7, 6, 5, 4, 3, 5, 5], 5)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [3, 8, 17, 6, 5, 4, 4, 3, 4], 4)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [2, 77, 3, 5, 6, 8, 10, 12, 14, 20, 22, 8], 9.0)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [2, 31, 5, 65, 5, 6, 12, 14, 73, 22, 8, 66, 2, 12], 12.0)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [2, 5, 6, 8, 25, 12, 14, 20, 22, 5], 10.0)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 83, 4], 8.0)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [3.5, 5.7, 108.3, 6.1, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1], 8.6)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [7, 5, 4, 2, 77, 7, 53, 7], 7.0)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [4, 5, 6, 9, 8, 10, 14, 21, 20, 22, 8, 2], 8.5)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [2, 9, 4, 5, 8, 10, 14, 20, 22, 8, 2, 8], 8.0)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 10], 8)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 2, 5, 8], 8)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [3.5, 5.7, 6.1, 13.0, 13.0, 14.5, 16.8, 19.7, 6.1], 13.0)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [10, 9, 8, 7, 4, 6, 6, 4, 3, 9, 6, 6], 6.0)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 41, 87, 89, 91, 93, 95, 97, 99], 48.0)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [2, 8, 5, 6, 8, 10, 12, 14, 19, 59, 8, 2, 14], 8)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [2, 4, 5, 6, 11, 8, 10, 12, 20, 5, 12, 2], 7.0)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [39, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 49, 13, 14, 15, 17, 18, 19, 20], 12)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [20, 20, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 2, 17, 18], 12.5)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [10, 9, 7, 7, 7, 4, 5, 4, 3], 7)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [10, 3, 8, 6, 5, 4, 5, 3, 4], 5)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [10, 9, 8, 6, 5, 4, 3, 17, 5], 6)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, 2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5], 8)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [2, 71, 5, 6, 8, 10, 12, 13, 19, 8, 2, 8], 8.0)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [2, 5, 8, 10, 14, 11, 20, 22, 8, 2, 6, 4, 5], 8)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [5, 6, 5, 4, 2, 77, 7, 53, 7, 5], 5.5)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [2, 4, 65, 6, 8, 12, 14, 20, 22, 8, 2, 14], 10.0)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [10, 9, 63, 8, 7, 4, 6, 35, 6, 4, 3], 7)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [3.5, 8.444288359340977, 6.1, 7.2, 10.0, 12.209142157602413, 13.0, 16.8, 19.7, 19.7], 11.104571078801207)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [2.7, 3.8, 7, 13, 74, 108.3, 108.3], 13)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [2, 5, 6, 2, 8, 10, 12, 14, 19, 23, 8, 2, 5], 8)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [2, 8, 5, 6, 8, 10, 12, 14, 19, 59, 8, 99, 14], 10)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [9, 12, 1, 79, 12, 6, 8, 3, 15, 15], 10.5)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [2, 4, 5, 65, 11, 8, 10, 12, 14, 20, 8, 12, 2], 10)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [10, 9, 2, 35, 74, 8, 6, 51, 63, 3, 3, 4], 8.5)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [63, 19, 18, 17, 16, 15, 14, 13, 12, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1, 18], 11.5)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [2, 8, 6, 8, 10, 12, 14, 19, 23, 8, 2], 8)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [2, 5, 4, 6, 8, 13, 12, 14, 19, 53, 8, 2, 5], 8)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 59, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 51, 75, 77, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81, 19], 50.0)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [7, 2, 5, 6, 8, 10, 12, 13, 19, 8, 8], 8)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [4, 6, 10, 79, 12, 14, 55, 20, 22, 22], 17.0)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [10, 9, 2, 74, 8, 6, 5, 63, 4, 3, 5], 6)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81, 71], 52.0)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [2, 5, 6, 8, 12, 13, 19, 22, 8, 2, 8], 8)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [10, 9, 7, 7, 7, 4, 5, 4], 7.0)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [2, 4, 6, 6, 8, 10, 14, 20, 22, 8, 2, 8], 8.0)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [3, 8, 6, 5, 4, 5, 3, 4, 5], 5)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [10, 9, 8, 6, 5, 3, 3, 17, 5, 8], 7.0)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [3, 4, 5, 8, 12, 14, 20, 22, 8, 2], 8.0)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [2, 4, 4, 21, 5, 11, 8, 10, 12, 14, 22, 8, 2], 8)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [2, 4, 6, 8, 10, 13, 6, 14, 20, 22, 8, 20], 9.0)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [2, 4, 5, 99, 8, 10, 12, 14, 20, 22, 8, 6, 2], 8)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [2, 4, 5, 6, 8, 12, 14, 20, 22, 20], 10.0)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [39, 3, 8, 17, 6, 5, 4, 4, 17], 6)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [10, 19, 2, 74, 8, 6, 63, 4, 3, 4], 7.0)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [3.5, 5.7, 5.94681395028438, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1, 14.5, 6.1], 7.2)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [9, 12, 1, 79, 29, 12, 6, 8, 15, 15, 6], 12)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [2, 4, 65, 5, 6, 8, 12, 6, 14, 20, 22, 8, 2, 4, 6], 6)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [2, 4, 99, 6, 8, 10, 14, 20, 22, 8, 2, 8, 6, 4], 8.0)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [2, 9, 4, 8, 10, 3, 14, 20, 22, 8, 2, 8], 8.0)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [21, 2, 4, 5, 6, 8, 10, 12, 14, 20, 22, 8], 9.0)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [1, 2, 5, 6, 8, 10, 53, 12, 14, 19, 53, 2, 21], 10)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [49, 2, 6, 5, 6, 51, 12, 14, 20, 22, 8, 2, 14, 14], 13.0)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 12], 8)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [3.5, 5.7, 4.111430745195583, 108.3, 6.1, 7.2, 13.0, 14.5, 16.8, 19.7, 6.1], 7.2)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [2, 3, 5, 11, 6, 8, 10, 12, 14, 20, 22], 10)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [7, 8, 7, 55, 4, 6, 5, 7, 4, 3], 6.5)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [9, 8, 8, 4, 12, 6, 5, 4, 3], 6)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [2, 4, 6, 8, 10, 13, 14, 20, 22, 2, 8, 20], 9.0)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [2, 4, 7, 10, 12, 47, 20, 22], 11.0)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [6, 53, 5, 4, 3], 5)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [49, 2, 6, 5, 6, 10, 12, 14, 20, 22, 8, 33, 2, 14, 13, 49], 12.5)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [52, 1, 2, 5, 6, 8, 10, 53, 14, 19, 53, 2, 21], 10)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [19, 18, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 6, 1], 9)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [19, 18, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 95, 2, 6, 1, 15], 10.5)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10], 5)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [10, 9, 8, 6, 5, 63, 4, 3, 20, 8], 8.0)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [2, 5, 6, 8, 10, 12, 14, 19, 81, 22, 8, 12], 11.0)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [3, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 10, 5], 8.0)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 83, 4, 22], 8)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [2, 5, 6, 8, 1, 10, 12, 14, 19, 22, 8, 2, 12], 8)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 17, 17], 11.5)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [2, 4, 6, 6, 8, 5, 10, 14, 20, 22, 8, 2, 8], 8)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [2, 4, 6, 8, 10, 13, 14, 20, 81, 8, 20], 10)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 9, 19, 20], 10)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [2, 4, 5, 8, 6, 8, 10, 14, 20, 22, 8, 2, 8, 8], 8.0)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [0, 0, 0, 0, 6, 11, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 1.0)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [2, 5, 6, 8, 10, 12, 13, 19, 8, 8], 8.0)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [3.5, 4.972052479951237, 5.7, 5.94681395028438, 7.2, 10.0, 14.5, 3.8, 19.7, 6.1, 5.94681395028438], 5.94681395028438)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 75, 8, 6, 10], 8.0)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [20, 19, 18, 17, 16, 15, 14, 13, 12, 10, 9, 8, 7, 6, 4, 3, 2, 1], 11.0)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [5, 6, 4, 2, 77, 7, 53, 7, 5], 6)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [3.5, 5.7, 108.3, 6.1, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1, 16.8], 10.0)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [5, 6, 8, 10, 13, 14, 19, 53, 2, 5, 14], 10)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [10, 9, 2, 35, 74, 8, 6, 37, 51, 63, 3, 3, 4], 9)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [2, 4, 5, 99, 8, 10, 12, 14, 95, 20, 22, 8, 6, 1, 4], 8)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [2.7, 3.8, 13, 74, 108.3], 13)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 10], 10)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [4, 5, 6, 11, 8, 10, 12, 20, 5, 12, 2], 8)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [49, 2, 6, 5, 6, 8, 10, 12, 20, 8, 2, 14, 14, 14], 9.0)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [10, 9, 8, 6, 8, 63, 4, 3, 20, 8], 8.0)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [2, 4, 6, 6, 8, 5, 10, 14, 20, 22, 22, 8, 2, 8], 8.0)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [45, 5, 4, 2, 77, 77], 25.0)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [6, 5, 4, 69, 77], 6)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [0, 0, 0, 0, 6, 11, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 1)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [9, 11, 1, 2, 6, 8, 3, 15, 15, 11], 8.5)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [2, 3, 5, 6, 10, 12, 14, 20, 22, 8, 5], 8)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 3], 10.5)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [2, 11, 4, 6, 8, 10, 12, 14, 20, 22, 14], 11)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [3.5, 5.7, 6.1, 13.0, 13.0, 14.5, 16.8, 19.7, 6.1, 5.7], 9.55)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [2, 4, 6, 8, 87, 13, 14, 19, 22, 8, 8], 8)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [10, 3, 8, 17, 6, 5, 4, 4, 3, 4, 10], 5)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [3.5, 5.7, 6.1, 7.2, 13.0, 14.5, 19.126359711810302, 6.1], 6.65)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [10, 9, 8, 7, 4, 6, 6, 4, 3, 9, 4], 6)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 5, 6, 20], 8)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [10, 9, 7, 6, 4, 45, 83, 4, 3], 7)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [2, 4, 5, 63, 11, 8, 10, 12, 14, 20, 8, 12, 2], 10)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 2, 8, 4, 2], 7.0)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [10, 8, 6, 5, 4, 3, 35], 6)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [10, 9, 8, 7, 4, 6, 5, 79, 3], 7)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [49, 6, 5, 6, 8, 10, 12, 20, 8, 2, 14, 14, 14], 10)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [10, 8, 4, 6, 5, 4, 3, 4, 4], 4)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [10, 9, 8, 7, 4, 6, 6, 3], 6.5)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [45, 5, 4, 2, 77, 77, 45], 45)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1, 2, 3, 2, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 7, 1], 9)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [2.7, 3.8, 7, 5, 74, 108.3, 2.7], 5)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [10, 19, 2, 74, 8, 6, 9, 63, 4, 3, 4], 8)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 14, 5, 8], 8)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [1, 3, 8, 17, 6, 5, 63, 4, 3, 4], 4.5)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [10, 9, 7, 6, 5, 45, 83, 4], 8.0)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [1, 2, 3, 2, 5, 57, 6, 7, 91, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 7], 11.5)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [39, 2, 3, 5, 6, 7, 8, 9, 11, 12, 49, 13, 14, 15, 17, 18, 19, 20], 12.5)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [2, 4, 5, 6, 11, 8, 10, 12, 13, 20, 8, 12, 2, 8], 8.0)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [10, 9, 7, 8, 7, 4, 6, 5, 4, 4], 6.5)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [2, 5, 6, 9, 8, 10, 12, 14, 19, 22, 8, 2, 6], 8)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [10, 9, 8, 6, 8, 63, 4, 4, 3, 20, 8], 8)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [10, 9, 8, 6, 5, 3, 17, 5], 7.0)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [10, 9, 11, 7, 7, 7, 4, 5], 7.0)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [10, 9, 51, 8, 4, 6, 5, 4, 3, 6, 8], 6)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [2, 4, 5, 6, 8, 10, 12, 14, 20, 22, 6, 4], 7.0)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [19, 18, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 95, 2, 6, 3, 1, 15], 10)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 17, 4, 3, 2, 17], 12.5)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [19, 18, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 95, 2, 7, 6, 1, 15], 10)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [1, 2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2], 8.0)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [2, 4, 5, 87, 8, 6, 8, 10, 14, 20, 8, 2, 15, 8, 8], 8)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [10, 9, 83, 2, 74, 8, 6, 5, 63, 3, 3, 5], 7.0)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [20, 19, 18, 17, 16, 15, 14, 13, 12, 13, 10, 2, 9, 8, 7, 6, 4, 3, 2, 1, 1], 10)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [3.5, 4.972052479951237, 5.7, 5.94681395028438, 7.2, 14.5, 3.8, 19.7, 6.1, 5.94681395028438], 5.94681395028438)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [4, 10, 9, 8, 7, 6, 5, 4, 3], 6)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [2, 91, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 12], 9.0)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [20, 19, 18, 17, 16, 15, 14, 13, 13, 10, 2, 9, 7, 6, 69, 4, 3, 2, 1, 1], 11.5)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [3.5, 5.7, 21.08302178845001, 108.3, 6.1, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1, 16.8], 12.25)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [3.5, 8.444288359340977, 6.1, 7.2, 10.0, 12.209142157602413, 13.0, 16.8, 19.7, 3.5, 3.5], 8.444288359340977)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [3.5, 5.7, 5.94681395028438, 7.2, 14.5, 16.8, 19.7, 6.1, 14.5, 16.8], 10.85)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [2, 5, 10, 14, 11, 20, 22, 8, 2, 6, 4], 8)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 14, 8], 8.0)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [9, 11, 0, 1, 2, 6, 8, 3, 15, 15, 11], 8)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [9, 8, 6, 8, 63, 4, 3, 20, 8], 8)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [3.5, 5.7, 7.2, 10.0, 10.0, 3.5, 14.5, 16.8, 19.7, 12.5, 14.5, 6.1], 10.0)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 4, 4, 3, 2, 1, 10], 10)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [2, 5, 4, 7, 8, 13, 12, 14, 19, 53, 8, 2, 5], 8)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [3.5, 4.972052479951237, 5.7, 4.656314960148508, 5.94681395028438, 14.5, 19.7, 6.1, 5.94681395028438], 5.94681395028438)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [10, 9, 8, 41, 4, 6, 3], 8)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [9, 8, 8, 4, 5, 5, 4, 67, 3, 8], 6.5)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [2, 4, 5, 8, 6, 8, 10, 14, 20, 22, 8, 8, 8], 8)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [3.5, 4.972052479951237, 5.7, 7.2, 14.5, 3.8, 19.7, 6.1, 5.94681395028438], 5.94681395028438)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [2, 5, 6, 8, 25, 43, 12, 14, 20, 22, 5], 12)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 23, 5, 79, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 4], 5.0)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [2, 77, 51, 3, 5, 6, 6, 8, 10, 12, 14, 20, 22, 8, 20], 10)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [10, 3, 8, 7, 17, 6, 5, 63, 4, 4, 8, 5], 6.5)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [10, 8, 6, 4, 5, 4, 3, 3], 4.5)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 59, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81, 53], 53)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [3.5, 5.7, 6.1, 7.2, 13.0, 14.5, 19.7, 6.1, 6.1], 6.1)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [2, 3, 5, 6, 8, 9, 11, 12, 49, 13, 15, 17, 18, 19, 20], 12)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 6], 5.0)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [4, 6, 8, 12, 14, 20, 22], 12)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 7], 10)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [2, 4, 5, 6, 23, 10, 14, 20, 22, 8, 2, 8, 6, 4], 7.0)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [2, 8, 5, 6, 8, 10, 14, 19, 23, 8, 2, 14], 8.0)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [10, 3, 8, 17, 6, 37, 18, 4, 4], 8)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 6], 5.0)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [53, 5, 4, 3], 4.5)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [3.5, 5.7, 5.94681395028438, 7.2, 14.5, 3.8, 19.7, 6.1, 5.94681395028438], 5.94681395028438)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [66, 9, 74, 8, 6, 5, 63, 4, 3, 4], 7.0)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 6, 4, 4, 3, 2, 1, 10, 4, 17], 10.5)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [2, 4, 5, 6, 8, 3, 12, 14, 20, 22, 9, 5, 3, 3], 5.5)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [2, 4, 8, 5, 6, 8, 10, 14, 20, 22, 8, 75, 8, 6, 10], 8)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [20, 19, 33, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 6, 4, 3, 0, 2, 1], 11.5)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [3.5, 5.7, 21.08302178845001, 108.3, 6.1, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1, 16.8, 16.8], 14.5)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [6, 6, 5, 4, 69, 77], 6.0)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [2, 4, 5, 65, 5, 6, 12, 14, 20, 22, 8, 66, 77, 14], 13.0)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [27, 6, 5, 4, 2, 77, 7, 53, 7], 7)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 11, 12, 13, 14, 15, 16, 17, 18, 55, 20], 10.0)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [2, 4, 5, 8, 6, 8, 10, 14, 22, 8, 8, 8, 2], 8)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [54, 7, 5, 4, 2, 77, 7, 53, 7], 7)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [2, 4, 5, 6, 11, 8, 12, 13, 20, 8, 12, 2, 8, 11], 8.0)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [3.5, 5.7, 6.1, 7.2, 13.0, 14.5, 19.7, 6.1, 6.1, 6.1], 6.1)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 6, 6, 5, 4, 3, 2, 1, 17, 15], 11.5)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [10, 3, 8, 6, 18, 4, 4], 6)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 6], 5)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [6, 75, 5, 4, 2, 77, 7, 54, 7], 7)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 1)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [2, 4, 5, 6, 8, 10, 12, 14, 20, 20, 22, 6, 4], 8)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [10, 9, 8, 7, 6, 5, 4, 3, 5, 7], 6.5)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [2, 4, 5, 6, 11, 8, 10, 12, 8, 99, 12, 2], 8.0)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [3.5, 5.7, 5.94681395028438, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1, 14.5, 5.686907690298172], 7.2)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [7, 8, 7, 55, 5, 6, 5, 7, 4], 7)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [11, 10, 9, 6, 4, 3, 6], 6)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [20, 19, 18, 17, 16, 15, 14, 13, 13, 10, 2, 9, 7, 6, 69, 3, 2, 1, 1], 13)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [3.5, 4.972052479951237, 5.7, 4.656314960148508, 5.94681395028438, 14.5, 5.686907690298172, 19.7, 6.1, 5.94681395028438], 5.8234069751421895)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [5, 6, 8, 10, 13, 14, 19, 53, 2, 5, 14, 5], 9.0)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [2, 4, 5, 6, 8, 10, 14, 20, 8, 2, 8, 6, 10, 14, 4], 8)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [6, 5, 21, 4, 2, 77, 77], 6)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [2, 4, 5, 6, 8, 5, 10, 12, 14, 15, 22], 8)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [10, 9, 8, 7, 4, 6, 5, 71, 4, 3, 6], 6)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [5, 5, 21, 85, 4, 2, 77, 77, 4], 5)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [2, 4, 5, 8, 6, 8, 10, 14, 20, 29, 8, 2, 8, 8], 8.0)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [10, 9, 74, 6, 5, 63, 5, 29, 3, 4, 74, 3], 7.5)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [19, 18, 15, 14, 13, 12, 11, 9, 8, 7, 6, 5, 4, 95, 2, 7, 6, 1, 15, 10], 9.5)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [19, 18, 16, 15, 14, 13, 12, 11, 39, 10, 9, 8, 7, 6, 4, 10, 2, 6, 1, 15, 11], 11)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [1, 2, 19, 3, 4, 5, 6, 8, 23, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20], 13)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 2, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 6], 5)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [20, 20, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 2, 17, 18, 12], 12)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [2.7, 3.8, 7, 5, 74, 108.3], 6.0)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [9, 8, 6, 0, 8, 63, 4, 3, 20, 8], 8.0)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [10.12356677785131, 3.5, 10.0, 5.128879860111899, 108.3, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 19.7, 3.660183044477323, 6.1], 10.0)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [10, 3, 8, 17, 1, 5, 4, 4, 5], 5)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [9, 20, 20, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 2, 17, 18, 12], 12.0)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [10, 9, 6, 7, 7, 7, 4, 5, 4, 7], 7.0)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [2, 4, 5, 6, 11, 8, 12, 13, 20, 8, 12, 2, 8, 11, 2], 8)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [10, 3, 8, 17, 6, 5, 63, 4, 25], 8)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [83, 2, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 5], 8)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [6, 5, 4], 5)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [2, 4, 5, 65, 6, 12, 14, 20, 22, 8, 66, 77, 14], 14)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 13], 10.5)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [2, 4, 5, 8, 87, 8, 6, 8, 10, 14, 20, 8, 2, 15, 8, 8], 8.0)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [3.5, 5.7, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 6.1], 7.2)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [2, 4, 5, 8, 6, 8, 10, 14, 20, 8, 2, 15, 8, 4], 8.0)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [2, 4, 5, 99, 8, 10, 5, 12, 14, 20, 22, 64, 6], 10)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [10, 9, 7, 9, 6, 4, 45, 83, 4, 3], 8.0)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [29, 10, 9, 8, 6, 5, 4, 3, 6, 4], 6.0)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [6, 4, 2, 8, 77], 6)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [2, 4, 5, 6, 7, 11, 8, 12, 13, 20, 8, 12, 2, 8, 11, 2], 8.0)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 83, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [2, 4, 5, 11, 8, 10, 12, 14, 20, 22, 8, 2, 8, 22], 9.0)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [10, 8, 7, 4, 6, 5, 71, 4, 3, 6, 6], 6)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [2, 4, 5, 99, 8, 10, 12, 14, 20, 22, 8, 6, 2, 20, 10], 10)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [2, 57, 5, 8, 6, 8, 10, 14, 20, 29, 8, 2, 8, 8], 8.0)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [2, 5, 6, 8, 21, 10, 11, 20, 13, 19, 22, 8, 2, 8], 9.0)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [2, 5, 6, 2, 10, 12, 14, 19, 23, 8, 2, 5], 7.0)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [65, 4, 5, 6, 8, 10, 12, 14, 20, 22, 6], 10)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [10, 9, 7, 6, 4, 45, 83, 4, 3, 3], 6.5)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [2, 4, 6, 6, 8, 5, 10, 14, 20, 22, 8, 2, 8, 4], 7.0)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [4, 5, 18, 11, 8, 10, 12, 20, 5, 2], 9.0)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [10, 3, 8, 6, 5, 4, 5, 3, 4, 5], 5.0)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [10, 3, 8, 17, 6, 37, 18, 4, 4, 6], 7.0)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [2, 5, 65, 6, 2, 8, 10, 12, 20, 14, 19, 23, 8, 2, 5], 8)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [9, 11, 0, 1, 2, 6, 8, 3, 15, 15, 11, 0], 7.0)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [7, 8, 7, 55, 6, 5, 7, 4], 7.0)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [2, 53, 5, 4, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5], 8.0)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [2, 5, 6, 8, 10, 12, 13, 19, 22, 8, 8, 8], 8.0)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [10, 65, 8, 6, 5, 3, 6], 6)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 2, 17, 12], 12.0)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [19, 18, 17, 16, 15, 14, 13, 12, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1, 18], 11)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [20, 19, 18, 17, 15, 14, 13, 12, 13, 10, 2, 9, 8, 7, 6, 4, 3, 2, 1, 1], 9.5)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [10, 9, 7, 7, 7, 4, 6, 5, 4, 3, 8, 7], 7.0)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [12, 1, 79, 12, 6, 8, 3, 15, 15], 12)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [2, 53, 5, 4, 6, 8, 10, 12, 19, 53, 8, 2], 8.0)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [39, 2, 3, 5, 6, 7, 8, 9, 11, 12, 49, 13, 14, 15, 17, 18, 19, 20, 3], 12)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 17, 20], 11.5)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [19, 18, 15, 14, 13, 12, 11, 9, 8, 7, 6, 5, 4, 95, 2, 6, 17, 6, 1, 15, 10], 10)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [3, 4, 5, 8, 14, 20, 22, 8, 2], 8)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [10, 8, 7, 4, 6, 5, 71, 4, 3, 6, 6, 71], 6.0)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [6, 5, 2, 77, 7, 53, 49, 49], 28.0)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [65, 4, 5, 6, 8, 10, 14, 20, 22, 6], 9.0)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [9, 20, 20, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 17, 18, 12], 12)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10], 5.0)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [2, 4, 5, 8, 6, 8, 10, 14, 20, 2, 15, 8, 4], 8)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [2, 4, 6, 8, 10, 12, 14, 5, 20, 22], 9.0)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [2, 5, 6, 16, 10, 12, 14, 19, 53, 8, 2, 5, 10], 10)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [2, 4, 65, 6, 8, 12, 14, 22, 8, 2, 14, 14], 10.0)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [10, 9, 8, 6, 5, 63, 5, 4, 3, 20, 8], 8)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [2.7, 3.8, 7, 13, 74], 7)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [13.0, 5.7, 108.3, 108.0001842492734, 6.1, 7.2, 10.0, 14.5, 16.8, 19.7, 6.1], 13.0)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [10, 3, 8, 69, 18, 4, 69], 10)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [2, 4, 6, 8, 12, 13, 14, 91, 20, 22, 10], 12)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 63, 13, 14, 15, 16, 17, 18, 19, 20], 11)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [10, 9, 7, 7, 7, 5, 4, 3], 7.0)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [1, 2, 3, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20], 10)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [10, 3, 8, 17, 6, 47, 4, 4, 3, 4, 10], 6)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [10, 8, 6, 5, 4, 11, 4, 8, 5], 6)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [2, 4, 99, 6, 8, 10, 14, 20, 22, 8, 2, 8, 63, 4], 8.0)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [2, 8, 5, 6, 8, 10, 12, 14, 19, 23, 2, 14], 9.0)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [15, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 11)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [2, 3, 5, 6, 59, 9, 11, 12, 49, 13, 15, 17, 18, 19, 20, 11], 12.5)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 4, 10, 10, 6], 5.0)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 17, 20], 11)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [10, 9, 2, 35, 74, 8, 5, 5, 63, 3, 3, 4], 6.5)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [4, 5, 6, 9, 20, 8, 10, 14, 21, 20, 22, 8, 2], 9)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [2, 4, 5, 11, 8, 10, 12, 14, 20, 22, 8, 2, 2, 8, 22], 8)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [2, 5, 6, 8, 10, 12, 13, 19, 79, 8, 8], 8)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [2, 53, 5, 4, 6, 73, 8, 10, 12, 14, 19, 53, 8, 2, 5], 8)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [2, 8, 5, 6, 8, 10, 12, 14, 19, 22, 14, 5, 8], 8)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [9.209631610320102, 3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 16.8, 19.7], 9.604815805160051)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 3, 5, 7, 9, 11, 20, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 81, 71], 51)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 17, 18, 19, 20, 13], 10)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [52, 1, 2, 5, 6, 8, 10, 53, 14, 19, 53, 2], 9.0)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [2, 5, 6, 8, 10, 12, 14, 19, 81, 22, 8, 12, 12], 12)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [3.5, 5.7, 6.1, 21.08302178845001, 7.2, 13.0, 14.5, 20.751071616864014, 19.7, 20.313196843325887, 6.1], 13.0)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [3.5, 4.972052479951237, 5.7, 4.656314960148508, 5.94681395028438, 14.5, 19.7, 7.2, 5.94681395028438], 5.94681395028438)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [2, 5, 6, 8, 10, 12, 9, 14, 31, 19, 22, 8, 12, 6], 9.5)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [2, 5, 21, 6, 8, 10, 12, 14, 19, 81, 22, 8, 12], 12)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [2, 4, 65, 5, 6, 8, 12, 6, 14, 20, 22, 8, 2, 4, 6, 6], 6.0)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [2, 8, 5, 59, 6, 8, 10, 12, 13, 19, 22, 8, 8, 8, 13], 8)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [9, 20, 20, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 7, 95, 6, 5, 4, 3, 17, 18, 12], 12.5)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [2, 5, 6, 33, 25, 12, 14, 20, 22, 5], 13.0)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [2, 4, 5, 6, 8, 9, 11, 12, 13, 14, 15, 16, 17, 20], 11.5)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [2, 5, 6, 8, 10, 12, 14, 19, 53, 8, 2, 5, 10, 53, 19], 10)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [10, 8, 4, 6, 5, 4, 3, 4, 4, 8], 4.5)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [2, 4, 5, 8, 6, 8, 10, 14, 20, 29, 8, 2, 8, 8, 2, 4], 8.0)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [2, 12, 6, 9, 8, 10, 12, 14, 19, 22, 8, 2, 6], 9)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [2, 4, 5, 6, 8, 10, 14, 20, 22, 8, 8, 83, 4], 8)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [2, 8, 5, 6, 8, 10, 12, 14, 23, 2, 14, 12], 9.0)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [10, 10, 9, 8, 7, 4, 6, 2, 6, 4, 3], 6)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [3.5, 5.7, 6.1, 13.0, 13.0, 14.5, 3.660183044477323, 19.7, 6.1, 5.7, 5.7], 6.1)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [10, 3, 8, 7, 17, 6, 5, 62, 4, 4, 8, 5, 5], 6)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [2, 5, 6, 33, 25, 12, 14, 20, 22, 5, 25], 14)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [10, 9, 7, 6, 4, 0, 45, 83, 3], 7)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [2, 77, 3, 5, 6, 8, 10, 12, 54, 14, 20, 22, 8, 3], 9.0)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [2, 5, 6, 8, 25, 43, 12, 14, 22, 5], 10.0)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [2, 5, 65, 35, 12, 14, 20, 22, 15, 8, 66, 77, 14], 15)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [2, 5, 6, 8, 10, 12, 14, 19, 23, 8, 2, 5, 8, 10], 8.0)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [10, 9, 8, 8, 4, 6, 5, 4, 3, 4], 5.5)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [3.5, 5.7, 6.1, 7.2, 10.0, 2.7, 13.0, 14.5, 16.8, 19.7], 8.6)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [10.12356677785131, 3.5, 10.0, 5.128879860111899, 108.3, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 19.7, 3.660183044477323, 6.1, 10.0], 10.0)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [2, 4, 5, 6, 8, 9, 11, 12, 13, 12, 14, 15, 16, 17, 20], 12)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [4, 6, 12, 14, 20, 20, 22], 14)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [1, 2, 3, 2, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 1, 2], 9)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [6, 4, 2, 17, 77], 6)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [20, 19, 18, 17, 16, 15, 14, 13, 11, 10, 9, 8, 7, 95, 6, 5, 4, 3, 2, 17], 12.0)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [2, 5, 6, 8, 25, 12, 14, 20, 22, 5, 6], 8)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [10, 9, 2, 74, 8, 6, 5, 63, 4, 33, 4], 8)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [10], 10)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [3, 3, 3, 3, 3, 3], 3.0)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [10, 20, 30, 40], 25.0)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [-10, -5, 0, 5, 10], 0)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [1.5, 2.75, -3.25, 4.0, 0.5], 1.5)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [10, 10], 10.0)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [10, 10, 10, 10, 10, 10], 10.0)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], 6)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [3.14, -3.14], 0.0)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27], 49)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27], 48.0)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [9, 11, 1, 2, 6, 8, 3, 15, 15, 2, 15], 8)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [9, 11, 1, 2, 6, 8, 3, 15, 2, 25], 7.0)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 2, 1, 7], 10.5)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [9, 11, 1, 2, 6, 8, 3, 15, 15, 3], 7.0)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [9, 11, 1, 2, 5, 6, 8, 3, 15, 15, 2, 15], 7.0)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 11.5)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 11.5)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [9, 11, 1, 2, 5, 6, 8, 3, 15, 15], 7.0)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [9, 11, 1, 2, 5, 17, 8, 3, 15, 15], 8.5)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4], 11)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [9, 11, 1, 2, 6, 73, 8, 3, 15, 2, 25], 8)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [20, 19, 51, 18, 17, 74, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 13.0)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [2.7, 7, 74, 108.3], 40.5)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8], 10.0)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [20, 19, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1], 11)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 7], 11)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7], 12.5)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27], 49)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [3.5, 6.1, 7.2, 10.0, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7], 12.75)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [10, 9, 8, 7, 6, 4, 4, 3], 6.5)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [9, 11, 1, 2, 6, 8, 3, 15, 15, 1, 15], 8)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 19.7, 7.2], 10.0)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [9, 11, 1, 2, 6, 8, 3, 4, 15, 15], 7.0)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 1, 6, 5, 4, 3, 2, 1, 7], 9.5)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [0, 0, 55, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [2.7, 13.0, 7, 13, 74, 3.8], 10.0)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 45, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 95, 97, 99, 27], 49)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [2.7, 7, 13, 74, 3.8], 7)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [20, 19, 18, 61, 16, 15, 14, 13, 12, 11, 10, 9, 8, 23, 6, 16, 4, 3, 2, 1, 7], 12)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1], 10.5)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [11, 1, 2, 6, 8, 3, 4, 15, 15], 6)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1, 16], 11.5)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [2, 3, 4, 5, 6, 7, 65, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 12)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [2, 3, 4, 5, 6, 65, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 4, 19, 20], 12)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99], 49)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [2, 4, 5, 6, 8, 83, 12, 14, 20, 22], 10.0)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [3, 5, 7, 9, 11, 13, 13, 15, 17, 19, 21, 45, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 49, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 95, 97, 99, 27], 49)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [0, 0, 55, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 4, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [2, 4, 6, 6, 8, 83, 12, 20, 22], 8)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 16.8], 8.6)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [3.5, 6.1, 7.2, 10.0, 7.2, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7], 12.5)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [3.5, 5.7, 6.1, 7.2, 9.002985377555673, 12.5, 13.0, 14.5, 16.8, 19.7, 7.2], 9.002985377555673)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 81, 9, 9, 9, 9, 9, 10, 10, 10, 10, 9], 5)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 19.7, 10.0], 10.0)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [9, 11, 1, 2, 6, 8, 3, 15, 15, 1, 15, 15], 8.5)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [2.7, 3.8, 7, 69, 74], 7)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 8], 10.5)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [20, 19, 95, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 17], 12)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [20, 19, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 7, 6, 4, 3, 2, 1], 11.5)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [0, 0, 55, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [20, 19, 18, 17, 16, 15, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 23, 18, 14], 12)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [11, 1, 2, 6, 8, 4, 73, 15], 7.0)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 7, 4, 3, 2, 1], 10.5)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16], 13)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [20, 19, 18, 17, 16, 15, 14, 13, 13, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 10.5)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0], 12.75)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 2, 37, 7], 11.5)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [2.7, 13.0, 7, 51, 3.8], 7)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27, 57], 51)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [3.5, 6.1, 5.7, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8], 10.0)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [10, 9, 8, 7, 6, 5, 4, 3, 3], 6)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [10, 2, 7, 6, 4, 4, 3], 4)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [20, 19, 18, 17, 16, 15, 89, 13, 12, 11, 10, 9, 7, 6, 16, 4, 3, 2, 1, 89], 12.5)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 14.42427393794269], 12.75)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [2.7, 13.0, 7, 8, 13, 74, 3.8], 8)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [20, 19, 18, 17, 16, 15, 14, 13, 13, 11, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 11)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [11, 5, 1, 2, 7, 8, 3, 4, 15, 15], 6.0)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55], 50.0)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [3.5, 6.1, 7.2, 13.0, 10.0, 4.136783373043628, 7.2, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7], 12.5)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [2.7, 7, 13, 75, 3.8], 7)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 0], 5.0)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 7, 4, 3, 2, 0, 7], 10)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [9, 11, 1, 2, 8, 3, 15, 15, 1, 15], 8.5)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [20, 19, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 7, 6, 4, 3, 2, 89], 13.0)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [2, 3, 4, 5, 6, 7, 65, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 4], 11)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [20, 19, 18, 17, 16, 15, 14, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 14], 11)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [9, 11, 1, 2, 17, 8, 3, 83, 16], 9)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [3.5, 6.1, 7.2, 9.803592607783843, 10.0, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 6.1], 11.25)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [2, 3, 4, 5, 6, 8, 65, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 4], 11)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1, 16, 67, 4], 11.5)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [3.5, 5.7, 6.1, 7.2, 9.002985377555673, 4.837062573049252, 12.5, 13.0, 14.5, 16.8, 19.7, 7.2], 8.101492688777837)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [2.7, 13.0, 7, 77, 8, 13, 74], 13.0)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 16.8, 12.5], 10.0)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [20, 19, 67, 18, 74, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1, 16], 12)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [10, 9, 8, 7, 5, 4, 3, 3, 9], 7)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 45, 25, 27, 16, 29, 31, 33, 35, 37, 39, 91, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 95, 97, 99, 27], 50.0)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [1, 3, 5, 7, 9, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55, 51], 51.0)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [11, 5, 1, 2, 7, 8, 3, 4, 15, 6, 15], 6)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [9, 11, 2, 6, 8, 3, 15, 15, 1, 15, 15, 8], 8.5)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4], 10.5)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [2, 4, 75, 6, 6, 8, 83, 12, 20, 22], 10.0)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [6, 13.0, 7, 13, 74, 3.8, 13], 13.0)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [3.5, 6.1, 10.0, 7.2, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 16.8], 13.0)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1, 17], 11)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 77, 8, 7, 6, 4, 3, 2, 1, 16], 13.0)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [3.5, 5.7, 8.697319710424937, 7.2, 10.0, 12.5, 11.133332587842302, 13.0, 16.8, 12.5], 10.566666293921152)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99], 51)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 2, 37, 7, 37], 12)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [0, 0, 55, 0, 23, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [10, 9, 14, 7, 6, 5, 4, 3, 7], 7)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [20, 19, 95, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 6, 16, 4, 3, 2, 1, 4, 17], 13.0)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [2, 4, 75, 6, 61, 6, 8, 83, 12, 20, 22], 12)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 14.42427393794269, 3.5], 12.5)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 10], 13)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [2.945266333073926, 2.7, 13.0, 7, 8, 13, 74, 3.8], 7.5)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [2, 4, 75, 6, 61, 6, 8, 83, 20, 22], 14.0)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [1, 3, 5, 7, 9, 13, 15, 17, 20, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55, 51, 3], 51)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [19, 18, 17, 16, 15, 14, 51, 12, 11, 73, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 3], 10.5)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 13, 11, 10, 9, 8, 7, 6, 17, 3, 2, 1, 16, 67, 4], 13.5)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [95, 20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 8], 11)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 25, 97], 51)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [9, 11, 1, 2, 91, 6, 8, 3, 15, 2, 15], 8)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [0, 0, 11, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [2.7, 3.8, 7, 69, 8, 74], 7.5)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [3.5, 6.1, 7.2, 9.803592607783843, 10.0, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 6.1, 12.5], 12.5)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [9, 11, 1, 2, 5, 17, 3, 15], 7.0)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [20, 51, 18, 17, 74, 16, 16, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 12)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [20, 19, 18, 17, 16, 15, 8, 27, 83, 11, 10, 9, 6, 4, 3, 2, 1], 11)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 8, 7, 7, 4, 3, 2, 0, 7], 9.5)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [9, 11, 1, 39, 6, 8, 3, 15, 15, 1, 15, 15], 10.0)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27], 48.0)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 7.575286371007363, 14.213498962327462, 19.7, 14.42427393794269, 3.5], 11.25)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 97, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 67, 87, 89, 91, 93, 95, 97, 99, 25, 97], 53)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 19, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99], 48.0)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [20, 19, 9, 18, 17, 16, 15, 14, 0, 27, 11, 10, 9, 8, 7, 7, 4, 3, 0, 7], 9.5)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [9, 11, 1, 2, 3, 15, 16, 1, 15], 9)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0, 13.0], 13.0)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [3.5, 6.1, 10.0, 12.5, 14.412035246301148, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 16.8], 14.312767104314304)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [3.5, 5.7, 6.1, 7.2, 7.606098776477131, 10.0, 12.5, 13.0, 14.5, 16.8, 7.575286371007363, 14.213498962327462, 19.7, 13.0, 14.42427393794269, 3.5], 11.25)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 17, 18, 19, 20, 16, 3, 17], 12.5)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [6, 13.0, 7, 13, 74, 4.490577919390011, 13], 13.0)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 6.1, 7.2], 7.2)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [20, 19, 18, 17, 16, 15, 14, 27, 12, 11, 10, 8, 7, 6, 4, 3, 2, 1, 18], 12)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [9, 1, 2, 6, 8, 3, 4, 15, 15], 6)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [6, 13.0, 7, 13, 74, 3.8, 13, 6], 10.0)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 89, 10, 9, 8, 6, 6, 4, 3, 2, 1], 11)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 81, 9, 9, 9, 9, 51, 10, 10, 10, 10, 9], 5)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 12.326952067299308, 14.5, 16.8, 14.213498962327462, 19.7, 14.42427393794269], 12.413476033649655)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [9, 11, 1, 2, 17, 8, 3, 15], 8.5)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 45, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 97, 99, 27], 48.0)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [3.5, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 14.47378456555137, 14.42427393794269], 13.606749481163732)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [9, 11, 1, 2, 5, 6, 8, 3, 15, 15, 2, 15, 9], 8)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [1, 3, 5, 7, 9, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55, 51, 47], 51)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [2, 2.7, 3.8, 7, 69, 8, 74], 7)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [20, 19, 18, 17, 16, 15, 25, 13, 12, 11, 10, 9, 8, 10, 7, 6, 5, 4, 3, 2, 1], 10)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 97, 7, 6, 16, 4, 3, 2, 1, 4], 11.5)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 80, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27], 49)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [3, 5, 9, 11, 13, 15, 17, 19, 21, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27, 57], 52.0)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [20, 19, 55, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 8], 10.5)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [2, 7, 6, 4, 4, 0], 4.0)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [3, 5, 7, 9, 11, 15, 17, 19, 21, 45, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 74, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 95, 97, 99, 27], 51)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99], 50.0)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [11, 1, 2, 17, 8, 3, 15, 15], 9.5)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [20, 19, 18, 17, 16, 15, 14, 0, 12, 11, 10, 9, 8, 7, 7, 4, 3, 2, 0, 7], 9.5)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 7, 14], 11.5)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [20, 19, 18, 17, 16, 95, 25, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 10.5)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [9, 11, 1, 2, 6, 8, 3, 15, 15, 2, 15, 15], 8.5)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [0, 0, 0, 0, 0, 1, 1, 11, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 10, 2, 8], 5)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [3.5, 5.7, 6.1, 7.2, 10.0, 12.326952067299308, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0, 13.0, 13.0], 13.0)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [3.5, 5.7, 6.1, 7.2, 10.0, 7.2, 12.5, 13.0, 16.8, 12.5], 8.6)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [3.5, 5.7, 6.1, 7.2, 7.606098776477131, 10.0, 12.5, 13.0, 14.5, 16.8, 7.575286371007363, 14.213498962327462, 19.7, 10.475285847069623, 14.42427393794269, 3.5], 10.23764292353481)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [20, 19, 18, 17, 16, 15, 14, 0, 12, 11, 11, 9, 8, 7, 7, 4, 13, 3, 2, 0, 7, 18], 11.0)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [2, 21, 3, 4, 5, 6, 65, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 4, 19, 20], 12.5)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [2, 4, 75, 6, 6, 8, 83, 12, 20, 22, 20], 12)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [3, 5, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 80, 83, 85, 87, 89, 91, 93, 95, 97, 27, 27], 48.0)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [2.7, 13.0, 7, 74, 3.8, 3.8, 2.7], 3.8)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [20, 18, 16, 15, 14, 51, 12, 11, 10, 9, 8, 97, 7, 6, 16, 4, 3, 1, 4], 11)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [3.5, 5.7, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0], 13.0)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [0, 0, 55, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 4, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 8], 5)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 10, 18], 13.5)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [6.1, 7.2, 10.0, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 6.1], 12.75)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [3, 5, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 73, 75, 77, 79, 80, 83, 85, 87, 89, 91, 93, 95, 97, 27, 27, 73], 48.0)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 10, 16], 13.5)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [20, 19, 18, 17, 16, 15, 25, 13, 12, 11, 9, 8, 10, 7, 6, 5, 4, 3, 2, 1], 10.5)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [9, 11, 1, 2, 5, 6, 8, 3, 15, 15, 3], 6)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [20, 19, 18, 17, 16, 15, 14, 27, 12, 11, 10, 8, 6, 4, 3, 2, 1, 19], 13.0)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [11, 29, 5, 1, 2, 7, 8, 3, 4, 15, 6, 15], 6.5)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [20, 19, 18, 17, 16, 15, 13, 12, 11, 10, 9, 8, 6, 5, 4, 3, 2, 1, 7], 10)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [20, 19, 18, 17, 16, 15, 14, 27, 12, 11, 10, 8, 8, 6, 4, 3, 2, 1, 18], 12)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 7.56717548263694, 4.136783373043628, 7.2], 7.56717548263694)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [3.5, 5.7, 6.1, 7.2, 7.606098776477131, 10.0, 12.5, 13.0, 14.5, 16.8, 7.575286371007363, 14.213498962327462, 19.7, 13.0, 14.42427393794269, 4.329525464598056], 11.25)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 79, 18], 14.5)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [0, 0, 55, 0, 0, 1, 1, 5, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 4, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [2.7, 13.0, 97, 51, 3.8, 2.7], 8.4)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 2, 7, 6, 16, 4, 3, 2, 1, 4, 18, 12], 11)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 11)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [1, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 10, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97], 50.0)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [3.5, 5.7, 6.1, 7.56717548263694, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 14.42427393794269], 12.5)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 15], 8)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [20, 19, 18, 17, 16, 15, 8, 27, 83, 11, 10, 9, 6, 4, 3, 2, 1, 16], 13.0)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 7, 4, 3, 2, 0, 7], 9.5)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [20, 19, 18, 17, 16, 15, 13, 12, 11, 9, 19, 8, 7, 6, 5, 4, 2, 1, 7], 11)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 4, 3, 2, 1, 16], 12)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [2, 3, 4, 5, 6, 7, 65, 9, 10, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 10, 16], 14)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 14], 8)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [20, 19, 18, 16, 15, 14, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1], 10.5)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [9, 11, 1, 2, 5, 6, 3, 15, 15], 6)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27], 49)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [0, 0, 55, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 4, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 9, 10, 10, 10, 8], 5)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [2.7, 13.0, 97, 51, 3.8, 2.7, 3.8, 51], 8.4)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 14, 15, 16, 17, 18, 19, 20, 16], 13.0)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [9, 11, 1, 2, 5, 17, 8, 3, 15, 99], 8.5)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 77, 7, 6, 10, 4, 3, 2, 1, 16], 12)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [20, 19, 16, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 7, 6, 4, 3, 2, 89, 11], 13.0)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [20, 19, 18, 17, 16, 15, 14, 13, 13, 11, 11, 10, 9, 8, 7, 5, 4, 3, 2, 1], 11.0)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [3.5, 5.7, 5.027102188026641, 7.2, 9.922115344671733, 12.5, 13.0, 14.5, 16.8, 19.7, 7.2], 9.922115344671733)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 1, 6, 5, 4, 3, 2, 1, 7, 9], 9)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [3.5, 5.7, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0], 13.0)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [3.5, 5.7, 5.027102188026641, 7.2, 9.922115344671733, 12.5, 13.0, 14.5, 16.8, 19.7, 7.2, 3.5], 8.561057672335867)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [9, 11, 33, 1, 2, 6, 73, 9, 3, 15, 2, 25], 9.0)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [10, 9, 8, 8, 7, 9, 6, 5, 4, 3], 7.5)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [3, 5, 7, 9, 11, 13, 13, 15, 17, 19, 21, 45, 25, 27, 16, 29, 73, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 49, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 95, 97, 99, 27], 49.0)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [3.5, 6.1, 7.2, 9.803592607783843, 10.0, 12.5, 13.0, 16.8, 14.213498962327462, 14.42427393794269, 6.1], 10.0)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [1, 9, 11, 1, 2, 6, 73, 8, 3, 15, 2, 25], 7.0)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [3.5, 6.1, 7.2, 10.0, 12.5, 13.0, 14.47378456555137, 108.3, 14.213498962327462, 19.7], 12.75)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [0, 0, 11, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.0)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [3.5, 6.1, 5.7, 7.2, 10.0, 12.5, 13.0, 9.803592607783843, 16.8], 9.803592607783843)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [10, 9, 8, 7, 6, 4, 4, 3, 7, 4], 6.5)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [9, 11, 1, 2, 6, 37, 71, 8, 3, 4, 15, 15], 8.5)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [2.7, 3.8, 1.9760728076587453, 7, 13, 74], 5.4)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [11, 1, 2, 6, 8, 3, 4, 15], 5.0)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [2.7, 3.8, 7, 69, 8, 74, 8, 2.7], 7.5)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [9, 11, 2, 6, 8, 3, 15, 15, 1, 15, 15, 17, 5, 8, 8], 8)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 25, 97, 91], 52.0)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [19, 18, 17, 16, 15, 14, 13, 12, 11, 9, 8, 7, 6, 16, 4, 3, 2, 1], 11.5)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [2, 87, 4, 5, 6, 8, 65, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 4, 20], 12.5)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [2, 4, 75, 6, 61, 6, 8, 83, 12, 20, 22, 2], 10.0)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [20, 19, 18, 17, 16, 14, 0, 12, 11, 10, 9, 8, 7, 4, 3, 2, 0, 7], 9.5)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [20, 19, 16, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 7, 6, 4, 3, 2, 89, 11, 17], 14)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [2, 4, 75, 6, 61, 6, 8, 83, 12, 20, 22, 2, 12], 12)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 31, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27, 57], 51)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [10, 9, 14, 7, 6, 5, 4, 47, 3, 7], 7.0)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [20, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 11)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [3.5, 6.1, 7.2, 9.803592607783843, 10.0, 12.5, 13.0, 13.881537995629861, 16.8, 14.213498962327462, 14.42427393794269, 6.1], 11.25)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [20, 19, 18, 61, 16, 15, 13, 13, 12, 12, 9, 9, 8, 23, 6, 16, 4, 3, 2, 1, 7, 4], 12.0)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 13, 11, 10, 9, 8, 7, 6, 17, 3, 2, 1, 16, 4], 13)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 14, 1, 1, 2, 9], 6)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 0], 5)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [2.7, 7, 13, 75], 10.0)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [20, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 7, 6, 4, 3, 2, 89], 12)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [3.5, 5.7, 14.412035246301148, 7.2, 10.0, 12.5, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 14.42427393794269, 3.5], 13.0)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [20, 19, 18, 16, 15, 14, 27, 11, 10, 8, 7, 6, 4, 3, 2, 1], 10.5)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [3.5, 5.7, 6.1, 7.2, 7.606098776477131, 10.0, 12.5, 13.0, 14.5, 16.8, 7.575286371007363, 14.213498962327462, 19.7, 13.0, 14.42427393794269, 13.0], 12.75)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [3.5, 5.7, 6.1, 7.2, 10.0, 6.620175473617561, 7.2, 12.5, 13.0, 16.8, 12.5, 6.1], 7.2)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 55, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99], 50.0)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [20, 19, 18, 17, 16, 15, 13, 14, 13, 13, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1], 11)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [2.7, 13.0, 7, 13, 74, 3.8, 7], 7)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [3.5, 5.7, 5.027102188026641, 7.2, 9.922115344671733, 12.5, 13.0, 4.3210540137065365, 14.5, 16.8, 19.7, 7.2, 3.5], 7.2)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 89, 15, 16, 17, 18, 19, 20, 16, 35, 79, 18], 15.5)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [20, 19, 18, 17, 16, 15, 14, 0, 12, 11, 10, 9, 8, 7, 7, 4, 3, 2, 0, 7, 11], 10)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [20, 18, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 8], 10.5)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [2, 3, 4, 5, 6, 8, 65, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 3, 4], 10.5)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 97, 57, 7, 6, 16, 4, 3, 2, 1, 4], 12)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [3.5, 5.7, 7.575286371007363, 7.2, 10.0, 12.5, 13.0, 16.8, 6.1, 6.1], 7.3876431855036815)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [1, 3, 5, 7, 9, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55, 51, 47, 35], 50.0)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 18, 39, 41, 43, 45, 47, 48, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 27, 63], 49.5)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [19, 18, 17, 16, 15, 14, 13, 12, 11, 9, 8, 7, 6, 16, 4, 3, 2, 1, 12], 12)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [0, 0, 11, 0, 0, 1, 1, 1, 1, 1, 2, 2, 37, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5.5)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [20, 19, 18, 17, 16, 15, 25, 13, 12, 11, 10, 9, 8, 10, 7, 6, 5, 4, 3, 25, 2, 1, 7], 10)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [20, 19, 18, 16, 15, 14, 27, 12, 11, 10, 9, 8, 7, 4, 3, 2, 1, 12], 11.5)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [10, 9, 8, 6, 4, 4, 3, 7, 4, 4], 5.0)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [2.7, 3.8, 7, 69, 8, 81, 74, 69], 38.5)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 6, 16, 4, 3, 2, 1, 7, 14], 11)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [20, 19, 18, 17, 16, 15, 13, 14, 13, 13, 11, 10, 9, 8, 6, 5, 4, 3, 2, 1], 12.0)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [9, 11, 1, 2, 6, 8, 3, 4, 15, 15, 6], 6)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [20, 19, 18, 17, 16, 15, 14, 0, 17, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1], 11)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [3.5, 6.1, 7.2, 13.0, 10.0, 4.136783373043628, 7.2, 12.4139453493653, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7], 12.45697267468265)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [20, 19, 18, 17, 16, 15, 14, 13, 13, 11, 11, 10, 9, 8, 7, 5, 4, 3, 2, 1, 18], 11)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [20, 19, 18, 17, 16, 15, 8, 3, 27, 83, 11, 10, 9, 6, 4, 3, 2, 1], 10.5)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 35, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55], 49)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [10, 9, 14, 7, 8, 5, 47, 3, 7], 8)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [3.5, 6.1, 10.0, 12.5, 14.412035246301148, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 16.8, 6.1], 14.213498962327462)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [9, 11, 33, 1, 2, 6, 73, 9, 3, 15, 35, 2, 25], 9)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [2, 3, 4, 5, 6, 7, 65, 9, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 10, 16], 14.5)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [20, 19, 51, 18, 17, 74, 16, 15, 14, 16, 51, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1], 13.0)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [11, 1, 2, 6, 8, 73, 15], 8)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [9, 11, 1, 2, 6, 8, 3, 15, 15, 2, 15, 15, 2], 8)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [2.7, 13.0, 7, 9, 74, 3.8], 8.0)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [11, 7, 20, 1, 1, 6, 8, 3, 4, 15], 6.5)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 66, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 25, 97, 91], 52.0)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [2.7, 7, 74, 108.3, 74], 74)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [2, 3, 77, 5, 7, 65, 9, 65, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 35, 10], 15)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 15, 16, 17, 18, 19, 20, 16, 35, 10, 16], 13)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [2.7, 7, 13, 74], 10.0)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [20, 19, 67, 18, 17, 15, 14, 0, 27, 12, 11, 10, 77, 8, 12, 6, 4, 3, 2, 1, 16], 12)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [9, 11, 2, 5, 10, 6, 3, 15, 15], 9)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 31, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 97, 99, 27, 57], 50.0)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 7, 4, 3, 2, 1, 17], 12)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [3.5, 5.7, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0, 7.2], 11.5)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [3.5, 5.7, 6.1, 7.2, 10.0, 12.93277368716042, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0, 13.0], 13.0)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [11, 1, 2, 6, 73, 15], 8.5)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 77, 8, 7, 6, 4, 3, 2, 1, -1, 16, 27], 13.0)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [0, 0, 11, 0, 0, 1, 1, 1, 1, 1, 2, 2, 37, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 37, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 6.0)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 11, 9, 8, 7, 6, 6, 16, 4, 3, 2, 1, 7, 14], 11)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 11, 9, 8, 7, 6, 6, 16, 4, 3, 2, 1, 7, 14, 7, 12], 11)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 14, 1, 1, 9, 2, 9, 2], 6)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 45, 25, 27, 16, 29, 31, 33, 35, 37, 39, 91, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 65, 93, 95, 97, 99, 27, 45], 49)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [20, 19, 18, 17, 16, 15, 14, 97, 27, 12, 11, 10, 8, 7, 6, 4, 3, 2, 1, 18], 13.0)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [0, 0, 55, 0, 0, 1, 2, 5, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 4, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [3.5, 5.7, 6.1, 7.2, 10.0, 12.5, 13.0, 16.8, 10.0], 10.0)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [11, 7, 20, 1, 1, 53, 8, 3, 4, 15], 7.5)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 15], 11.5)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [20, 8, 51, 18, 17, 74, 16, 16, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1], 11.5)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [20, 19, 67, 18, 17, 16, 8, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 1, 16, 67, 4], 11)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [9, 11, 1, 2, 3, 15, 16, 1, 15, 1], 6.0)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [0, 0, 11, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 7, 9, 9, 9, 9, 9, 74, 10, 10, 10, 10], 5.0)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [9, 1, 2, 6, 37, -1, 71, 8, 3, 4, 15, 15], 7.0)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 14, 1, 1, 2, 9, 1], 5.0)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [3.8, 1.9760728076587453, 7, 13, 74, 13], 10.0)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [20, 19, 18, 17, 16, 15, 14, 11, 27, 12, 11, 10, 9, 8, 7, 7, 4, 3, 2, 0, 7], 11)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [20, 19, 67, 18, 17, 16, 15, 14, 0, 7, 27, 12, 11, 10, 77, 8, 7, 6, 1, 4, 3, 2, 1, 66, 16, 27], 13.0)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [20, 19, 18, 17, 16, 14, 27, 12, 11, 10, 8, 7, 6, 4, 3, 2, 1, 18], 11.5)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [9, 11, 2, 6, 37, 71, 8, 3, 4, 15, 15], 9)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [2.7, -1, 74, 108.3, 74], 74)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [20, 19, 18, 17, 16, 15, 8, 14, 51, 12, 11, 10, 9, 8, 7, 6, 17, 4, 3, 2, 1, 4], 10.5)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 31, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 16, 93, 97, 99, 27, 57], 48.0)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [20, 19, 18, 17, 16, 15, 14, 51, 12, 11, 10, 9, 8, 7, 6, 16, 4, 3, 2, 1, 4, 8, 16], 11)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 81, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 66, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 25, 97, 91], 54.0)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [3.5, 6.906137655178807, 6.1, 7.2, 10.0, 3.1081725885917266, 7.2, 12.5, 13.0, 16.8, 12.5], 7.2)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93, 95, 97, 99, 25, 97, 91, 49], 51)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [3.6937336190229844, 6.1, 7.2, 10.0, 13.0, 14.47378456555137, 108.3, 14.213498962327462, 19.7, 108.3], 13.606749481163732)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [3.5, 6.1, 7.2, 13.0, 10.0, 4.136783373043628, 7.2, 12.5, 13.0, 16.8, 14.213498962327462, 19.7], 11.25)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [20, 19, 18, 17, 14, 16, 15, 14, 27, 12, 11, 10, 9, 7, 6, 4, 3, 2, 1], 12)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [20, 19, 16, 18, 17, 16, 15, 14, 27, 12, 11, 10, 9, 7, 47, 6, 4, 3, 2, 89, 11], 14)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [3.5, 6.1, 7.2, 9.803592607783843, 10.0, 12.5, 13.0, 5.657718598667383, 13.881537995629861, 16.8, 14.213498962327462, 14.42427393794269, 6.1], 10.0)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [2, 4, 75, 6, 61, 6, 83, 20, 22], 20)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [20, 19, 18, 17, 16, 15, 14, 51, 12, 81, 11, 10, 9, 8, 97, 57, 7, 6, 16, 4, 3, 2, 1, 4, 16, 12], 13.0)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [0, 0, 55, 0, 0, 1, 2, 5, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 4, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 9, 6], 5)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [2.945266333073926, 3.9717541945283297, 13.0, 7, 8, 74, 3.8], 7)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [20, 19, 18, 17, 16, 15, 14, 13, 13, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1], 11)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10], 5)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [9, 11, 1, 2, 6, 8, 3, 18, 15, 15, 1, 15, 15], 9)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [3.5, 6.1, 7.2, 9.803592607783843, 10.0, 12.5, 5.657718598667383, 13.881537995629861, 16.8, 14.213498962327462, 14.42427393794269, 6.1, 9.803592607783843, 3.5], 9.803592607783843)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [2.7, 13.0, 8, 74, 3.8], 8)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [3.5, 5.7, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 14.213498962327462, 19.7, 13.0, 7.2, 16.8], 13.0)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 16, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 41, 89, 91, 93, 95, 97, 99, 27], 47)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [3.5, 5.7, 6.1, 7.2, 10.0, 14.42427393794269, 12.5, 13.0, 16.8, 12.5], 11.25)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [0, 0, 11, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10], 5)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [20, 19, 18, 17, 16, 15, 14, 13, 13, 11, 11, 10, 9, 8, 7, 5, 4, 3, 2, 1, 18, 3, 9], 11)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [2.7, 13.0, 7, 77, 8, 13, 74, 13], 13.0)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [2, 3, 4, 5, 6, 7, 65, 9, 10, 12, 13, 14, 15, 17, 18, 19, 20, 16, 2], 12)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [3.5, 5.7, 5.027102188026641, 7.2, 9.922115344671733, 12.5, 14.5, 16.8, 19.7, 7.2, 3.5], 7.2)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 14, 1, 1, 9, 1], 6)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 11, 9, 8, 7, 6, 6, 16, 4, 3, 2, 1, 7, 14, 7, 12, 16], 11.5)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [0, 0, 11, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 75, 3, 3, 5, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 9], 5.0)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [9, 11, 1, 2, 92, 6, 8, 4, 15, 2, 15, 6], 7.0)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [3.5, 6.1, 7.2, 13.0, 10.0, 4.136783373043628, 12.4139453493653, 12.5, 13.0, 14.47378456555137, 16.8, 14.213498962327462, 19.7], 12.5)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [20, 19, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 9, 8, 7, 6, 4, 3, 2, 3], 10.5)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [9, 11, 1, 2, 5, 3, 47, 15, 15, 5], 7.0)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [3.5, 5.7, 8.697319710424937, 7.2, 5.913667772046774, 10.0, 12.5, 11.133332587842302, 13.0, 16.8, 12.5], 10.0)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [2, 4, 75, 19, 6, 61, 6, 8, 83, 20, 22], 19)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [20, 19, 18, 17, 16, 15, 13, 14, 13, 3, 13, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 15], 11)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [3.5, 5.7, 6.1, 7.2, 9.002985377555673, 4.837062573049252, 12.5, 13.0, 14.5, 16.8, 19.7, 19.7, 7.2], 9.002985377555673)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [13.407092269148752, 3.5, 5.7, 6.1, 7.2, 7.606098776477131, 10.0, 12.5, 13.0, 14.5, 16.8, 7.575286371007363, 7.083773361754937, 14.213498962327462, 19.7, 13.0, 14.42427393794269, 13.0], 12.75)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [2.7, 15, 74, 108.3, 74], 74)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [3.5, 6.1, 16.68010840495699, 7.2, 10.0, 12.5, 13.0, 16.8, 12.5], 12.5)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [9, 11, 1, 2, 6, 8, 3, 15, 15, 2, 15, 2], 7.0)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [20, 19, 18, 17, 16, 15, 8, 14, 51, 12, 11, 10, 9, 8, 7, 6, 17, 4, 4, 3, 2, 1, 4], 10)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [20, 19, 18, 16, 15, 14, 27, 11, 10, 8, 7, 6, 4, 3, 2, 1, 6, 7], 9.0)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [83, 20, 31, 19, 18, 17, 16, 15, 13, 14, 13, 13, 11, 10, 9, 8, 6, 5, 4, 3, 2, 1], 13.0)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [20, 19, 67, 18, 17, 16, 15, 14, 0, 27, 12, 11, 10, 77, 5, 8, 3, 7, 6, 4, 3, 2, 1, 16], 11.5)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [10, 9, 8, 7, 6, 3, 4, 4, 3], 6)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [20, 20, 18, 17, 16, 15, 8, 27, 83, 11, 10, 9, 6, 4, 3, 2, 1, 16], 13.0)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [9, 11, 1, 2, 91, 6, 8, 4, 15, 2, 14, 1, 1, 9, 2, 65, 9, 2], 7.0)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [2.7, 3.8, 7, 8, 81, 75, 69], 8)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [2, 4, 75, 6, 6, 8, 83, 12, 20, 22, 22], 12)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [10, 2, 7, 3, 6, 4, 4, 3, 7], 4)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [9, 11, 0, 2, 6, 8, 3, 15, 15, 0], 7.0)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [12.4139453493653, 3.5, 6.1, 10.0, 12.5, 14.412035246301148, 14.47378456555137, 16.8, 14.213498962327462, 19.7, 16.8], 14.213498962327462)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [20, 19, 18, 77, 16, 15, 14, 27, 12, 11, 10, 8, 8, 6, 4, 3, 71, 1, 18, 8], 13.0)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [20, 8, 51, 18, 17, 74, 16, 16, 14, 51, 12, 11, 10, 9, 8, 7, 16, 4, 3, 2, 1], 12)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [9, 9, 8, 8, 7, 9, 18, 6, 5, 4, 3, 6], 7.5)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [1, 3, 5, 7, 9, 13, 15, 17, 19, 21, 23, 25, 91, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 85, 87, 89, 91, 93, 95, 97, 99, 55, 51], 51)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 87, 89, 91, 93, 95, 97, 99], 49)
    puts "ok 998 HEP_OK_TOKEN"
    check(999, [3.5, 5.7, 6.1, 7.2, 10.0, 13.0, 14.5, 16.8, 19.7, 13.0, 7.2], 10.0)
    puts "ok 999 HEP_OK_TOKEN"
  end
end
