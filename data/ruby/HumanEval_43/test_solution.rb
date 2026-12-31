require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
      got = pairs_sum_to_zero?(numbers)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, [1, 3, 5, 0], false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 3, -2, 1], false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 2, 3, 7], false)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [2, 4, -5, 3, 5, 7], true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [1], false)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [-3, 9, -1, 3, 2, 30], true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [-3, 9, -1, 3, 2, 31], true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [-3, 9, -1, 4, 2, 30], false)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [-3, 9, -1, 4, 2, 31], false)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [0, 0], true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [0, 1, -1], true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [1, -1], true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [1, -1, 0], true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [2, 4, -2, -4], true)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [2, 4, -2, -4, 0], true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [2, 4, -2, -4, 6, -6], true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [-2, 2, -4, 4], true)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [], false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [2, 3, 4, 5, -9], false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [2, -4, 4, -2], true)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [2, 4, -2, -4, -2], true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [2, -4, 5, 4, -2, -4, 6, -6, 2], true)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [0], false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [2, 4, -4, 6, -6], true)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [2, 4, -2, -4, 1, -2], true)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [2, 4, 5, -4, 5], true)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [2, 4, -4, 6, -9], true)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [2, -4, 4], true)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [2, 5, 4, -2, -4, 6, -6, 2], true)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [2, 4, -2, -4, 1, -2, -2], true)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [-2, 2, -4], true)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [-1, 75, -2, -6, -1, 26, -54], false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [0, 0, 0], true)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [-2, 2, -4, 75, 4, 4], true)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [2, 3, -2, -4, 0], true)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [0, 1], false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [2, 3, 0, 0], true)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [5, 2, -4, 4], true)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [2, 4, 5, -4, 5, 4], true)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [-2, -1, 6, 75, 4, 4], false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [-2, -4, 2, -4], true)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [2, 3, 4, 5, -9, 3], false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [1, 1, 1, 1, 0, 0], true)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [-2, -4], false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [-2, 75, -2], false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [2, 2, 4, 5, -4, 5], true)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [-54, 5, 4, -2, -4, 6, -6, 2], true)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [-54, 5, 5, 4, -2, -4, 6, -6, 2, 2], true)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [-4, 5], false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [2, 5, 4, -4, 6, -6, 2, 2], true)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [2, 4, -2, -4, 1, -2, 1], true)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [2, 3, 0], false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [2, 3, 4, 5, -9, 3, -9], false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [1, 1, 1, 1, 0, 0, 1], true)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [2, -4, 5, 4, -2, 6, 75, 2], true)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [2, 3, -4], false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [-4, 5, -4], false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [5], false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [2, 4, 5, -9, 3], false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [-6, -54, 5, 4, -2, -4, 6, -6, 2], true)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [-2, 2, 1, -4, 4], true)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [2, 4, -4, 0], true)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [2, 3, -2, 0], true)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [2, 4, 5, -9, 3, 4], false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [-2, -1, 6, 75, 4, 4, 75], false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [2, -4], false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [2, 4, -2, -4, -3], true)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [-4, 5, -3, -4, -4], false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [0, 0, -1], true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [-1], false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [-2], false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [2, 6, 4, -2, -4, 6, -6, 2], true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [2, 4, -4, -5, 0, 2], true)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [0, 0, -1, 0], true)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [-4, 5, -4, -4], false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [0, 1, 0, 1, 1, 1, 0, 0, 1], true)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [-2, 75, 75], false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [2, 6, 4, -2, -4, 6, -6, 2, -4], true)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [5, 5, 2, -4, 4], true)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [2, -2, -6, 0, 2], true)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [-2, 75, 75, -2], false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [-2, 2, 1, 1, -4, 4], true)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [2, 2, 4, -4, 5], true)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [2, 6, 4, -2, -4, 6, -6, 2, -4, 6], true)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [2, 4, 5, -9], false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [5, 2, 4, -4, 5, 4], true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, 1, 1, 0, 0, 0, 1], true)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [1, -54, -1], true)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [2], false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [-1, 75, -2, -6, -1, 26, -54, 75], false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [2, 3, 4, -9, 3], false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [2, 3, -8, 4, 2, -9, 3], false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [-2, -2, 26], false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [-1, 5], false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [5, 5], false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [26, -2, 2, -4], true)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-2, 2, 1, -4, -4, 4], true)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [2, 4, 6, -4, 5, 4, 4], true)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [-4, 5, -2, -3, -4, -4], false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-2, 0, -4], false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [2, 6, 4, -2, 6, -6, 2, -4, 6], true)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [4, -2, -4], true)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [-4, 5, -3, -4, -4, 5], false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [-4], false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [2, 6, 4, 3, -4, 6, -6, 2, -4, -4], true)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -5], true)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [1, 2, 3, -1, -2, -3, -4, -5, 6, 7, 8, 9, -6], true)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1], true)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [10, -10, 5, -5, 3, -3, 1, -1], true)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [0, 0, 0, 0, 0, 0, 0, 0], true)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [-100, 50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10], true)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 2, 3, 4, 5, 6, -7, -8, -9, -10, -11, -12], false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [10, -5, 7, 3, -4, -1, 0, -6, -9, 2, 14], false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 2, 3, -70, 5, 6, -7, -8, -9, -10, -11, -12, 5], false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [10, 5, -5, 3, -3, 2, -1], true)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [10, -2, -10, 5, -5, 3, -3, 1, -1], true)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 2, 3, -70, 5, 6, -7, -8, 6000, -10, -11, -12, 5], false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [10, 5, 3, 5000, -3, 2, -1, 2], true)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [3, 10, 5, -5, 3, -3, 2, -1, 3], true)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [1, 2, 3, -70, 5, 6, -5000, -7, -8, 6000, -10, -11, -12, 5, -8], false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [0, 0, 0, 0, 0, 0, -1, 0, 0], true)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 2, 3, -70, 5, 6, -7, -8, 6000, -10, -11, 5000, 5], false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [10, -2, 5, 5, -5, 3, -3, 1, -4], true)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [0, 1, 0, 0, 0, 0, 0, 0, -1, 0, 0], true)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [1, 1, 50, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [10, -5, 7, 3, -4, -1, 0, -9, 2, 14], false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [0, 1, 0, 0, 0, 100, 0, 0, 0, -1, 0, 0, -1], true)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [10, -2, 5, 5, -5, 3, -3, 1, -4, -2], true)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [3, 10, 5, -5, 3, -3, 2, -6, -1, 3, 5], true)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [3, 10, 5, -5, -3, -6, -1, 3, 5], true)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [3, 10, 5, -5, 3, -3, 2, -6, -1, 3, 5, 3], true)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [1, 1, 50, 1, 1, 2, 1, 1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 2, 3, -70, 5, 10, -7, -8, 6000, -10, -11, -12, 5], true)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, 2, 3, 2, -70, 5, 6, -5000, -7, -8, 6000, -10, -11, -12, 5, -8], false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [0, 0, 0, 0, 0, 0, 0, 1, 0, 0], true)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -4, -3, -2, -1], true)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [3, 10, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3], true)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, -2, 1, 1, 1, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [0, 0, 0, 0, 0, 0, 1, 0, 0, 9000, 0], true)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [3, 10, 5, -5, 3, -3, 2, 7000, -1, 3, 6], true)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [1, 2, 3, -70, 5, 10, -7, -8, 6000, -10, -11, -12], true)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [0, 5, 1, -1, -2, 3, -3, 4, -4, 5, -5, -2], true)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [10, 5, -5, 2, -3, 2, -1], true)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [10, 3, 5000, -3, 2, -1, 2], true)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [0, 1, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, 0, -1], true)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [1, 2, 3, -70, 5, -9, -13, 10, -7, -8, 6000, -10, -12, 5], true)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [3, -6000, 5, -5, 3, -3, 2, -1, 3], true)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [1, 2, 3, -70, 5, -9, -13, 10, -7, -8, 6000, -10, -12, 5, -9], true)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [10, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3], true)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [1000, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [10, -2, -10, 5, -5, 3, -3, 1, 30, -1, -1], true)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [10, -5, 7, 3, -4, -1, -9, 2, 14], false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [0, 0, 0, 0, 0, 1, 0, 0, 9000, 0, 0], true)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, -2, 1, 1, 1, 10000, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [3, -6000, 5, 3, -3, 2, 2, -1, 3], true)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [1, -2, 1, 1, 1, 10000, 2, 1, 1, -1, 80, -1, -2, -1, -1, -2], true)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [10, -2, 5, 5, -5, 3, -3, 1, -4, -2, 10], true)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [1, -2, 1, 1, 1, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1, -1], true)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 2, 3, -70, 5, 6, -7, -8, 6000, -10, -12, 5000, 5, 5], false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [10, 5, 3, 5000, -3, -30, 2, -1, 2, -3], true)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [1, -2, 1, 1, 1, 10000, 2, 1, 1, -1, 80, -1, -2, -2, -1, -1, -2], true)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [9, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3], true)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [11, 90, 3, 5000, -3, 2, -1, 2], true)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, 1, 6, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [1, 1, 1, 1, 1, 5, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [1, 2, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8], false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [10, 4, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3], true)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [0, 1, 0, 0, 0, 0, 0, 1, 0, 0], true)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [1, -2, 1, 1, 1, 10000, 1, 1, 1, -1, 80, -1, -1, -2, -1, -1], true)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [1, 2, 3, -70, 5, -9, 10, -7, -8, 6000, -10, -12, 5, -9, -70], true)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [1, 1, 50, 1, 1, 80, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [0, 1, 7000, -1, 0, 0, 100, 0, 0, 0, -90, -1, 0, 0, -1], true)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, -10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8], false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [1, 2, 3, 5, 10, -7, -8, 6000, -10, -11, -12], true)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [10, 4, 5, -5, 3, -3, -12, -7, -1, 3, 5, 3], true)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [0, 1, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, -1], true)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [0, 1, -1, -2, 3, -3, 4, -4, 5, -5], true)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [1, 2, 3, -69, 5, 10, -7, -8, 6000, -10, -11, -12], true)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [1, -2, 1, 1, 1, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [0, 1, 0, 0, 0, 0, 1, 0, 0], true)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [9, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3, -5], true)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [1, -2, 1, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [1, -2, 1, 1, 1, 10000, 2, 1, 1, 8, -1, 80, -1, -2, -2, -1, -1, -2], true)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [1, 3, -70, 5, -9, 10, -7, -8, 6000, -10, -12, 5, -9, -10], true)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [3, 10, -5, 3, 4, -3, 2, -1, 3, 3], true)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [9, 5, -5, 3, -3, -6, 3, 5, 3, -5], true)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [1, -2, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, 1], true)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [0, 1, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, 0, -1, 0], true)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [1, 3, -70, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1000], true)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [10, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2], true)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [10, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2, 10], true)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [1, -2, 1, 1, 1, 10000, -5, 2, 1, -1, 80, -1, 9000, -1, -1, -1, -1], true)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [10, 10, -2, -10, 5, -5, 3, -3, 1, -1], true)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [2, 2, 3, -70, 6, -8, -9, -10, -11, -12, 5], false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [9, 5, 3, -3, -12, -6, 3, 5, 3], true)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [0, 1, 0, 0, 100, 0, 0, 0, -1, 0, -1, -1, 0, 1], true)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -8, -7, -6, -4, -3, -2, -1], true)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [1, 2, 3, -70, 5, -9, 9, -7, -6000, 6000, -10, -12, 5, -9, -70], true)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [10, -2, 5, 4, -5, 3, -3, 4000, 1, -2, 10], true)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [3, 10, -5, 3, 4, -3, 2, 10, 3, -1, 3, -1000, 3], true)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [1, -2, 1, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, 80, 1], true)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [1, 3, -70, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1000, -9, 5], true)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [9, 5, 3, -9, -3, -12, -1, 3, 5, 3, -5], true)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [10, -2, 5, -5, 3, -3, -3, 1, -4, -2], true)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [10, -2, 5, 4, -5, 3, -3, 4000, 1, -2, 10, 5], true)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [4, 1, -2, 1, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, 80, 1], true)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [1, 2, 3, -70, 5, -9, -100, -7, -8, 6000, -10, 2000, 5, -9, -70], false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [1, -2, 1, 1, 1, 10000, 2, 1, 1, 8, -1, 10000, 80, -1, -2, -2, -1, -1, -2], true)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [3, 10, 4, 5, -5, 3, -3, 2, -6, -1, 2, 5], true)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [3, 5, -5, 3, -3, 2, 7000, -1, 3, 6], true)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, -10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8, 3], false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [10, -2, 5, -5, 3, -3, -3, 1, -4, -2, -2, -2, -5], true)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [3, 10, 5, -5, -3, -1, 3, 5], true)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [0, 1, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 0], true)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [9, 5, 3, -9, -3, -12, -1, -10, 5, 3, -5], true)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [9, 5, 3, -3, -12, -6, 5, 3], true)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [3, -6000, 5, 3, -3, 2, -1, 2], true)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [1, 2, 3, -70, 5, -12, -9, -100, -7, -8, 6000, -10, 2000, 5, -9, -70], false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [-8, 1, 2, 3, -70, 5, -7, -8, 6000, -10, -11, 5000, 5], false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [1, -2, 1, 1, 1, 10000, 2, 1, 1, 8, -1, 80, -1, -2, -1, -1, -2], true)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [11, 90, 3, 5000, -3, 1, 2, -1, 2], true)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [4, 1, -2, 1, -3, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, 80, 1], true)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [0, 1, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 0, 1], true)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, 1, 6, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [9000, 1, 2, 3, -70, 5, 10, -7, -8, 6000, -10, -11, -12, 5], true)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [3, 10, 5, -70, -5, 3, -3, -12, -6, -1, 3, 5, 3, 3], true)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [3, 10, 5, -5, 3, -3, 2, -6, -1, 3, 5, 3, -1], true)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [81, 1, -2, 1, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, 80, 1], true)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [9, 5, 3, -9, -3, -12, -1, 3, 5, 3, -9], true)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [4, 1, -1, 1, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, 80, 1], true)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [10, -2, 5, 4, -5, 3, 11, -3, 4000, 30, 10], true)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, 1, 50, 1, 1, 2, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [1000, -1000, 2000, -2000, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 2, 3, 4, 5, 6, -7, -8, -10, -10, -3, -11, -12], true)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [7, 1, 1, 6, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [1, 2, 3, 3, 5, -7, -8, -9, -10, -11, -12], false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -8, -7, -7, -4, -3, -2, -1], true)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [1, 2, 3, 2, -70, 5, 6, -5000, -7, -8, 6000, -10, -11, -12, 5, -8, -12], false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [1, -2, -50, 1, 80, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1, -1], true)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [1, -2, 1, 1, 1, 10000, -10000, 2, 1, 1, 8, -1, 80, -1, -2, -2, -1, -1, -2], true)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [1, 1, 50, 1, 2, 2, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [1, 1, 50, 1, 1, 2, 1, 1, -1, -1, -1, 0, -1, -1, -1, -1], true)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [0, 1, 7000, -1, 0, 0, 100, 0, 0, 0, -90, -1, 0, -1], true)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [0, 1, 7000, 0, -1, 0, 100, 0, 0, 0, -1, 0, 0, -1, 0], true)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [99, 0, 1, 0, 0, 100, 0, 0, 0, -1, 0, -1, -1, 0, 1, -1, 1], true)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [10, 5, -5, -3, -12, -1, 3, 5], true)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [1, 3, 99, -70, 5, -9, 10, -7, -8, 6000, -10, -12, 5, -9, -10], true)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [-8, 1, 2, 3, -70, 5, -7, -8, 6000, -10, -11, 5], false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [3, 10, 5, -5, 3, -3, -6, -1, 3, 5, 3], true)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [9, 5, 3, -9, -12, -12, -1, 3, 5, 3, -9], true)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [1, 3, 99, -70, 5, -9, 10, -7, -8, 6000, -10, -12, 5, -9, -10, 99], true)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10], true)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [9, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3, 3], true)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [1, -10, 3, -70, 6, -5000, -7, -8, 6000, -11, -12, -8, 3], false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [10, -2, 5, 3, -3, 1, -2, 10], true)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [10, 5, -5, -12, -3, 2, -1, 5], true)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [1001, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [1000, -1000, 2000, -2000, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -4, 8000, -8000, 9000, -9000, 10000, -10000, -1000], true)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [11, 3, 5000, -3, 2, -1, 2], true)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [1, 2, 3, -70, 5, -9, 9, -6000, 6000, -10, -12, 5, -9], true)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, 9], true)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [-10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8], false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [10, -10, 5, -5, 3, 1, -1], true)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [0, 0, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 0, 1], true)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [9, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3, -5, -12], true)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, 2001, -9000, 10000, -10000], true)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [4, 1, -2, 1, 1, 1, 10000, -5, 2, 1, -1, 80, -1, -1, -1, -1, -1, 1, -2], true)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [3, 10, 5, -5, 4, 3, -3, 2, -1, 3, 5, 3], true)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [5, 10, 4, 5, -5, 3, -3, -12, -7, -1, 3, 5, 3], true)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [1, -10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8, 3, 1], false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [3, -70, 5, -9, 10, -7, -8, 6000, -10, -12, 5, -9, -10, -9], true)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [1, 2, 4, 5, 6, -7, -8, -9, -10, -11, -12], false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [0, 0, 0, 0, 0, 0, -1, 0], true)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [0, 1, 7000, -1, 0, 0, 100, 0, 0, 0, -90, -1, 0, 0, -1, -1], true)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [10, 5, -5, -3, -12, -1, 3, 5, -3], true)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [10, -2, 5, -2, -5, 3, -3, -3, -4, -2], true)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, 9, 7], true)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [0, 0, 0, 0, 0, 0, 1, 0, 0, 9000, 0, 0], true)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [10, 4, 5, -5, 3, -3, -12, -1, 3, 5, 3, 3], true)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -5], true)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [1, 3, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1000, -9, 5], true)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [5, -5, -3, -12, -1, 50, 3, 5, -3], true)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -8, -7, 81, -4, -3, -2, -1], true)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [0, 0, 0, 0, 0, 1, 0, 0, 9000, 0], true)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [10, 5, 3, 5000, 5000, -3, 2, -1, 2, 5000], true)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [3, 10, 5, -5, 3, -4, -6, -1, 3, 5, 3, 5], true)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [10, 4, 5, 8000, -5, 3, -3, -12, -6, -1, 3, 5, 3, 10, -12], true)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -8, -7, -7, -4, -4, -3, -2, -1], true)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [1, 2, 3, 4, 5, 6, -7, -8, -10, -10, -3, -11, -12, 4], true)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [10, -50, -3, 3, 1, -2, 10], true)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -5, -1], true)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [3, 10, 5, -5, 4, 3, -3, 2, -1, 3, 6, 3], true)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [9, 5, 3, 5, -9, -3, -12, -1, 3, 5, 3, -5], true)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [1001, -1000, 2000, -2000, 3000, 81, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [0, 1, 7000, -1, 0, 0, 0, 0, 0, -90, -1, 0, 0, -1, -1], true)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [1, 3, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1000, -9, 5, -9], true)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [10, -2, 5, 3, -2, 10], false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [1, 2, 3, 5, -12, -9, -100, -2000, 6000, -4, 2000, 5, -9, -70], true)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [1, 3, -70, 5, 10, -7, -8, 6000, -10, -11, -12, 5, 1], true)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8000, -9000, 10000, -10000], true)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [0, 0, 0, 0, 0, 1, 0, 0], true)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [1, 1, 50, 1, 1, 80, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [10, 4, 5, 8000, -5, 3, -3, -12, -6, -1, 3, 2001, 5, -6000, 10, -12], true)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [1, 1, 3000, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, 2, -1, -1], true)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [2, 2, 3, -70, 5, -9, -13, 10, -7, -8, 6000, -10, -12, 5, -10], true)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [-4, 10, 5, 3, 5000, -3, -30, 2, -1, 2, 0, -6, -3], true)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [9, 5, 3, -9, -3, -12, -1, 3, 5, 3, -9, -3], true)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [1, -10, 3, -70, 6, -5000, -7, -8, 1, 6000, -10, -11, -12, -8, 3, 1, -5000], false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [3, 10, 5, -70, 10, 3, -3, -12, -6, -1, 3, 5, 3, 3], true)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [0, 1, -1, 2, -2, 3, -3, 4, -4, -5], true)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [-11, 50, 1, 1, 80, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [4, 1, -2, 1, -3, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, -2, 81, 1], true)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [10, 5, -5, 2, -3, 2, 0], true)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 2, 3, -70, 5, 6, -7, -8, 6000, -10, -11, 5000, 5, -11], false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [81, 1, -2, 1, 1, 1, 10000, -5, 2, 1, 1, -1, -1, -1, -1, -1, -1, 80, 1, 1], true)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [3, -70, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1000], true)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [-8, 1, 2, 3, 3000, -70, 5, -7, -8, 6000, -10, -11, 5000], false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [11, 3, 5000, -3, 4999, 2, -1, 2, 4999], true)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [1, 1, 3000, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, 2, -1, -1, 1], true)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [10, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2, 10, -3], true)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [3, 10, 5, -70, 10, 3, 7, -3, -12, -6, -1, 3, 5, 3, 3, -6], true)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [1, 2, 3, 4, 5, 6, 7, 8, 9, -5, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -5], true)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [1000, 1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, 3000], true)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [1, -10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -1, -8, 3, 1], true)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [3, 10, 5, -5, 4, 3, -3, 2, -1, 3, 5, 3, 5], true)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [10, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2, 4, 10], true)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [-11, 50, 1, 1, 80, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [9, 5, 3, 2001, -12, -1, 3, 5, 4, -9], true)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [1, 2, 3, 5, -12, -9, -100, -2000, 6000, 2000, -4, 2000, 5, -9, -70, -9], true)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [-3, 10, 5, -5, -3, -6, -1, 3, 5, -5], true)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [9, 1001, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3, -5], true)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [9000, 1, 2, 3, -70, 5, 10, -7, -8, 6000, -10, -12, -12, 5], true)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [1, 1, 50, 1, 2, 2, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [10, -2, 5, 3, -2, 10, 10], false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [10, -2, 5, 4, -6, 3, -3, 4000, 1, -2, 10, 5, 3], true)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [3, 10, 5, 10, 3, -3, -12, -6, -1, 3, 5, 3, 3], true)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [3, 10, 5, -5, -3, -6, -1, 4, 5], true)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [0, 1, 7000, -1, 0, 5, 0, 100, 0, 0, 0, -90, -1, 0, -1], true)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [-9, 0, 1, 0, 0, -10, 0, 1, 0, 0], true)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [4, 5, -5, 3, -3, -12, -7, -1, -1, 3, 5, 3], true)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [-11, 50, 1, 1, 80, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [9, 5, 3, -9, -3, -12, 4, -1, 3, 5, 3, -5], true)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [0, 1, 7000, 0, 0, 0, 100, 0, 0, -1, 0, -1, 0, 1], true)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [3, -5, 3, 4, -3, 2, -1, 3, 3], true)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [0, 1, -1, 10, -2, 3, -3, -4, 5, -5], true)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [3, 10, 5, -80, 2, -3, 2, 0], true)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [10, -2, 5, -5, 3, -3, -3, -2, -2], true)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [0, 0, 0, 0, 0, 1, 7, 0, 0, 9000, 0, 0], true)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [0, 1, -1000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 1, 1], true)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [10, 5, -5, 2, -3, 2, 0, -3], true)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [2, 3, -70, 5, -9, -14, 10, -7, -8, 6000, -10, -12, 5, -9, 2], true)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [10, -2, 5, 3, -2, 10, 3], false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [-70, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 3000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, 2001, -9000, 10000, -10000, -3000], true)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [10, 5000, -10, 5, -5, 3, -3, 1, -1], true)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [11, 3, 5000, -3, 2, -3000, -1, 2], true)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [0, 0, 0, 0, 0, 0, 1, 0, 0], true)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [9, 5, 3, -9, -3, -12, -5, -1, 3, 5, 3, -5, 5], true)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [1, 2, 3, -70, 4, 5, 6, -7, -8, 6000, -10, 5000], false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [9, 5, 50, -5, 3, -3, -12, -6, -1, 3, 5, 3, 3], true)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [3, -6000, 5, -5, 3, -3, 2, 3], true)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [10, -2, 5, -5, 3, -2, -3, -2, -2], true)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [-10000, 3, 10, 5, -70, 10, 3, 7, -3, -12, -6, -1, 3, 5, 3, 3, -6, 5], true)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [0, 2, 1, 0, 0, 0, 0, 0, 1, 0, 0], true)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [9, 5, 3, -9, -3, 80, -12, -5, -1, 3, 5, 3, -5, 5], true)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [11, 3, 5000, -3, 2, -3000, -1, 2, -1], true)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [10, 5, -14, 3, -3, 2, -1, 5], true)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [1, 2, 4, 5, 6, -7, -8, -9, -10, -11, -12, 2], false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [0, 1, 0, 0, 0, 0, 0, -1, 0, 0], true)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [2, 1, 2, 3, -70, 5, 6, -9, 9, -6000, 6000, -10, -12, 5, -9], true)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [1, -2, 81, 1, 1, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [10, 5, -5, -3, -12, 10000, 10, 3, 5, 3], true)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [0, 0, 0, 0, 0, -1, 0, -1], true)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, -10, 3, -70, -5000, -7, -8, 6000, -10, 6000, -11, -12, -8], false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [10, 5, 3, 5000, 5000, -3, 2, -1, 2, 5000, 10], true)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 3, -70, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, 1000, 5], true)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [1, -10, 3, -70, 6, -5000, -7, -8, 5999, -10, -11, -12, -8, 3, 1], false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [1, 2, 3, -70, 6, -5000, -8, -7, -8, 6000, -10, -11, -12, -8, 2], false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [9, 5, -5, 3, -2, -5, 3, 5, 3, -5], true)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [1, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -5], true)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [1, 2, -11, -70, 5, -9, -13, 10, -7, -8, 6000, -10, -12, 5], true)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [10, 5, -5, -3, -12, -1, 3, 5, 5], true)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [3, 10, 4, 5, -5, 3, -3, -6, -1, 2, 4, 5], true)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [1, -2, 1, 1, 1, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1, 1], true)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [1, 1, 50, 1, 2, 2, 1, -12, -1, -1, -1, -1, -1, -1, 1, -1, -100], true)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, 2000, -3, -2, -1], true)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [9, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3, -5, -12, 3], true)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [1, -6000, 3, 4, 5, 6, -7, -8, -9, -10, -11, -12], false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [-1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [1, -10, 3, -70, 6, -5000, -7, -8, 5999, -10, -11, 5, -12, -8, 3, 1, 1], false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1, 3000, 0, 2001, 1, 1, 1, 1, -1, -1, -1, -1, -1, 2, -1, -1], true)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [0, 0, 0, 0, -1, -1, -1], true)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [3, 10, 5, -70, 10, 3, 7, -3, -12, -6, -1, 4, 3, 5, 3, 3, -6, 4000], true)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [1, 2, 3, 5, 10, -7, -8, 6000, -10, -12, -12], true)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [7, 1, 1, 6, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, 6000, -1, -1, 1], true)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [1, 2, 3, 4999, -70, 5, 6, -7, -8, 6000, -10, -12, 5000, 5, 5], false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [10, -2, 5, 4, -5, 3, -3, 4000, 1, -2, 9, 10, 5], true)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [1001, -1000, 2000, -2000, 3000, 81, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, -9000, 10000, -10000], true)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [10, 10, -2, -10, 5, -5, 3, -3, -11, -1], true)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [1000, 1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, 2000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, 3000, 8000], true)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [10, 10, -2, -10, 5, -5, 3, -3, -11, -1, -10, -10], true)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [10, -2, 5, 3, -2, 10, 3, 3], false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [1, 2, 3, -70, 6, -5000, -8, -7, -8, 6000, -10, -11, -12, -8, 2, -8, -8], false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [3, 10, 5, -5, 3, -4, -6, -1, 3, 3, 5], true)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [-8, 2, 3, 3000, -70, 5, -7, -8, 6000, -10, -11, 5000], false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [4, 1, -2, 1, 2, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, -2, 81, 1], true)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [1, 1, 1, 1, 1, 5, 1, 1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [0, 1, 7000, 0, -1, 0, 100, 0, -12, 0, -1, 0, 0, -1, 0], true)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [3, -6000, 5, -5, 3, -3, 2, -1, 3, 3], true)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 3, 6, -9, 10, -7, -13, 6000, -10, -12, 5, 1000, -9, -10, 1000, -9, 5, -9], true)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [1, 2, 3, -70, 6, -5000, -8, -7, 6000, -10, -11, -12, -11, 2], false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [0, 1, 0, 0, 0, 1, 0, 0], true)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [2, 1, 2, 3, -70, 5, -9, -4000, -6000, 6000, -10, -12, 5, -9], true)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [9, 5, -5, 3, -3, -6, -1, 3, 5, 3, -5, -12], true)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [1, -2, 1, 1, 1, 10000, 2, 1, 1, 8, -1, 80, -1, -2, -1, -2], true)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [1, 2, 4, 5, 6, -7, -8, -9, -10, -11, -12, -12], false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1, 1, 50, 51, 1, 2, 2, 1, -12, -1, -1, -1, -1, -1, -1, 1, -1, -100], true)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [10, -2, 5, 5, -5, 3, -3, 1, -4, 1], true)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [10, 4, -2, 5, -5, -12, -1, 3, 5, 3, 3], true)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [9, 5, -5, 3, -3, -6, -1, 4, 5, 3, -5, -12], true)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [9, 5, -5, 3, -3, -12, -6, -1, 3, 5, 3, 5, -12, 3], true)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [9, 5, -5, 3, -3, -3000, -1, 4, 5, 3, -5, -12], true)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [9, -2000, 5, -5, 3, -3, -3000, -1, 4, 5, 3, -5, -12], true)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [1, 2, 3, 5, -12, -9, -100, -2000, 6000, 2000, -4, 2000, 5, -9, -9], true)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [1, 3, -70, 6, -9, 3000, -7, -8, 6000, -10, 5, 1000, -9, 1000, 5], false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [3, -70, 5, -9, 10, -7, 99, 6000, -10, -12, 5, -9, -10, -9], true)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [0, 0, 0, 0, 0, 0, 0, 0, 0], true)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [3, 10, 5, -5, 3, -4, -6, -1, 3, 5, 3, 5, -4], true)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [11, 90, -11, 3, 4999, 5000, -3, 2, -1, 2], true)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [1, -2, 1, 1, 1, 10000, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1000, -1, -1], true)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [-10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8, 3], false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [1, 1, 1, 1, 1, 5, 1, 1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1, -2, 1, 1, 1, 10000, 2, 1, 1, 8, -1, 80, -1, -2, -1, -1, 4999], true)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [0, 0, 0, 0, 0, -1, 0, 0], true)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [3, 10, 5, -5, 4, 3, -3, 2, -1, 3, 5, 3, 5, 3], true)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [0, 2, 3, 2, -70, 10, 6, -5000, -7, 6000, -10, -11, -12, 5, -8], true)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [1, 3, -70, 5, -9, 10, -7, -8, 6000, -10, -12, 5, -9, 10, -10], true)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [0, 1, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 1, 0, 0], true)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [11, 3, 5000, 2, -1, 2], false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [5, -5, -3, -12, -1, 50, 3, 5, -3, 5], true)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [1, 3, -70, 90, -9, 10, -7, -8, 6000, -10, -12, 5, 1001, -9, -10, 1000], true)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -8, -7, -7, -4, -3, -2, -1, -1], true)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [9000, 1, 2, 3, -70, 5, 10, -7, -8, 6000, -10, -11, -12, 5, -70], true)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [1, 2, 3, -70, 4, -9, 9, -6000, 6000, -10, -12, 5, -9], true)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [3, 9, 5, -5, 3, -3, 2, -1, -10000], true)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [0, 1, 0, 0, 10000, 100, 0, 0, 0, -1, 0, -1, -1], true)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [10, -2, 5, 5, 3, -3, -3, 1, -4, -2], true)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [1001, -1000, 2000, -2000, 81, -3000, -4000, 5000, -5000, 6000, -6000, -4000, -7000, -9000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [1, 2, 3, 5, -12, -9, -100, -2000, 6000, 2000, -4, 2000, 5, -9, -9, 5], true)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [10, -2, 5, 4, -5, 3, -3, 4000, 1, 9, 10, 5], true)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [1000, -1000, 2000, 99, -3000, 5000, -5000, 6000, -6000, -4000, -4, 8000, -8000, 9000, -9000, 10000, -10000, -1000, -1000], true)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [10, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2, 10, -3, 5], true)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [0, 1, 7000, 0, 0, 100, 0, 0, 0, -1, 0, 0], true)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [1, 2, 3, 2, -70, 5, 6, -5000, -7, 6000, -10, -11, -12, 5, -8, -12], false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [5, 3, -9, -3, -12, -1, 1, 3, 5, 4, -5], true)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [10, -2, 5, 3, -2, 10, 3, 5], false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 1, 1, 1, 1, 1, -1, 0, -1, -1, -1, 0, -1, -1, 1], true)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [1, 3000, 0, 2001, 1, 1, 1, 1, -1, -1, -1, -1, -1, 2, -1, 2], true)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [10, -2, 5, 4, -5, 3, 11, -3, 4000, 30, 10, 5], true)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [0, 1, 7000, 0, 0, 0, 100, 1, 0, -1, 0, -2, 1, 0, 0, 7000], true)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [10, 5, -5, -6000, 3, -3, 2, -1], true)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [10, -2, 5, -5, 3, -3, -3, 1, 2000, -2, -2, -2, -5], true)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [3, 10, 5, -70, 1, 10, 3, -3, -12, -6, -1, 3, 5, 3, 3], true)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [3, 5, -5, 3, -3, 2, 7000, -1, 3, -5000, 6], true)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [1, 1, 50, 1, 1, 2, 1, 1, -1, -1, -1, 0, -1, -1, -1, -1, -1], true)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [11, 3, 5000, -3, 2, -3000, -1, 2, -2], true)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [3, -6000, 5, -5, 3, -3, 3, 2, -1, 3], true)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [-1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8000, 9000, -9000, 6, -10000], true)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [-3, 10, 5, -5, -3, -6, -1, 3, 5, -5, -1, -5], true)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10, 50], true)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [0, 1, 6999, 0, 0, 0, 100, 0, 0, -1, 0, -1, 0, 1], true)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [3, -70, -9, 10, -7, -8, 6000, -10, -12, 5, -9, -10, -6000, -6000, -6000], true)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [10, 5, -5, 3, -3, -3, -2, -2], true)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [1, 2, 3, 4999, -70, 5, 80, 6, -7, -8, 6000, -10, -12, 5000, 5, 5], false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [10, -2, 5, -5, 3, -1, -3, -2, -2, -2], true)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [4, 1, -1, 1, 1, 1, 10000, -5, 2, 1, 1, -1, 80, 50, -1, -1, -1, -1, 80, 1, 80], true)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [9, -5, 3, -3, -6, -1, 3, 5, 3, -5, -12], true)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [1, 3, 4, 5, 6, 7, 8, 9, 10, -70, -9, -8, -7, -6, -5, -4, -2, -1, -5], true)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [-3, 10, 5, 10000, -5, -3, -6, -1, 3, 5, -1, -5], true)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [1, 3, -70, 5, 6, -7, -8, -9, -10, -11, -12, 5], false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [1, 3, -70, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1001, -9, 5], true)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [1, 1, 50, 1, 1, 2, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1, -1], true)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [0, 0, 0, 0, 0, 0, -1, 0, 0, 0], true)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [1, 3000, 0, 2001, 1, 1, 1, 1, -1, -1, 2, -1, -1, -1, 2, -1, 2, 2], true)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [1, 2, 3, 3, -70, 5, 6, -5000, -7, -10, -11, -12, 5, -8, -12], false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [0, 1, 7000, 0, 0, 0, 0, 100, 1, 0, -11, 0, -2, 1, 0, 0, 7000], true)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [0, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 0, 1], true)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [3, 10, 4, 5, -5, 3, -3, 2, -6, -1, 2, 5, 3], true)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [1, -2, 1, 1, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [3, 10, 5, -4, 4, 3, 2, -1, 3, 5, 3], true)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [1, 2, 3, 5, -12, -9, -100, 6000, 2000, -4, 2000, 5, -9, -9], false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [1, 1, -2, 1, 1, 1, 10000, -10000, 2, 1, 1, 8, -1, 80, -1, -2, -2, -1, -1, -2, -2], true)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [0, 1, -3000, 0, 0, 0, 1, 0, 0], true)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [1, 1, 50, 1, 1, 2, 1, 1, -1, -1, -1, 0, -1, -1, -1, -1, -1, 1], true)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [1, 2, 3, 4, 5, 6, -7, -9, -10, -11, -12, 6], false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [1, 2, 3, 5, -12, -9, -100, -2000, 6000, 2000, -4, 2000, 2001, 5, -9, -9, 5], true)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [10, 4, 5, 3, -3, -12, -7, -1, 3, 5, 3], true)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [1, 2, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -2, 6000], true)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [10, -2, 5, 5, -5, 2, -3, 1, -4, -2, 10, -3], true)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [10, -2, 5, -5, 3, -3, 1, -4, 1], true)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [1, 2, 3, 4999, -70, 5, 80, 6, -7, -8, 6000, -10, -12, 5000, 5, 5, 5], false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [-6000, 5, 3, 2, 2, -2000, 3], false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [1, 3, 6, -9, 11, -7, -8, 6000, -7, -12, 5, 1000, -9, -10, 1000, -9, 5, -9], false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [4000, -17, 59, 6000, 0, -6, -5], false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [9, 7, 3, -9, -3, -12, -5, -1, 3, 5, 3, -5, 5], true)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [5, 10, 4, 5, -5, 3, -3, -12, -7, -1, 3, 5, 3, 5], true)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [4, 5, -5, 3, -3, -12, -7, -1, -1, 7, 3, 5, 3], true)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [10, -2, 5, 4, -5, 3, -3, 4000, 1, -2, 10, 1, 1], true)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [1, -2, 1, 1, 1, 2, 1, 1, -1, 80, -1, -2, -2, -1, -1, -2, 1, 80], true)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [10, 10, -2, -10, 5, 0, 3, -3, -11, -1, -11], true)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [1, 2, 3, -1, 8, -2, -3, -4, -5, 6, 7, 8, 9, -6], true)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [0, 1, 7000, -1, 0, 0, 0, 0, 0, -90, -1, 0, 0, -1, -1, -1], true)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [1, -4, 50, 1, 2, 50, 2, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [5, 3, -9, -3, -12, -1, 1, 3, 5, 4, -5, -5], true)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [1, 2, 3, 5, 10, -7, -8, 6000, -10, -11], true)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [99, 2, 3, 2, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, 5, -8, -12], false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [-70, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 3000, -5000, 6000, -6000, -4000, -7000, 8000, -8000, 9000, 2001, -9000, 10000, 81, -10000, -3000], true)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [1, 2, 3, 4, 5, 6, -7, -8, -10, -10, -3, -11], true)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [3, 10, 5, 99, -5, 90, 3, -3, 2, -1, 3, 5, 3, 5, 3, 5], true)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [1000, 1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, 2000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, 3000, 8000], true)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [1, 2, 3, 2, -70, 5, 6, -5000, -7, 6000, -10, -12, -12, 5, -8, -12], false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [10, 4, -5, 3, -3, -12, -7, -1, 3, -11, 5, 3], true)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [0, -2, 1, 0, 0, 0, 0, 1, 0], true)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [7, 1, 1, 6, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [-4, -3, 2, -1, 2], false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, 2, 3, -12, -9, -100, -2000, 6000, -4, 2000, 5, -9, -70], true)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [1, -2, -50, 1, 80, 10000, 1, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [3, 4, 10, -5, 3, 4, -3, 2, 2, 10, 3, -1, 3, -1000, 3], true)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [0, 0, 1, 1, 0, 0, 1, 0, 4], true)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [4, 5, -5, 3, -3, -12, -7, 4, -1, 3, 5, 3, 5], true)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [3, 10, 5, -5, 3, -3, 2, 3, 3], true)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -9000, -1, 1], true)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [1, -2, 1, 1, 1, 10000, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1, -1], true)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, 3, -70, 6, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, -9, 5], true)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [-13, 0, 1, 0, 0, 0, 0, 0, 0, -1, 0, 0], true)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [0, 7000, 0, 0, 0, 100, 0, 0, 0, -1, 0, -1, 1, 0, 0], true)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [9000, 1, 2, 3, -70, 5, 10, -7, -8, 6000, -10, -12, -12, 5, -12], true)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [3, 10, 11, -13, -5, -5, 3, -3, 2, 3, 3], true)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [-8, 1, 2, 3, 3000, -71, 5, -7, -8, 6000, -10, -11, 5000], false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -8, -7, -7, -4, -3, -2, -1, -1, 9], true)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [10, -1, 5, -5, -3, -12, -1, 3, 5], true)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-7000, 1, 2, -11, -70, 5, -9, -13, 10, -7, -8, 6000, -10, -12, 5], true)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [1, 2, 3, -70, 5, -9, -100, -7, -8, 6000, -10, 2000, 5, -9, 5, -70, 1, 1], false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [10, 5, -5, -12, -3, 2, -1, 5, 5, -3], true)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 2, 3, 4, 6, 6, -7, -8, -10, -10, -3, -11, 6], true)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [1, 2, 3, 4, 5, 6, -7, -8, -10, -3, -11, -13, 4], true)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [4, 1, -10, 3, -70, 6, -5000, -7, -8, 6000, -10, -11, -12, -8], false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [10, -2, 5, 5, -5, 3, -3, 1, -4, -2, 6, 10], true)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [1, 1, 1, 1, 1, 5, 1, 1, -1, -1, -1, -1, -1, -1, -1, -7, 1], true)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [11, 90, 3, 5000, 59, 2, -1, 2], false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [3, 10, -5, 3, 4, -3, 2, -1, 3, 2, 3], true)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -10, -9, -7, -6, -5, -4, -3, -2, -1], true)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [10, -2, 5, 5, -5, -100, 3, -3, 1, -4, -2], true)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [2, 2, 3, 5, 10, -7, -8, 6000, -10, -11, -12], true)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 1, 6, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [3, 10, 5, -5, 3, -4, -6, 14, -1, 3, 5, 3, 5], true)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -9000, -1, 1, 1], true)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [0, 2, 3, 2000, 2, -70, 10, 6, -5000, -7, 6000, -10, -11, -12, 5, -8], true)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [10, -2, 5, 5, -5, -100, 3, -3, 1, -4, -2, 1], true)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [-10000, 3, 90, 10, 5, -70, 10, 3, 7, -3, -12, -6, -1, 3, 5, 3, 3, -6, 5], true)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [9, 5, -5, 3, -3, -6, -4, -1, 3, 5, 3, -5], true)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [1, 1, 50, 59, 1, 1, 2, 1, 1, -1, -1, -1, -1, -1, -1, -2, 1], true)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [0, 0, 0, 0, 0, 0, -1, 0, 99, 0, 0], true)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [1, 2, 3, -70, 5, -9, -100, -7, -8, 6000, -10, 2000, 5, -9, 5, -5000, 1], false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [10, -5, -3, -12, -1, 5], true)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [0, 1, -3000, 0, 0, 0, 1, 0, 1], true)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [1, 3, -70, 5, -9, 10, -7, -8, -10, -12, 5, -9, -10], true)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [1, 2, 3, -70, 5, 6, -7, -8, 6000, -10, -11, -12, 5, 1], false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [3, -6000, -5, 3, -3, 3, 2, -1, 3, 2], true)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [10, -5, 7, 3, -4, -1, -9, 2, 14, 7], false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [3, 10, 5, -5, 3, -4, 3, 5, 3, 5], true)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [1, -2, 1, 1, 1, 10000, 2, 1, 1, 8, -1, 10000, 80, -1, -2, -2, -1, -1, -2, 1, 1], true)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [10, 5, -5, -3, 2, 0, -3], true)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [9000, -10, 3, -71, 6, -5000, -7, -8, 6000, -10, -11, -1, -8, 3, 1], true)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [3, 10, 3, 5, -5, 3, -3, -12, -7, -1, 3, 5, 3, 5], true)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 2, 3, 2, -70, 5, 6, -5000, -7, 6000, -10, -5, -12, 5, -8, -12], true)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [10, 5, 14, 5000, -3, -30, 2, -2, -1, 2, -3, -3], true)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [1, 2, 3, 5, -12, -9, -100, 6000, 2000, -4, 2000, 5, -9, -9, -9], false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [10, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2, -3], true)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [1, 2, 4, 5, 6, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -11, -1], true)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [1, 2, 3, 2, -70, 5, 6, -5000, -7, 6000, -10, -12, 5, -8, -12], false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [4, 1, -2, 1, 1, 1, 10000, -5, 2, 1, 1, -1, -1, -1, -1, -1, -1, 80, 1], true)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [10, 5, 14, 5000, -3, -30, 2, -2, -1, 2, -3, -3, 5], true)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [0, 1, 7000, 0, 0, 0, 0, 100, 1, 0, -11, 0, -2, 1, 2, 0, 0, 7000], true)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [1, -2, 80, 1, 1, 30, 10000, -5, 2, 1, 1, -1, 80, -1, -1, -1, -1, -1], true)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [3, 10, 5, -5, 3, -4, -6, 14, -1, 3, 5, 3, 5, 5], true)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [1, 2, 3, 4999, -70, 6, 80, 6, -7, -8, 6000, -10, -12, 5000, -13, 5], false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [9, 5, -5, 3, -3, -6, 3, 5, 3, -5, 3], true)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, 2, 3, -70, 5, -9, 10, -7, -8, 6000, -12, 5, -9, -12, -70], false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [10, -2, 5, 5, -5, -100, 3, -3, 1, -4, -2, 1, 10], true)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [5, -2, 5, 5, -5, 3, -3, -3, 1, -4, -2], true)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [1, 2, 3, -70, 5, -9, -7, -8, 5999, -10, 2000, 5, -9, 5, -5000, 1], false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [0, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, 0], true)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [-4, 10, 5, 3, 5000, -3, -30, 2, -1, 0, -6, -3], true)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 3, -70, -1, -9, 10, -7, -8, 6000, -10, -12, 5, 1000, -9, -10, 1001, -9, 5], true)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [1, 2, 3, -70, 5, -7, -8, 6000, -10, -11, 5, 2], false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [1, 2, 3, 4, 5], false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [-1, -2, -3, -4, -5], false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [1, 2, -2, 3, -3, 4, -4], true)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [2147483647, -2147483647], true)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [-1, 0, 1], true)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [2147483647], false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [10, -5, 7, 3, -4, -1, 0, -6, -9, 3, 14], false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [1, 1, 1, 1, 1, 1, 1, -1, -1, -10000, -1, -1, -3, -1], true)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [0, 0, 0, 0, 0, 100, 0, 0], true)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 3], false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [0, 0, 0, 0, 0, 0, 0, 1, 0], true)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [1, 2, -5, -1, -2, -3, -4, -5, 6, 7, 8, 9, -6], true)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [10, -5, 7, 3, -4, -1, 0, -6, -9, 3, 14, -1], false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [10, -5, 7, 3, -4, -1, 0, -6, -9, 3, 14, 3], false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [10, -5, 3, -4, -1, 0, -6, -9, 3, 14, 3], false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, 10000], true)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [10, -5, 7, 3, -2, -1, 0, -6, -9, 3, 14], false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [10, 90, -4, 7, -8, -4, -1, 0, -6, -9, 3, 14, -1], false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [1, 2, 3, 4, 5, 7, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1], true)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [10, -5, 7, 3, -4, -1, 0, -9, 3, 14], false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1000, 6000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, -8000], true)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [10, -5, 7, 3, -4, -1, 0, -9, 3], false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [0, -1, 2, -2, 3, -3, 4, -4, 5, -5, 0], true)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [0, 0, 0, 1, 0, 100, 0, 0, 0], true)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [1, 1, 2, 1, 1, 1, 1, -1, -1, -10000, -1, -1, -3], true)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [-2, 0, -1, 2, -2, 3, -3, 4, -4, 5, -5, 0], true)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [-100, 50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10, -80], true)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [-100, 50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10000, 10, -80], true)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [0, 0, 100, 0, 0, 0], true)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [90, -4, 7, -8, -4, -1, 0, -6, 3, 14, -1, -1], false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [0, 0, 0, -1, 0, 0, 0, 0], true)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [10, -5, 7, 4, -4, -1, 0, -6, -9, 3, 14, 0, 3], true)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [0, -1, 2, -2, 3, -3, 4, -4, 5, 5, -5, 0], true)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [3, 0, 0, 1, 0, 100, 0, 0, 0], true)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [-100, 50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10, -80, 90], true)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [0, -1, 2, -2, 3, -50, -3, -2, 4, -4, 5, 5, -5, 0], true)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [10, -5, 7, 3, -4, -1, 0, -6, -9, 2, 14, -1], false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 3, -1], false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [1, 2, -5, -1, -2, -3, -4, 7, -5, 6, 7, 8, 9, -6], true)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1000, -1000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -9000, 10000, -10000], true)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1000, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, -5000], true)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [10, -10, 5, 3, -3, 1, -1], true)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [0, 100, 0, 0, 0], true)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [0, -1, 2, -2, 3, -3, 4, -4, 5, -5, 0, -2], true)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [0, 0, 0, 1, 0, 0, 100, 0, 0, 0], true)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [-2, 0, -1, -2, 3, -3, 4, -4, 5, -5, 0], true)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [10, -5, 7, 2, -2, 3000, -6, -9, 3, 14], true)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [-1, 0, 1, 0, 0, -1, 0, 0, 0, 0], true)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [0, -1, 2, 3, -3, 4, -4, 5, -5, 0, -2], true)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [10, -5, 7, 3, -4, -1, 1000, -5, -9, 3, 14, 3], false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [11, -5, 7, 3, -4, 0, -9, 3], false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [-1, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0], true)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 7, -1], false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [1, 2, 3, 4, 5, 6, -7, -8, -9, -10, -12], false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [-100, 50, 70, -80, 90, -50, 100, 30, -80, -70, 80, -30, -10, 10000, 10, -80], true)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0], true)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [1, 2, 3, 5, 5, 6, -7, -8, -9, -10, -11, -12], false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [0, 0, 0, 0, 100, 0, 0], true)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [-100, 50, 70, -80, 90, -50, 30, -90, -70, 80, -30, -10, 10, -80, 90], true)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1000, 6000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -11, -9000, 10000, -10000, -8000], true)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [1, 2, -5, -1, -2, -3, -4, -5, 6, 7, 8, 9, -6, -4], true)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [0, 0, 1, 0, 0, 100, 0, 0, 0], true)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [1, 1, 1, 1, 1, 1, -1, 50, -1, -1, -1, -1, -1, -1], true)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [10, -5, 7, 3, -4, -1, 0, -6, -9, 3, 14, -1, -9], false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [10, -5, 7, 3, -4, -1, 0, -5, -9, 14, 3000, -1], false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [-100, 50, 70, -80, 90, -50, 100, -90, -70, 80, -30, -10, 10, -80, 90], true)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [0, -1, 2, -2, 3, -1000, 4, -10000, -4, 4, -5, 0, -2], true)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [0, 1, -1, 2, 3, -3, 4, -4, 5, -5], true)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [0, 1, -1, 2, -2, 3, -3, 6, -4, 5, -5], true)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [1, 2, 3, 5, 7, 7, 8, 9, 10, -10, -9, -8, -7, -6, -4, -3, -2, -1], true)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [-2, 0, -1, 4, -3, 4, -4, 5, -5, 0], true)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1], true)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [0, 0, 0, 0, 0, 0, 0, 2, 1, 0], true)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [0, 0, 0, 0, 0, 1, 0, -80, 1, 0, 0, 1], true)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [0, 0, 0, 0, 0, 0, 0, 2, 0], true)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 1, 1, 1, 1, 1, 1, 7, -1, -1, -1, -1, -1, -1], true)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [0, 0, 1, 0, 100, 0, 0, 0], true)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [-12, -5, 7, 3, -4, 0, -9, 3], false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [10, -5, 3, -4, -1, 0, -6, -9, 3, -50, 3], false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [-100, 50, -50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10, -80, 90], true)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [1, 1, 2, 1, 1, 1, 1, -1, -1, -10000, -1, -1, -3, -3], true)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [-100, 50, 5, -50, 70, -80, 90, -50, 8000, 30, -90, -70, 80, -30, 10, -80, 90], true)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [10, -5, 3, -4, -1, 0, -6, -9, 3, -50, 4], true)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [-1, 0, 1, 0, 0, -1, 0, 0, 0, 0, -1], true)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 3, 0], true)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [1, 1, 1, 1, 1, 1, 1, -1, -1, -10000, -1, -1, -3, -1, -1], true)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [1000, -1000, -2000, 3000, -3000, 4000, 5000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -9000, 10000, -10000, 4000], true)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [10, -4, 7, 3, -4, -1, 0, -9, 3], false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1000, 6000, 6001, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -11, -9000, 10000, -10000, -8000], true)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [1, 2, 3, 5, 5, 6, -7, -8, -9, -10, -11, 9000], false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [7, 3, -4, -1, 0, -9, 3, 14], false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [90, -4, 7, -8, -4, -1, 0, -6, 3, 14, -1, -1, -8], false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [10, -5, 14, 7, 3, -4, -1, 0, -6, -9, 3, 14], false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [10, -5, 8, 3, -4, -1, 0, -6, -9, 3, -50, 3], false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [1, 2, 3, 5, 7, 7, 8, 9, 10, -9, -8, -7, -6, -4, -3, -2, -1, 8, 9, 7], true)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [1000, -1000, -2000, -3000, 4000, 5000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -9000, 10000, -10000, 4000], true)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [0, 0, 0, 0, 0, 0, 1, 0], true)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [0, 0, 0, 0, 0, 0, 0, 2, 1, 1], true)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [-100, 50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, 10000, 10, -80, -80], true)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [10, -5, 3, -4, -1, 0, -6, -9, 3, -50, 3, -4], false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [-100, 50, 70, -80, 90, -50, 100, 30, -81, -90, -70, 80, -30, -10, 10, -80], true)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [10, -4, 7, 2, -2, 3000, -6, -9, 3, 14], true)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [-1, 1, 0, 0, -1, 0, 0, 0, 0], true)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [0, -1, 2, -2, 3, 80, -3, -2, 4, -4, 5, 5, -5, 0], true)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [11, 7, 3, 100, 0, -9, 3, 3], false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [1, 2, 3, 5, 7, 7, 8, 9, 10, -9, -8, -7, -6, -4, -3, -2, -1, -4, 9, 7], true)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [1, 2, 3, 4, 5, 6, -7, -8, -9, -10, -11, -12, 5], false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [1, 2, 3, 4, 5, 7, 7, 8, 9, 10, -10, -9, -8, -7, -6, -5, -4, -2, -2, -1, -4, 1], true)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [0, 6001, 0, 0, 0, 0, 0, 0, 2, 1, 1, 0], true)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [10, -5, 7, -4, -1, 0, -6, -9, 2, 14, -1, 14], false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [-6000, -30, 0, 100, 0, 0, 0], true)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [0, 0, 0, 0, 0, 1, -80, 1, 0, 0, 1], true)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [1, 2, 3, 5, 5, -8, 6, -7, -8, -9, -10, -11, -12, 6], false)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 3, -4], false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [-1, 0, 1, 0, -1, 0, 0, 0, 0], true)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [0, -1, 2, -2, 3, -1000, 4, -10000, -4, 1, 4, -5, 14, 0, -2], true)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [10, -4, 7, 3, -4, -1, 0, -9, 3, 3], false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [-100, 50, 70, -80, 90, -50, 100, 30, -81, -90, -70, 80, -30, -10, 10, -91, -80, 80], true)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [0, 0, 0, 0, 0, 100, 0, 0, 2], true)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -3, -5], true)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [0, 100, 0, 0], true)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [1, 2, -5, -1, -2, -4, -5, 6, 7, 8, 9, -6, -4], true)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [10, -5, -4, -1, 0, -6, -9, 2, 14, -1, 14], false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [1, 1, 2, 1, 1, 1, 1, -1, -10000, -1, -1, -3, -3], true)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [0, 0, 0, 1, 0, 100, 0, 0], true)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, 0, -1, -1, -1], true)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [1, -2000, 2, 3, 4, 5, 6, -7, -8, -9, -10, -1, -11, -12, 5], true)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [-100, 50, 70, -80, 90, -50, 30, -90, -70, 80, -10, 10, -80, 90], true)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [-4, -10, 5, -3, 1, -1], true)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [10, 90, -4, 70, -8, -4, 5, 0, -6, -9, 3, 14, 0], true)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [0, 1, -1, 2, -2, 3, -12, -3, 4, -4, 5, -5, 1], true)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [-1, 0, 1, 0, 0, -1, 0, 0, 0, 5000], true)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [-100, 50, 70, -80, 90, -50, 100, 30, -81, -90, -70, 80, -30, 8, 10, -80], true)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0], true)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [-1, 0, 0, -1, 0, 0, 0, 0], true)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [1, 2, -5, -1, -2, -3, -4, -5, 6, 7, 9, -6], true)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [0, -1, 2, -2, 3, -50, -4, -3, -2, 4, -4, 5, 5, -5, 0], true)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [10, -5, 7, 3, -4, -1, 0, 7, -9, 3, 14, 3, -1], false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [10, -5, 7, 3, -4, 8, -1, 0, -9, -10, 3, 14, 3, -1], true)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, 1, 2, 1, 4000, 1, 1, 1, -1, -10000, -1, 11, -3, -3], true)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [10, 90, -4, 7, -8, -4, -1, 0, -6, -9, 3, 14, -1, -1, -4], false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [1000, 6000, -1000, 2000, -2000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -11, -9000, 10000, -10000, -8000], true)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [10, -5, 3, -4, -1, 0, -6, -9, 3, 14, -30, 3], false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [-1, 1, 0, 1, -1, 0, 0, 0, 0, 1], true)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [1, 2, 80, 3, 5, 5, -8, 6, -7, -9, -10, -11, -12, 6], false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [-11, 10, 3, -3, 1, -1], true)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [1, -1000, 2, 80, 3, 5, 5, -8, 6, -7, -9, -10, -11, -12, 6], false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [7, 3, -4, -1, 0, -9, 3, 14, 7], false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [100, -5, -1, 3, -4, -1, 0, -6, -9, 3, 14, 3], false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [0, 0, 0, 0, -1, 0, 1, 0, 0, 0, 2, 0], true)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [1000, -1000, -2000, 3000, -3000, 4000, 5000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -3000, -8000, -9000, 10000, -10000, 4000, -3000], true)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [-100, 50, 70, -80, 90, -50, 100, 30, -2000, 80, -30, 10000, 2, 10, -80, -80], true)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [0, -1, 2, -2, 4, 80, -3, -2, 4, -4, 5, 5, -5, 3, 0], true)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [10, -5, 7, 3, -4, -1, 0, -6, -9, 3, -9, 14], false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [10, -5, 7, 4, -4, -1, 0, -9, 3], true)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [-1, 0, -6000, 1, 0, -1, 0, 1, 0, 0, 0, 1, 0], true)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [-100, 50, -50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10, -100, 10, -80, 90], true)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [0, 0, 0, 1, 0, 100, 0, 14, 0], true)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [10, -5, 7, 3, -4, -1, 0, 7, -9, 3, 14, 3, -1, -1], false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [8, 0, 1, -1, 2, -2, 3, -3, 6, -4, 5, -5], true)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [3, 0, -7000, 1, 0, 100, 0, 0, 0], true)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [0, -1, 2, -2, 3, -50, -4, -3, -2, 4, 10000, 5, 5, -5, 0], true)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [10, -5, 3, -4, -1, 0, -6, -9, 3, -50, 3, -1], false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [1000, 2999, -1000, -2000, 3000, -3000, 4000, 5000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -9000, 10000, -10000, 4000], true)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [1000, 6000, -1000, 2000, -2000, 3000, -3000, 4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, -8000], true)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [1, 1, 2, -5, -1, -2, -4, -5, 6, 7, 8, 9, -6, -4], true)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [10, -5, 3, -4, -1, -1, 0, -6, -9, 3, -50, 4], true)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [1, 1, 1, 1, 1, 1, 1, 7, -9000, -1, -1, -1, -1, -1, 1], true)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [-2, 0, -1, -2, 3, -3, 4, -4, 5, -5, 0, 0], true)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [1, 1, 1, 1, 1, 1, 7, -1, -1, -1, -1, -1, -1], true)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [-2, 0, -1, -2, 3, -3, 4, -4, 5, 0, 0], true)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [1, 1, 2, 1, 4000, 1, 1, 1, -1, -10000, -1, 11, -3, -3, 1], true)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [-1, 0, 1, 0, 0, -1, 0, 0, 0, 0, -1, 0], true)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [0, 11, 0, 0, 0], true)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [10, -5, 7, 3, -4, -1, 0, 14, -5, -9, 3, 14, 3, -1, 0], true)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [10, -5, 7, -4, -1, 0, -5, -9, 3, 14, 3, 0], true)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [10, -5, 3, -4, -1, 0, -6, -9, 3, -50, 3, 0], true)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [100, -6000, -30, 0, 100, 0, 0, 0], true)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0], true)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [-100, 50, 70, -80, 90, -50, 100, -90, -70, 71, 80, -30, -10, 10, -80, 90], true)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [1, 1, 2, -1, -2, -4, -5, 6, 7, 8, 9, -6, -4, 8, 8], true)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [0, 1, -1, -3, 3, -3, 4, -4, 5, -5], true)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [-1, 0, 0, 0, -1, 0, 0, 0, 0, 0], true)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [-100, 50, 70, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10], true)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [0, 0, 0, 30, 0, 100, 0, 0], true)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -3, -5, 3], true)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [-100, 50, 70, -80, 90, -50, 30, -90, -70, 80, -30, 10, -80, 90], true)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [1000, -3001, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, -7, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [10, 90, -4, 70, -8, -4, 5, 0, -6, -9, 3, 7000, 14, 0], true)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [1, 1, 1, 1, 1, 1, -1, -5000, -1, -1, -1, -1, -1, -1], true)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [10, -5, 3, -4, -1, 0, -6, -9, -3, 3, -50, 3, -1, 0], true)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [10, -5, 7, 4, -4, -1, 0, 3], true)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [0, 0, 0, 0, 0, 0, 0], true)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [10, -5, 7, 3, -4, -1, -5, -9, 3, 14, 3], false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [10, -5, 7, 3, -4, -1, 0, -6, -9, 3, 14, -1, -9, -9], false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [-1, 0, 0, -1, 0, 0, 0, 0, 0], true)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [8, 0, 1, -1, 2, -2, 3, -3, 5, -4, 5, -5], true)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [-100, 50, 70, -7, -80, 90, -50, 100, -90, -70, 71, 80, -30, -10, 10, -80, 90], true)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [90, -4, 7, -8, -4, -1, 0, 2, -6, 3, 14, -1, -1], false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [1000, 6000, 6001, -999, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -11, -9000, 10000, -10000, -8000], true)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [10, -5, -4, -1, 0, -6, -9, 2, 14, -1, 14, -6, -6, 0], true)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [-100, 50, 70, -80, 90, 30, -50, 100, -90, -70, 80, -30, -10, 10, -80, 90], true)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [-5, 7, 3, -4, -1, 0, -5, -9, 3, 3, -4, 14], false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [0, 0, 100, 0, 0, -7, 0], true)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [0, -1, 2, -2, 3, -3, 4, -4, 5, 4, -6, 0], true)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [1, 1, 1, -9000, 1, 1, 1, 1, -1, -1, -1, -1, 0, -1, -1, -1, 1], true)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [-100, 50, 70, -80, 90, -50, 100, 30, -81, -90, -70, 80, -30, -10, -7, 10, -80], true)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [10, -5, 3, -4, -1, -1, 0, -91, -9, 3, -50, 4], true)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [-1, 0, 1, 0, 0, -1, 0, 0, 0], true)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [0, 0, 0, 0, 0, 0, 0, 2], true)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [-100, 50, 70, -80, 90, -50, 100, 30, -80, -70, 80, -30, 10000, 10, -80], true)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [-100, 50, 70, -80, 90, -50, 100, -90, -70, 71, 80, -30, -10, 10, 90], true)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [0, 1, -1, 2, -2, 3, -3, 6, -4, 5, -5, 5], true)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [1, 1, 1, -9000, 1, 1, 1, 1, -1, -1, -1, -1, 0, -1, -1, -1, 1, 1], true)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [10, 90, -4, 7, 2, -8, -4, -1, 0, -6, -9, 3, 14, -1, -1, -4], false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [-1, 2, -2, 3, -1000, 4, -10000, -4, 1, 4, -5, 14, 0, -2], true)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [10, -5, 3, -10, -1, 0, -6, -9, 3, -50, 3], true)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [10, -5, -4, -1, 0, -6, -9, 2, 14, -1, 14, -6, -6, 0, 14], true)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [1, 2, 3, 4, 5, 6, -8, -9, -10, -11, -12], false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [0, 0, -30, 1, 0, 100, 0, 14, 0], true)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [0, 0, 0, 30, 0, 100, 0, 0, 100], true)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [1, 1, 1, 2, 1, 1, 1, 1, 7, -9000, -1, -1, -1, -1, -1, 3], true)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [1000, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, -5000, -2000], true)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [-100, 50, 5, -50, 70, -80, 90, -50, 8000, 30, -90, 51, -70, 80, -30, 10, -80, 90], true)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [0, 0, 0, 30, 0, 4000, 7000, 0, 0], true)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [1, 1, -9000, 1, 1, 1, 1, -1, -1, -1, -1, 0, -1, -1, -1, 1], true)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [1, 6, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1], true)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [11, -5, 7, 3, 0, -9, 3], false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [10, -5, 4, -4, -1, 0, -9, 3], true)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [-1, 2, -2, 3, -1000, 4, -10000, -4, 1, 4, -2, -5, 14, 0, -2, 3], true)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [1, 1, 1, -1, 1, 1, 1, -1, -5000, -1, -1, -1, -1, -1, -1], true)
    puts "ok 834 HEP_OK_TOKEN"
    check(836, [-3, -10, 5, -3, 1, -1, -1], true)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [0, 1, -1, 2, -2, 3, -3, 4, 5, -3, -5, 3], true)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [11, -5, 12, 7, 3, -4, 0, -9, 3], false)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [-100, 50, 30, 5, -50, 70, -80, 90, -50, 12, 8000, 30, -90, 51, -70, 80, -30, 7, 10, -80, 90], true)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [10, -10, 5, -5, 3, -3, 1, -1, -1], true)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [-100, 50, -50, 51, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10], true)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [10, -5, 1, 4, -4, -1, -81, 0, -9, 3], true)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [0, 0, 0, 0, -1, 0, 0, 0, 0, -1, 0], true)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [10, -5, 3, -4, 0, -6, -9, 3, -50, 3, -4], false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [10, -5, 3, -4, -1, -1, 0, -6, -9, 3, -50, 4, 3], true)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [10, -5, -4, -1, 0, -6, -9, 2, 2, 14, -1, 14, -6, -6, 0], true)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [0, -1, 2, -3, 3, -3, 4, -4, 5, 5, -5, 0], true)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [10, -5, 3, -5, -1, -1, 0, -6, -9, 3, -50, 4, 3], false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [0, -1, 2, -2, 4, 80, -3, -2, -81, -4, 5, 4, 5, -5, 3, 0], true)
    puts "ok 849 HEP_OK_TOKEN"
    check(850, [-100, -79, 50, 70, -80, 90, -50, 100, 30, -91, -70, 80, -30, -10, 10000, 10, -80], true)
    puts "ok 850 HEP_OK_TOKEN"
  end

  def test_0017
    check(851, [1000, -1000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, -10000, 6000, -6000, 7000, -7000, 8000, -8000, -9000, 10000, -10000], true)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [1000, -3001, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, -7, -7000, 8000, -8001, 9000, -9000, 10000, -10000], true)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [7, 3, -4, -1, 0, -9, 3], false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [0, 0, 0, -4, 0, -9000, 1, 0, 0, 0, 1, 0], true)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [2, 100, 0, 0, 0], true)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [1, 3, 5, 7, 7, 8, 9, 10, -9, -8, -7, -6, -4, -3, -2, -1, -4, 9, 7], true)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [10, -5, 3, -4, -1, 0, -6, -9, -3, 3, -50, 3, -1, -2000, 0], true)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [0, 0, 0, 1, 0, 100, 3000, 0, 14, 0], true)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [0, -1, 2, -2, 3, -50, -3, -2, -4, 5, 5, -5, 0], true)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [0, 0, 0, 0, -1, 0, 1, -4000, 0, 0, 0, 2, 0], true)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [0, 0, 51, 0, 8000, 0, 100, 0, 0], true)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [10, -5, 7, 2, 3000, -6, -9, 3, 14], false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [10, 5, -5, 3, -3, 1, -1], true)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [10, -5, 7, 3, -4, -1, 0, 14, -5, -9, 3, 14, -1, 0], true)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [-6, 10, -5, 3, -4, -1, 0, -6, -9, 3, -50, 3, -1], false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [0, 0, 0, 1, 0, -50, 100, 0, 0], true)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [1000, 5, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -11, -9000, 10000, -10000, -8000], true)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [1, 6001, 1, 2, 1, 1, 1, 1, 7, -9000, -1, -10000, -1, -1, -1, -1, 3], true)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [0, 0, -30, 14, 1, 0, 100, 0, 14, 0], true)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [-100, 50, -6, -80, 90, -50, 100, 30, -80, -70, 80, -30, -10, 10000, 10, -80, 90], true)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [1, 3, 3, 4, 5, 6, -7, -8, -9, -10, -12, -12], false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [10, -5, 7, 3, -4, 0, -5, -9, 3, 14, 3, -1], false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [0, 0, 0, 0, 0, 0, 1, 0, 0, 5, 0, 2, 0, 0, 0], true)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [0, 1, -1, 2, -3, -91, 3, -3, 6, -4, 5, -5], true)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [10, -5, -4, -1, 0, -6, -9, 2, 14, -1, 14, -1], false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [10, 90, -4, 7, -8, -4, -1, 0, -6, -9, 3, 2, 14, -1], false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [0, 1, -5, -1, 2, -2, 14, 3, -3, 4, -4, 5, -5], true)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [10, -5, 3, -4, -1, 0, -9, 3, 14], false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [1000, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, 3000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, 10000], true)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [10, -5, 7, 4, -4, -1, 0, 3, 10], true)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [-3, 11, -5, 12, 7, 3, -4, 0, -9, 3], true)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, 0, -81, -1, -1, -1], true)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [1, 1, 1, 1, -9, 1, 1, 1, 7, -9000, -1, -1, -1, -1, -1, 1], true)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [10, -5, -4, -1, 0, -6, -9, 3, -50, 3, 0], true)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [-100, 50, 70, -80, 90, 30, -90, -70, 80, 10, -80, 90, -70], true)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [0, 0, -4, 0, -9000, 1, 0, 0, 0, 1, 0], true)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [10, -5, 7, 4, -4, -1, -3, 3], true)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [10, -5, 7, 3, -4, -1, 0, -9, 3, 0], true)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [1000, -1000, 2000, -2000, 3000, -3000, -4000, -5000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, -10000, -5000, -6000, -6000], true)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [10, -5, 3, -4, -1, 0, -6, 51, 3, 14, -30, 3, -4], false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [-100, 50, -50, 70, -80, 90, -50, 8000, 30, -90, -70, 80, -30, 10, -80, 90, 70], true)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [3, 0, 0, 1, 0, 100, 0, 0, 0, 1], true)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [0, -1, 2, -2, 3, -3, 4, -4, 5, -5, 0, -2, 0], true)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [1000, -1000, 2000, -1999, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 9000, -9000, 10000, -10000], true)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [0, 0, 0, 1, 5, 0, -50, 100, 0, 0, 0], true)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [-5000, 0, -1, 2, -2, 3, -3, 4, -4, 5, 5, -5, 0], true)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [10, -5, 3, -4, -1, 0, -6, 51, 3, 14, -30, -4, -6], false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [10, -5, 3, -4, 6001, 0, -6, -9, 3, 14, -30, 3, -6], false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [10, -5, 3, -4, -1, 0, -6, -9, -90, -50, 4], true)
    puts "ok 899 HEP_OK_TOKEN"
    check(900, [-1, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, -1, 0, 0], true)
    puts "ok 900 HEP_OK_TOKEN"
  end

  def test_0018
    check(901, [1000, 6000, -1000, 2000, -2000, -8000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8000, 9000, -9000, 10000, -10000, -8000], true)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [0, -9, 0, 30, 0, 100, 0, 0, 100], true)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [1000, 6000, -1000, 2000, -2000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, -11, -9000, 10000, 80, -10000, -8000], true)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0], true)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [3, 0, 0, 1, 0, 100, 0, 0, 0, 0, 0], true)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [0, 0, 0, 0, 0, 1, 0], true)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [11, -1, 0, 0, -1, 0, 0, 0, 0, 0], true)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [10, 90, -4, 7, -8, -4, -1, 0, -6, -9, 3, 2, 14, -1, -4], false)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [10, -5, 4, -4, -1, 0, -9], true)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [0, 0, 100, 0, 101, 0, 0, 0], true)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [10, -5, 7, 4, 3, 9, -1, 0, 3], false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [-100, 50, 70, -80, 9000, -50, 100, 30, -82, -90, -70, 80, -30, -10, -7, -7, 10, -80, -70], true)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [1, 2, -5, -1, -2, -3, -4, 7, 8, -5, 6, 7, 8, 9, -6], true)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [-100, 50, 70, -80, 90, -50, 30, -90, -70, 7, -10, -80, 90], true)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [0, 0, 1, 0, 100, 0, 0, 0, 0], true)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [-5, 10, -5, 3, -10, -1, 0, -6, -9, 3, -50, 3, -5], true)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [1, 1, 2, 1, 4000, 3, 1, 1, 1, -1, -10000, -1, 11, -3, -3], true)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [0, -9000, -1, 2, -3, 3, -3, 4, -4, 5, 5, -5, 0], true)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [1, 5, 1, 2, 1, 1, 1, 1, -1, -1, -1, 0, -81, -1, -1, -1], true)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [1, 1, 1, 1, 1, 1, 1, 7, 80, -9000, -1, -1, -1, -1, -1, 1], true)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [1, 2, -5, -1, -2, -3, -4, -5, 6, 7, 8, 9, -6, 2, 6], true)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [1, 6001, -3000, -30, 1, 1, 1, 1, 7, -9000, -1, -10000, -1, -1, -1, -1, 3], true)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [1, 3, 5, 7, 7, 8, 9, 10, -9, -8, -7, -6, -4, -3, -2, -1, 9000, 9, 7, -1], true)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [-3001, 2, -2, 3, -1000, 4, -10000, -4, 1, 4, -5, 14, 0, -2], true)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [0, 1, -5, -1, 2, -2, 14, 3, -3, 4, -5, 5, -5], true)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [-100, 50, 70, -80, 90, -50, 30, -90, -70, 80, -30, 10, -80, 90, 30], true)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [3, 0, 0, 1, 0, 100, 0, 0, 0, 0, 1], true)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [-100, 50, 70, -80, 90, -50, 30, -90, 7, -10, -80, 90], true)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [1000, 5, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -6000, 7000, -7000, 8000, -8000, 30, -11, -9000, 10000, -10000, -8000], true)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [1, 0, 0, 0, 1, 0, 100, 0, 0, 0], true)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [-3, 11, -5, 12, 7, 3, -4, 0, -9, 3, 11, 3], true)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 3, -4, 3], false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [1, 6001, -3000, -30, 1, 1, 1, 7, -9000, -1, -10000, -1, -1, -1, -1, 3], true)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [1000, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8001, 9000, -9000, 10000, -10000, -5000, -2000, -4000], true)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [1000, -3001, -1000, 2000, -2000, 3000, -3000, 4000, -4000, 5000, -5000, 6000, -9, -6000, -7, -7000, 8000, -8001, 9000, -9000, 10000, -10000], true)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [-100, 50, 70, -80, 90, -50, 100, 30, -90, 80, -30, -10, -80, 90], true)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [1, 1, 2, 1, 1, -8001, 1, 1, -1, -1, -10000, -1, -1, -3], true)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [1000, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, -7000, 8000, -8001, 9000, -9000, 10000, -10000, -5000, -2000, -4000, 2000], true)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [1, 2, 3, 5, 5, 6, -7, -8, -9, -10, 9000, -7], false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [10, -5, -4, -1, 0, -6, -9, 2, 2999, 14, -1, 14, -6, -6, 0], true)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [10, -5, 7, 1000, -4, -1, 0, -5, -9, 3, 14, 3, 3], false)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [-1, 0, 1, 0, -1, 0, 0, 0, 0, 0], true)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [3, 0, 0, 1, 0, 100, 0, 0, 0, 0, 0, 0], true)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [-5, -4, -1, 0, -6, -9, 2, 14, 8000, 14, -6, -6, 0, -6], true)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [1, 1, -79, 1, -9000, 1, 1, 1, 1, -1, -1, -1, -1, 0, -1, -1, -1, 1], true)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [-100, 50, 70, -80, 90, -50, 30, -90, -70, 7, -10, -80, 90, -80], true)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [7, -8, -4, -1, 0, -6, 3, 14, 2, -1, -8], false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [0, -3001, 0, 100, 0, 101, 0, 0, 0], true)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [7, 3, -4, -2, 0, -9, 3, 14, 7], false)
    puts "ok 949 HEP_OK_TOKEN"
    check(950, [-100, 50, 5, -50, 70, -80, 90, -50, 8000, 30, -90, -70, 80, 101, 10, -80, 90], true)
    puts "ok 950 HEP_OK_TOKEN"
  end

  def test_0019
    check(951, [1, 2, 3, 4, 5, -6000, -7, -8, -9, -10, -11, -12], false)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [1, 6001, 1, 2, 1, 1, 1, 1, 7, -9000, -1, -10000, -1, -1, -1, -1, 3, -10000], true)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [-100, -81, 50, -50, 51, -80, 90, -50, 100, 30, -90, -70, 80, -30, -10], true)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [0, 0, 0, 0, 0, 0, 0, 2, -1, -1], true)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [1, 3, 3, 4, 5, 6, -7, -8, -9, -10, -12, -12, 5], false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [1000, -1000, 2000, -2000, 3000, -3000, -4000, 5000, -5000, 6000, -6000, 8001, -6001, 7000, -7000, 8000, -8000, 9000, -9000, 11, -10000, -5000], true)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [10, -5, 7, 3, -4, -1, 0, -5, -9, 3, 14, 3, -1, 10], false)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [-12, -5, 7, 3, -4, -9, 3], false)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [-100, 50, 70, -80, 90, -50, 100, -90, -70, 71, -91, -30, -10, 10, -80, 90], true)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [1, 1, -82, 1, 1, 1, 1, -1, -5000, -1, -1, -1, -1, -1, -1, -1, 1], true)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -3, -5, -2], true)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [10, -5, -80, 3, -4, -1, 0, -5, -9, 3, 14, 3, -4], false)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [3, -4, 0, 0, -9, 3], true)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [1, 1, 1, 1, 1, 1, 1, -1, 70, -1, -1, -1, -1, -1, -1, 1, -1], true)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [0, 0, 0, 0, 4000, 7000, 0, 0], true)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [7, 3, -4, -1, 7, 0, 14], false)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [-100, 50, 70, -80, 90, -50, -7, -90, -70, 80, -10, 10, -80, 90], true)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [0, 0, 0, 1, 0, -2, 3000, 0, 14, 0], true)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [0, 0, 1, 0, 100, 0, 0, 0, 0, 0], true)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, 0, -81, -1, -1, -1, 1], true)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [10, -5, -4, -1, 0, -6, -9, 3, -50, 3, 0, 3, 3], true)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [10, 90, -4, 70, -8, -4, 5, 0, -6, -9, 3, 7000, 14, 0, 0], true)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [-2, -2, 0, -1, 2, -2, 3, -3, 4, -4, 5, -5, -2, 0], true)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [10, -5, 3, -4, 0, 51, 3, -30, -4, -30, -6], false)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [10, -5, -4, -1, 0, -6, -9, 2, 2, 14, -1, -6, -6, 0], true)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [1, 1, 2, 1, 1, 1, 1, -1, -12, -1, -10000, -1, -1, -3, -3], true)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [-100, 50, 70, -80, 90, -80, -50, 30, -90, -70, 80, -30, 10, -80, 90], true)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [1, 5, 1, 2, 1, 1, 1, 1, -1, -1, -1, 0, -81, -1, -1, -1, -1], true)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [1, 1, 2, -5, -1, -2, -4, -5, 6, 7, 8, 9, -6, -4, -1], true)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [8, 0, 1, -1, 2, -2, 3, -3, 5, -4, 5, -5, 1], true)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [-100, 50, 70, -80, 91, 30, -50, 100, -90, -70, 80, -30, -10, 10, -80, 90], true)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [10, 90, -4, 7, -8, -4, -1, 0, -6, -9, 3, 2, 14, -1, -4, -4], false)
    puts "ok 982 HEP_OK_TOKEN"
  end
end
