require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = add(numbers)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [4, 88], 88)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [4, 5, 6, 7, 2, 122], 122)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [4, 0, 6, 7], 0)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [4, 4, 6, 8], 12)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [3, 5, 7, 9], 0)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [2, 4, 6, 8], 12)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [1, 2, 3, 4], 6)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [5, 4, 7, 2, 1], 6)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [0, 0, 0, 0, 0], 0)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [1, 3, 5, 7], 0)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [2, 3, 4, 5], 0)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [0], 0)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [1, 2, 3, 4, 5, 6], 12)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [2, 4, 6, 8, 10], 12)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [2, 4, 0, 8], 12)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [2, 3, 6, 8], 8)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [2, 3, 5, 4], 4)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [2, 3, 4, 5, 2], 0)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [8], 0)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [10, 2, 3, 5, 4], 2)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [10, 4, 3, 5, 4], 4)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [9, 9, 5, 7], 0)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 3, 4], 0)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [1, 2, 3, 4, 2], 6)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [6, 2, 3, 5, 4], 2)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [5, 3, 21, 64, 3, 1, 1], 64)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [2, 3, 5, 2], 2)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [2, 3, 2, 6, 8], 6)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [2, 3, 4, 5, 5], 0)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [10, 4, 3, 3, 5, 4], 8)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [0, 0, 0, 0], 0)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [1, 2, 3, 4, 2, 1, 3], 6)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [8, 3, 5, 2], 2)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [0, 0, 0, 0, 21, 0], 0)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [21, 3, 64, 5, 2], 0)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [2, 4, 5, 2], 6)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [5, 3, 21, 64, 3, 2, 64, 1, 1], 66)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [1, 3, 4, 4], 4)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [2, 4, 6, 8, 10, 10], 22)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [1, 3, 4, 5], 0)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [3, 2, 3, 5, 4], 2)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [1, 3, 4, 4, 3], 4)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [1, 2, 3, 4, 2, 1, 3, 3], 6)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [1, 2, 2, 4, 3, 2, 1, 3], 8)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [1, 2, 3, 4, 3, 2, 1, 3, 1], 8)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [2, 4, 6, 8, 64, 10, 10], 22)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [4, 4, 7, 2, 1], 6)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 21, 2, 3, 4], 0)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [1, 2, 3, 4, 3, 2, 1, 2], 10)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [2, 0, 2, 5, 2], 0)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [0, 0, 0, 6, 0], 6)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [1, 2, 2, 4, 3, 5, 2, 1, 3], 6)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [5, 21, 64, 3, 1, 1, 3], 0)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [1, 2, 2, 4, 3, 5, 2, 1, 3, 2], 8)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [6, 2, 3, 5, 4, 4, 4], 6)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [21, 5, 3, 64, 5, 2], 66)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [2, 3, 4], 0)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [4, 2, 3, 5, 2], 2)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [1, 3, 3, 4], 4)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [2, 3, 4, 5, 2, 4], 4)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [21, 5, 3, 6, 64, 5, 2], 6)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 2, 3, 4, 2, 1, 3, 2], 8)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [2, 4, 6, 8, 64, 3, 10, 3], 12)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 2, 3, 7, 4, 2, 1, 3, 1], 4)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [0, 0], 0)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [21, 3, 64, 2], 2)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [1, 3, 4, 4, 1], 4)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [6, 2, 3, 5, 4, 4, 4, 2], 8)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [1, 2, 2, 4, 3, 3, 2, 1, 3], 6)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [8, 3, 5, 2, 8, 2], 4)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [8, 1, 2, 3, 3, 2], 2)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [2, 3, 4, 5, 2, 4, 4], 4)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [7, 2, 3, 5, 4, 4, 9, 4, 2], 10)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [5, 21, 64, 3, 1, 1, 3, 21], 0)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [3, 4], 4)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [5, 3, 21, 64, 3, 1, 1, 1], 64)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, 3, 4, 4, 3, 4], 8)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [21, 5, 3, 6, 20, 64, 5, 2], 72)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [2, 3, 4, 8, 2], 8)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [8, 3, 5, 2, 8, 3], 2)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, 3, 5, 7, 1], 0)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [8, 8], 8)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [6, 2, 3, 5, 5], 2)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [9, 9, 5, 64], 64)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [2, 21, 3, 64, 2, 21], 64)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [1, 3, 5], 0)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, 3, 5, 7, 1, 7], 0)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [5, 3, 21, 64, 3, 1, 2, 1], 64)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [0, 8, 5, 2, 8, 2], 12)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [0, 8, 5, 2, 2, 8, 2], 18)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [21, 3, 64, 8, 2], 8)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [2, 4, 6, 64, 10, 10], 78)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [1, 2, 3, 4, 3, 2, 1, 3, 1, 3], 8)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [20, 21, 64, 3, 1, 1, 3, 21], 0)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [21, 3, 10, 64, 5, 2], 66)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [2, 3, 2, 6, 8, 8], 14)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [2, 3, 2, 6, 8, 1, 8], 6)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [0, 0, 0, 21, 0], 0)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [6, 2, 3, 5], 2)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-64, -4, 5, -78], -82)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [1, 5, 3, 8, 7, 10, 6, 9, 23, 2], 20)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30], 112)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [3, 6, 2, 7, 4, 8, 1, 9, 10, 5], 14)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [11, 22, 33, 44, 55, 66, 77, 88, 99, 100], 320)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 110)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 3, 5, 7, 9, 12, 15, 18], 30)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [2, 4, 6, 8, 10, 11, 13, 15], 12)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 4, 3, 8, 7, 10, 14], 22)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29], 728)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 10, 12, 14], 32)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10], 110)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [9, 4, 6, 10, 11, 13, 15], 14)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [122, 9, 4, 6, 10, 11, 13, 15], 6)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [122, 9, 4, 6, 10, 11, 13, 15, 13], 6)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [11, 22, 33, 44, 55, 66, 77, 88, 99, 100, 99], 320)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10], 98)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 42, 13, 14, 15, 16, 17, 18, 19, 20, 10], 52)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20], 18)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 4, 3, 8, 7, 10], 22)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 99, 18, 19, 20, 10], 98)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [3, 6, 7, 4, 8, 1, 9, 10, 5], 20)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [1, 5, 3, 8, 7, 1, 10, 6, 9, 23, 2], 14)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 9, 17, 18, 19, 20], 68)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [3, 6, 7, 4, 8, 1, 9, 10, 5, 10], 30)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8], 1036)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [122, 9, 4, 6, 10, 11, 13, 15, 13, 10], 16)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17], 110)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [3, 6, 7, 4, 8, 1, 9, 10, 5, 8], 28)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [11, 22, 33, 44, 55, 66, 77, 88, 99, 100, 100, 55], 320)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [3, 920, 7, 4, 8, 0, 9, 10, 5], 934)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [16, 15, 4, 6, 26, 10, 11, 13, 15], 16)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [16, 15, 4, 6, 26, 10, 11, 13, 15, 13], 16)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 187], 1036)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8], 620)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 5, 8, 7, 10, 6, 9, 23, 2, 7], 6)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100], 1042)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [3, 5, 7, 9, 2, 6, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100], 720)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, 3, 5, 7, 9, 920, 12, 15, 18], 920)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [3, 5, 7, 9, 2, 6, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187], 936)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7, 8], 570)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [1, 3, 5, 7, 16, 9, 0, 12, 15, 18], 30)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [11, 22, 33, 44, 55, 66, 77, 88, 99, 55, 99], 220)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [1, 5, 3, 8, 1, 1, 26, 10, 44, 9, 2], 18)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7, 8, 187], 570)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 14, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16], 18)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [1, 5, 3, 8, 8, 1, 1, 26, 10, 44, 9, 2], 80)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [1, 5, 3, 8, 7, 10, 6, 9, 23, 2, 9], 20)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 42, 13, 14, 15, 16, 17, 18, 19, 10], 42)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 5, 3, 8, 7, 6, 9, 23, 2], 14)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28, 7, 8, 187], 1036)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9], 1042)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [16, 44, 15, 4, 6, 26, 11, 13, 15], 74)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 13, 14, 15, 17, 18, 19, 20], 56)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [2, 4, 8, 10, 11, 13, 15], 14)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 12, 13, 14, 15, 16, 99, 18, 19, 20, 3, 3], 98)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1, 5, 11, 3, 8, 7, 10, 6, 9, 23, 2, 9], 6)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [1, 29, 5, 8, 7, 10, 6, 9, 23, 2], 20)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20], 80)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [12, 22, 33, 44, 55, 66, 77, 88, 99, 100, 100], 320)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [1, 3, 5, 7, 9, 12, 15, 18, 15, 15], 30)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [11, 22, 33, 44, 55, 66, 77, 88, 66, 99, 100], 220)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [3, 6, 4, 8, 1, 9, 10, 5], 14)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 42, 13, 14, 15, 17, 18, 19, 10], 76)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [2, 4, 6, 13, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30], 124)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 42, 13, 14, 15, 16, 17, 18, 19, 20, 10], 140)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14], 28)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [3, 5, 7, 9, 2, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7], 620)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [2, 8, 10, 11, 13, 2], 10)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10], 106)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 42, 37, 29], 686)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [1, 3, 7, 10, 1, 1], 10)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [1, 2, 3, 4, 5, 6, 7, 13, 9, 11, 12, 42, 13, 14, 15, 17, 19, 10], 78)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 66, 187, 920, 42, 37], 1672)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 7, 8], 578)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16], 114)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44], 242)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 555, 7, 8], 612)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [16, 15, 4, 6, 26, 10, 26, 13, 15, 13], 16)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [1, 3, 8, 8, 1, 1, 26, 10, 44, 9, 2], 18)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [1, 3, 5, 7, 16, 9, 29, 12, 15, 18], 30)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [3, 6, 4, 8, 1, 9, 10, 5, 3], 14)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 3, 5, 7, 9, 12, 15, 15, 1], 12)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15], 80)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [9, 4, 5, 10, 11, 555, 13, 15], 14)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 12, 1, 14, 15, 16, 99, 18, 19, 20, 3, 3, 10], 98)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [19, 1, 4, 3, 8, 7, 10], 0)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [16, 6, 15, 4, 6, 26, 10, 11, 13, 15], 36)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [3, 3, 6, 7, 4, 8, 1, 9, 10, 5, 8], 8)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [1, 7, 10, 1, 1], 0)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5], 950)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44], 186)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [16, 3, 5, 7, 187, 11, 13, 2, 4, 6, 8, 10, 12, 14], 32)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [1, 5, 3, 8, 7, 6, 9, 2], 16)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [11, 67, 22, 33, 44, 55, 66, 88, 99, 100, 100, 55], 188)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [1, 5, 3, 8, 7, 6, 9, 2, 8], 16)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [16, 15, 6, 26, 10, 11, 13, 15, 11], 26)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [3, 6, 7, 4, 8, 1, 8, 3, 10, 5, 10, 5], 10)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10], 48)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [122, 9, 4, 6, 10, 11, 13, 15, 13, 10, 13], 16)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 7, 10, 2, 1], 2)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [6, 4, 5, 10, 11, 555, 15], 14)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [3, 5, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100], 722)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [30, 1, 5, 3, 8, 7, 10, 6, 9, 23, 2], 6)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [8, 1, 5, 3, 8, 7, 6, 9, 2, 8], 8)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [122, 9, 4, 6, 10, 11, 13, 15, 13, 13], 6)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 28, 7, 8, 187, 37], 194)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44, 66], 186)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [16, 1, 15, 6, 26, 10, 11, 13, 11, 15], 16)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [1, 5, 7, 10, 6, 9, 23, 2, 7], 12)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [2, 8, 10, 11, 13, 7, 2], 8)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [1, 3, 5, 7, 9, 920, 12, 15, 18, 1], 920)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [3, 556, 6, 7, 4, 8, 1, 9, 10, 5], 564)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 7, 8], 1042)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [3, 6, 5, 7, 920, 9, 920, 12, 15, 18], 36)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [9, 4, 5, 6, 10, 11, 555, 13, 15], 10)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [3, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15], 50)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 66, 187, 920, 42, 37, 66], 1672)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [1, 5, 8, 7, 10, 6, 100, 9, 23, 2, 7], 8)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [0, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10], 48)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [16, 6, 26, 10, 11, 13, 15, 11], 16)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 3, 8, 7, 6, 9, 2], 0)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [1, 5, 3, 8, 7, 10, 20, 9, 23, 2, 9], 20)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [9, 4, 5, 187, 10, 11, 555, 37, 13, 15], 4)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [1, 5, 3, 8, 1, 1, 26, 10, 44, 9, 556, 2], 20)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [0, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 17, 14, 15, 16, 17, 18, 19, 20, 10], 48)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 7, 17, 18, 19, 20, 10], 70)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [1, 2, 3, 3, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 20, 10], 92)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [1, 3, 5, 7, 9, 12, 15, 15, 1, 15], 12)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [3, 3, 6, 7, 4, 8, 1, 9, 10, 6, 5, 8, 8], 22)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [1, 5, 8, 7, 10, 8, 6, 100, 9, 23, 2, 7], 108)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [1, 5, 2, 3, 8, 7, 17, 6, 9, 23, 2, 9, 17, 2], 8)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [3, 22, 1, 6, 7, 4, 8, 1, 9, 10, 5, 8, 8, 1], 50)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [122, 9, 4, 6, 10, 11, 13, 15, 13, 13, 6], 6)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [16, 122, 5, 7, 187, 11, 13, 2, 4, 6, 8, 10, 12, 14], 154)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [6, 4, 5, 10, 11, 15], 14)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [9, 4, 5, 5, 10, 11, 555, 13, 15], 4)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 556], 1506)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [1, 3, 5, 7, 9, 12, 14, 15, 15], 12)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 3, 5, 7, 9, 10, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14], 46)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2], 100)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [3, 6, 2, 7, 6, 4, 8, 1, 9, 10, 5], 20)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [2, 4, 6, 13, 187, 8, 10, 12, 14, 17, 18, 20, 22, 26, 24, 26, 28, 30], 126)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 66, 187, 920, 42, 37, 66, 10, 9], 1682)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 42, 37, 99, 29], 272)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [11, 22, 33, 54, 44, 55, 66, 77, 66, 100, 44, 54], 230)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [11, 67, 22, 33, 44, 55, 66, 88, 99, 100, 100, 55, 88], 188)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44, 33, 100], 286)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 42, 13, 14, 15, 19, 18, 19, 10, 4], 80)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15], 80)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [3, 4, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 10, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15], 72)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9], 80)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [16, 15, 4, 26, 10, 11, 13, 15], 26)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [16, 6, 15, 4, 7, 26, 10, 11, 13, 15], 36)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [16, 15, 4, 6, 26, 10, 11, 13, 15, 11, 13], 16)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [1, 2, 4, 4, 5, 6, 7, 13, 9, 11, 12, 42, 13, 14, 15, 17, 19, 10], 78)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 42, 37, 99, 29, 5], 272)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [11, 67, 22, 33, 44, 55, 66, 88, 8, 100, 100, 55, 88], 188)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [1, 3, 5, 12, 7, 9, 920, 12, 15, 18, 920, 920], 962)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [3, 5, 7, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 6, 100, 8, 5, 556], 1178)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [122, 67, 4, 6, 10, 11, 13, 15, 13, 13, 4], 6)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 7], 110)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [1, 5, 3, 8, 7, 10, 6, 9, 24, 2], 20)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [2, 6, 13, 187, 8, 10, 12, 14, 17, 18, 20, 22, 26, 24, 26, 28, 30], 122)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [122, 9, 4, 10, 11, 13, 15, 13, 10, 122], 132)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [3, 1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 10], 40)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10], 94)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [3, 5, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 2], 722)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [3, 6, 7, 8, 1, 9, 10, 5, 10], 14)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [3, 1, 2, 3, 4, 5, 6, 1, 7, 17, 8, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2], 18)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [11, 22, 33, 44, 98, 66, 88, 99, 99], 132)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [2, 8, 10, 12, 11, 13, 7, 2], 22)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [9, 4, 5, 10, 11, 555, 13, 15, 10], 14)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [2, 8, 10, 11, 7, 2], 10)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [4, 6, 4, 5, 10, 11, 15], 6)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [122, 9, 4, 6, 10, 11, 15, 13], 6)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [1, 3, 5, 7, 19, 9, 12, 15, 18, 15, 15], 0)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [3, 1, 2, 3, 4, 5, 6, 54, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15], 74)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [1, 5, 3, 8, 8, 1, 1, 26, 10, 44, 9, 2, 8], 80)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [2, 8, 10, 11, 7, 1, 2, 2], 10)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 54, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10], 90)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 1, 100, 66, 187, 920, 42, 37], 828)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [122, 9, 6, 10, 11, 13, 15, 13, 10], 10)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [3, 1, 101, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16], 114)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [16, 0, 1, 15, 6, 26, 10, 11, 13, 11, 15], 26)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 16], 128)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [1, 5, 3, 8, 6, 9, 2], 8)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [6, 4, 5, 10, 11, 15, 6], 14)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [4, 6, 5, 10, 11, 5, 15], 16)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [2, 8, 10, 2, 11, 13, 2], 10)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2], 16)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [9, 4, 6, 10, 11, 13, 15, 13, 13], 14)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9], 80)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44], 242)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [55, 3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 11, 13, 14, 15, 16, 99, 18, 19, 20, 3, 3, 99], 22)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 100], 342)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [4, 5, 10, 11, 15], 0)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [122, 9, 5, 6, 10, 11, 13, 15, 13, 13, 6], 6)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [3, 920, 7, 8, 0, 9, 10, 5], 928)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [19, 1, 4, 8, 7, 10], 18)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 2, 3, 4, 5, 6, 7, 13, 9, 11, 42, 13, 14, 15, 17, 19, 10], 12)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [9, 4, 6, 10, 11, 13, 15, 13, 4], 14)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17], 48)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [3, 22, 1, 6, 7, 4, 8, 1, 9, 9, 5, 23, 8, 1], 32)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [11, 22, 33, 44, 55, 14, 66, 77, 88, 99, 100, 99], 80)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9], 68)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [3, 6, 7, 4, 8, 1, 8, 10, 5, 10, 5, 3], 30)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [11, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44, 33, 100], 298)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [122, 4, 6, 10, 11, 13, 15, 13, 13, 6], 20)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [2, 4, 6, 13, 8, 10, 14, 16, 18, 20, 22, 24, 26, 28, 30], 102)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [1, 5, 8, 7, 8, 6, 100, 9, 23, 2, 7], 8)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [3, 1, 3, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9], 80)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [3, 1, 3, 3, 4, 10, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9], 36)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [2, 4, 5, 8, 13, 15], 12)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 8, 13], 114)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [9, 4, 5, 5, 11, 555, 12, 13, 15], 4)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, 3, 5, 7, 16, 9, 29, 12, 15, 12], 24)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [3, 1, 2, 3, 3, 5, 6, 98, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 5, 19, 20, 10], 134)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [1, 4, 5, 2, 3, 8, 7, 17, 6, 9, 23, 2, 9, 17, 2, 2], 18)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 3, 5, 7, 9, 920, 12, 15, 18, 9], 920)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [3, 1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 20, 18, 19, 20, 10], 60)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [6, 3, 6, 4, 8, 1, 9, 10, 5, 3], 14)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 28, 7, 28, 187, 37], 214)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [1, 5, 3, 8, 1, 5, 555, 26, 10, 44, 9, 1], 78)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [122, 9, 4, 6, 10, 11, 13, 15, 10], 6)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [6, 4, 5, 10, 15, 6, 6, 6], 26)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [0, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 2, 13, 14, 15, 16, 17, 18, 19, 20, 10], 48)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [3, 22, 1, 6, 7, 4, 8, 1, 9, 9, 5, 23, 8, 1, 3], 32)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 55], 242)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [1, 3, 5, 7, 9, 920, 12, 4, 14, 18, 9], 942)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [3, 1, 2, 3, 4, 5, 6, 7, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20], 38)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [122, 9, 4, 6, 10, 11, 32, 15, 13, 10, 9], 16)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [3, 7, 9, 3, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29], 1036)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [3, 5, 7, 2, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7], 932)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 556], 716)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [1, 3, 5, 9, 12, 15, 15, 1, 15], 0)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [0, 2, 4, 5, 6, 7, 2, 9, 6, 10, 11, 12, 3, 17, 14, 15, 16, 17, 18, 19, 20, 10, 17], 34)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [10, 2, 8, 10, 11, 13, 7, 2, 11], 14)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [16, 15, 6, 26, 10, 11, 13, 15, 11, 67, 13], 26)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 9, 17, 18, 20, 20, 9], 32)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 27, 7, 8, 187, 37], 166)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [3, 5, 7, 8, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9], 1050)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [3, 5, 7, 9, 2, 6, 187, 10, 556, 3, 187, 920, 42, 37, 30, 7, 8, 187, 7, 3], 936)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [0, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5], 950)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [3, 5, 7, 9, 2, 6, 187, 10, 556, 3, 187, 12, 42, 37, 30, 7, 8, 187, 7, 67], 28)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [8, 1, 5, 3, 8, 7, 6, 9, 12, 8], 8)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [9, 4, 6, 11, 11, 13, 15, 10], 14)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [3, 1, 2, 3, 100, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20], 80)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20], 30)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [3, 5, 4, 8, 1, 9, 10, 5, 10], 8)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [3, 5, 7, 9, 2, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9], 642)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [2, 4, 6, 13, 23, 187, 8, 10, 0, 14, 17, 18, 20, 22, 26, 24, 26, 28, 30, 8], 128)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [122, 9, 5, 6, 10, 11, 13, 15, 13, 13, 6, 13], 6)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [11, 22, 33, 54, 32, 44, 55, 66, 77, 66, 100, 44, 54], 296)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [3, 1, 2, 3, 3, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 10], 60)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [3, 1, 2, 3, 4, 5, 6, 7, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 9, 17, 187, 20, 20], 36)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [3, 5, 4, 8, 8, 1, 9, 10, 5, 10], 28)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 555, 7, 8, 100], 712)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [52, 87, 31, 67, 556, 33, 3, 5, 99, 7, 52], 0)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [9, 4, 5, 7, 10, 11, 555, 13, 15], 4)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [3, 7, 8, 0, 9, 10, 5, 6, 8], 16)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [2, 8, 10, 11, 7, 1, 2, 9, 2], 8)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [1, 5, 3, 556, 8, 8, 1, 1, 26, 10, 44, 9, 2, 8], 582)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [3, 2, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 9, 17, 18, 20, 20, 15], 48)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [3, 7, 9, 3, 101, 122, 6, 8, 10, 556, 100, 187, 920, 42, 29, 101], 728)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [3, 6, 4, 8, 1, 9, 5], 14)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [6, 4, 5, 10, 11, 555, 554, 15], 14)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 16], 80)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [31, 8, 10, 11, 13, 2, 31], 10)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [4, 5, 4, 5, 10, 11, 15], 0)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 22], 264)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [11, 24, 32, 54, 44, 55, 66, 77, 88, 66, 28, 89, 100, 44, 22], 188)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [3, 5, 7, 2, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7, 7], 932)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [3, 5, 7, 9, 2, 6, 187, 10, 20, 556, 3, 187, 12, 42, 37, 30, 7, 8, 187, 7], 652)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [3, 5, 7, 9, 2, 6, 187, 10, 187, 20, 556, 3, 187, 12, 42, 37, 30, 7, 8, 187, 7], 48)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [1, 3, 5, 7, 19, 9, 12, 15, 54, 15, 15, 7], 0)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [11, 33, 54, 44, 55, 66, 77, 26, 66, 100, 44, 33, 100, 100], 336)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [1, 3, 3, 7, 10, 1, 1], 0)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [3, 6, 4, 1, 9, 10, 5, 3], 16)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [6, 15, 4, 7, 26, 10, 11, 13, 15], 10)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [11, 22, 33, 44, 55, 77, 88, 66, 99, 100], 232)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 18, 29, 7, 8, 6, 100, 8, 5, 556], 716)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [3, 5, 7, 7, 16, 9, 0, 12, 15, 18], 30)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 42], 620)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [122, 9, 4, 6, 10, 123, 11, 13, 15, 13, 13], 6)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [16, 15, 6, 26, 10, 11, 13, 15, 10], 26)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 28, 6, 8, 187, 9], 1072)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [1, 5, 8, 7, 10, 6, 100, 9, 23, 2, 7, 7], 8)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [9, 4, 6, 11, 23, 13, 15, 10, 15], 14)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [3, 1, 2, 3, 100, 4, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 7], 84)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [2, 8, 10, 2, 11, 13, 2, 8], 18)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [3, 66, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20], 146)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2], 108)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [3, 2, 8, 10, 11, 7, 1, 2, 2], 14)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [1, 7, 10, 1], 0)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [1, 3, 8, 1, 1, 26, 10, 44, 9, 2, 3], 72)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [122, 4, 6, 10, 11, 13, 15, 13, 6, 15], 14)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [6, 4, 5, 10, 11, 555, 14, 555], 14)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [9, 4, 5, 6, 9, 10, 11, 555, 13, 15], 20)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [2, 920, 7, 4, 8, 0, 9, 10, 5], 934)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [9, 4, 6, 11, 23, 13, 15, 10, 15, 11], 14)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [3, 5, 7, 9, 2, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9, 556, 2], 644)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [2, 10, 2, 11, 13, 2, 6], 12)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [4, 5, 10, 11, 15, 10], 10)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [9, 4, 5, 187, 10, 11, 555, 37, 13], 4)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [2, 8, 7, 10, 11, 7, 1, 2, 9, 2], 22)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [3, 5, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8], 1032)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 28, 14, 4], 144)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [55, 1, 7, 10, 10, 1, 1, 7], 10)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [9, 4, 6, 11, 23, 13, 15, 15], 4)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [2, 8, 10, 7, 52, 7], 8)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [16, 6, 26, 42, 11, 13, 15, 11], 48)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [1, 3, 5, 7, 9, 12, 15, 15, 1, 15, 9], 12)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [9, 4, 6, 10, 11, 13, 15, 10], 24)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 87, 14, 15, 16, 17, 18, 19, 20, 10], 98)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [3, 22, 1, 6, 7, 8, 1, 9, 9, 6, 23, 8, 1], 50)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 3, 13, 14, 15, 16, 17, 19, 20, 10, 17], 66)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [11, 22, 33, 54, 44, 55, 66, 77, 42, 66, 99, 100, 44, 55], 242)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [6, 4, 5, 11, 10, 11, 15], 4)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 4], 110)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 54, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 3], 90)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9, 1], 68)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1, 3, 5, 12, 7, 9, 920, 12, 919, 15, 18, 920, 920], 944)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [3, 55, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9, 1], 44)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14, 8], 36)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [1, 7, 10, 9, 1, 1], 0)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [1, 7, 10, 7], 0)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [52, 87, 31, 67, 556, 33, 5, 99, 7, 52], 52)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [66, 3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 27, 7, 8, 187, 37], 1486)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 16, 28], 128)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [11, 22, 33, 54, 44, 55, 66, 77, 66, 100, 44, 54, 55], 230)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16, 12], 114)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [5, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 9, 42, 37, 29, 7, 8], 570)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [5, 7, 9, 2, 6, 8, 10, 556, 102, 187, 920, 42, 18, 29, 7, 8, 6, 100, 8, 5, 556, 5], 716)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 6, 42, 13, 14, 15, 17, 18, 19, 10], 54)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [16, 15, 6, 26, 11, 13, 15, 10, 10], 36)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [12, 22, 33, 44, 55, 66, 87, 99, 100, 100], 232)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [3, 5, 7, 12, 9, 2, 6, 187, 10, 556, 3, 187, 23, 920, 42, 37, 30, 7, 8, 187, 7, 3], 1490)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [3, 5, 7, 9, 2, 6, 6, 8, 10, 556, 99, 187, 920, 42, 37, 29, 7, 8, 6, 100], 720)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [3, 5, 7, 9, 2, 122, 6, 8, 10, 100, 1, 187, 42, 37, 29], 230)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [3, 5, 7, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 6, 100, 8, 5, 556, 29], 1178)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [3, 5, 7, 9, 2, 122, 6, 8, 10, 88, 100, 187, 42, 37, 29, 29], 218)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [6, 15, 4, 7, 26, 10, 11, 15, 4], 10)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [2, 4, 6, 13, 23, 187, 8, 10, 0, 14, 17, 18, 20, 22, 26, 23, 26, 28, 30, 8], 104)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [3, 1, 2, 3, 4, 5, 6, 7, 122, 17, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20], 68)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [16, 6, 26, 10, 11, 13, 25, 15, 11], 16)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [9, 3, 6, 7, 4, 8, 1, 9, 5, 8, 6], 16)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [3, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 16], 54)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [3, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 15], 50)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 66], 308)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [1, 5, 3, 8, 1, 26, 10, 44, 9, 2, 44], 80)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [4, 5, 10, 11, 10], 0)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [1, 3, 3, 7, 10, 1, 1, 3], 0)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 7, 2], 112)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8], 716)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [122, 9, 4, 6, 10, 13, 15, 9], 6)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [55, 3, 1, 2, 3, 55, 4, 5, 7, 17, 8, 18, 10, 10, 11, 13, 14, 15, 16, 99, 18, 19, 20, 8, 3, 3, 99], 38)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [11, 22, 33, 54, 44, 55, 66, 66, 44, 54, 55, 66], 262)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [3, 1, 2, 3, 4, 5, 6, 1, 7, 17, 8, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 187, 10, 2], 18)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [2, 4, 8, 10, 11, 13, 15, 4], 18)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [1, 2, 3, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10], 34)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [3, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 19, 42, 37, 29, 7, 8, 6, 100, 2], 144)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 7, 8, 6], 1048)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [122, 9, 4, 6, 557, 13, 15, 13, 10], 6)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 42, 13, 14, 15, 17, 18, 19, 10, 17], 76)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [3, 6, 557, 4, 8, 1, 9, 10, 5, 10], 30)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [122, 9, 5, 6, 557, 13, 15, 13, 10], 6)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [11, 22, 33, 44, 55, 77, 88, 66, 99, 100, 44], 232)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [3, 5, 7, 11, 8, 2, 6, 8, 10, 556, 100, 187, 920, 37, 28, 6, 8, 187, 9], 572)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [122, 9, 4, 6, 10, 11, 15, 10], 16)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [3, 556, 6, 7, 4, 8, 1, 9, 10, 5, 7], 564)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [2, 4, 6, 8, 10, 14, 16, 18, 20, 22, 24, 26, 28, 30, 28, 14, 4], 136)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 17], 80)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [16, 15, 4, 6, 26, 11, 13, 15, 11, 13], 6)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 30, 920, 42, 37, 29, 555, 23, 8, 100], 742)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [16, 122, 5, 7, 187, 11, 13, 2, 4, 6, 8, 12, 14, 12], 154)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [1, 3, 5, 7, 9, 12, 14, 15, 15, 14], 26)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7], 570)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [3, 1, 2, 3, 4, 5, 6, 7, 28, 17, 8, 9, 10, 23, 11, 13, 14, 15, 17, 18, 19, 20], 38)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [3, 3, 123, 7, 4, 8, 1, 9, 10, 5, 8, 4], 12)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [55, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10], 94)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [9, 4, 5, 6, 10, 11, 555, 13, 15, 9], 10)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [1, 10, 9, 1, 37], 10)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 920, 67, 920], 2882)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [3, 22, 1, 6, 7, 4, 8, 9, 9, 5, 23, 8, 1, 3], 40)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [3, 1, 2, 3, 100, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 13, 17, 18, 20], 78)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [30, 1, 5, 3, 8, 7, 10, 6, 9, 23, 2, 9], 6)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 42, 37, 29, 5, 42], 314)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [16, 44, 15, 4, 6, 26, 11, 13, 15, 16], 90)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 89, 17, 20, 20, 15, 9, 9, 9], 80)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [1, 3, 5, 7, 920, 12, 15, 18, 1], 30)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [30, 1, 5, 3, 52, 7, 10, 6, 9, 23, 2, 9], 6)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [1, 5, 8, 7, 10, 919, 100, 9, 23, 2, 7], 2)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [3, 6, 2, 7, 4, 8, 1, 9, 10, 88], 102)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [8, 122, 9, 4, 6, 10, 13, 15, 9], 136)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [4, 6, 11, 11, 15, 10], 16)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [11, 1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10], 32)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [7, 3, 1, 101, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 29, 19, 20, 16], 44)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [8, 1, 5, 6, 3, 8, 7, 6, 9, 2, 8], 22)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [4, 5, 555, 4, 5, 100, 10, 11, 15], 104)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [2, 4, 6, 8, 10, 12, 14, 16, 20, 22, 24, 26, 28, 30], 118)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [3, 1, 2, 3, 4, 5, 6, 7, 18, 8, 9, 10, 11, 13, 14, 15, 17, 18, 19, 20], 56)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [5, 6, 4, 5, 7, 10, 11, 15, 5], 16)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [1, 3, 5, 7, 9, 1, 12, 4, 14, 18, 9], 22)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [3, 8, 2, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15], 86)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [4, 6, 11, 11, 15, 10, 11, 11], 16)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [9, 4, 5, 5, 12, 11, 555, 10, 13, 15, 5], 14)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [1, 3, 5, 29, 7, 9, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14], 36)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 18], 66)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [1, 3, 5, 7, 19, 9, 12, 15, 18, 15, 15, 3], 0)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [3, 6, 7, 4, 8, 1, 9, 10, 5, 3], 20)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 44, 8, 187], 614)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [1, 3, 5, 4, 7, 19, 9, 12, 15, 54, 15, 15, 7], 70)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 42, 13, 14, 15, 16, 17, 18, 19, 20, 10, 42], 52)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [27, 11, 22, 33, 44, 55, 14, 66, 77, 88, 99, 100, 99], 254)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [4, 5, 11, 10, 11, 11], 10)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [3, 5, 7, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7, 7], 620)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [1, 2, 28, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 8, 13], 114)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [3, 22, 6, 7, 4, 8, 9, 9, 5, 23, 8, 9, 3], 30)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [3, 1, 2, 3, 4, 5, 6, 7, 18, 8, 9, 10, 11, 13, 14, 15, 17, 18, 19, 20, 1], 56)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [3, 22, 1, 6, 7, 4, 8, 1, 9, 9, 5, 23, 8, 0, 1, 3], 32)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [9, 4, 5, 5, 12, 11, 555, 10, 13, 15, 5, 13], 14)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [5, 6, 4, 5, 7, 10, 11, 5], 16)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [3, 1, 2, 3, 4, 5, 6, 7, 28, 17, 8, 9, 10, 23, 11, 13, 14, 15, 17, 18, 19, 20, 18], 38)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [3, 1, 2, 8, 3, 4, 5, 6, 7, 17, 8, 9, 10, 18, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 17], 56)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [3, 22, 1, 6, 7, 8, 9, 9, 6, 23, 8, 1], 36)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [3, 1, 2, 3, 3, 5, 6, 98, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 5, 19, 20, 10, 20], 154)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [1, 5, 3, 8, 1, 26, 10, 44, 9, 2, 44, 1, 8], 80)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7, 8, 3], 162)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [122, 9, 5, 123, 10, 11, 13, 15, 13, 13, 6, 13], 0)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 29, 7, 8, 6, 100, 8, 5], 1044)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [6, 4, 5, 15, 10, 11, 14, 555], 4)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 32, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 556], 1506)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [9, 4, 5, 5, 33, 10, 11, 555, 13, 15], 14)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [22, 33, 44, 55, 66, 77, 88, 99, 100], 0)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [6, 15, 4, 7, 26, 10, 11, 25, 13, 15], 10)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [3, 8, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 20, 10, 17, 18, 20, 20, 15], 82)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [920, 7, 4, 8, 0, 9, 10, 5], 8)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [3, 1, 101, 3, 4, 5, 6, 7, 17, 8, 14, 11, 11, 12, 13, 14, 15, 919, 17, 18, 19, 20, 10, 16], 88)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [77, 5, 6, 5, 7, 10, 11], 10)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, 3, 5, 7, 920, 12, 18, 1, 7], 12)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [122, 9, 6, 10, 11, 13, 15, 13, 10, 10], 20)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [1, 30, 1, 5, 3, 8, 7, 10, 6, 9, 23, 2, 9], 50)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [9, 4, 5, 12, 19, 11, 555, 37, 13, 15], 16)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 1], 48)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [2, 5, 8, 7, 10, 6, 9, 23, 2, 100], 106)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [122, 9, 6, 10, 11, 13, 15, 10], 20)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [3, 22, 6, 7, 4, 8, 9, 9, 5, 23, 8, 9, 3, 9], 30)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [16, 6, 15, 26, 4, 7, 26, 10, 11, 13, 15], 42)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1, 3, 5, 7, 9, 1, 12, 4, 14, 9], 4)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [2, 4, 6, 13, 187, 919, 8, 10, 12, 14, 17, 18, 44, 20, 22, 26, 24, 26, 28, 30], 148)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [122, 9, 4, 6, 10, 11, 13, 15, 13, 13, 6, 122], 128)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [1, 3, 5, 7, 9, 12, 15, 15, 1, 15, 19], 12)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [3, 8, 17, 2, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15, 11], 56)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [5, 3, 8, 7, 10, 6, 9, 24], 30)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 9, 9], 950)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [2, 10, 2, 11, 13, 54, 2, 6], 70)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [3, 2, 27, 10, 11, 7, 1, 2, 2], 14)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [11, 33, 54, 44, 55, 77, 88, 66, 100, 44], 154)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [11, 67, 22, 33, 44, 2, 55, 66, 88, 8, 100, 100, 55, 88, 67], 264)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 33, 20, 10, 8, 13], 114)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [1, 3, 7, 9, 12, 15, 18], 0)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [3, 6, 7, 4, 8, 1, 8, 3, 10, 5, 10, 102, 5, 5], 112)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 4], 14)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [1, 5, 8, 8, 10, 6, 9, 23, 2, 7], 14)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, 2, 3, 4, 5, 6, 7, 9, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17], 102)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [6, 4, 5, 555, 10, 15, 6, 6, 6, 6], 16)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [3, 1, 2, 3, 4, 5, 67, 6, 7, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 16], 86)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [4, 5, 5, 12, 11, 555, 10, 13, 15, 5], 12)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [16, 0, 1, 15, 11, 6, 26, 10, 13, 11, 15], 16)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [3, 55, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 16, 9, 17, 20, 20, 15, 9, 9, 1], 60)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [16, 44, 16, 4, 6, 26, 11, 13, 15], 74)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [2, 8, 11, 12, 11, 13, 7, 2], 22)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [55, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 5, 3, 13, 15, 16, 17, 18, 19, 20, 10, 18], 98)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [1, 2, 3, 4, 5, 6, 7, 13, 9, 11, 12, 42, 13, 14, 15, 17, 19, 10, 19], 78)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [3, 5, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 187], 722)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [1, 3, 5, 17, 9, 920, 12, 15, 18], 920)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [1, 3, 8, 8, 1, 1, 26, 10, 45, 9, 2], 18)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [4, 5, 10, 11, 15, 1, 6], 0)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [11, 24, 32, 54, 44, 55, 66, 77, 43, 88, 66, 28, 89, 100, 44, 22], 316)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [0, 2, 3, 4, 6, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 17, 14, 15, 16, 17, 18, 19, 20, 10], 48)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [3, 1, 2, 3, 100, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 14, 16, 9, 17, 18, 20, 20], 80)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [16, 6, 15, 4, 6, 26, 11, 13, 15], 36)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [2, 3, 4, 7, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 4], 104)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [1, 2, 3, 4, 5, 6, 7, 8, 9, 37, 10, 11, 12, 54, 3, 13, 14, 20, 15, 16, 17, 18, 19, 20, 10, 3], 148)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [3, 1, 2, 7, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 12, 13, 14, 15, 16, 99, 18, 19, 20, 3, 3, 12], 32)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [16, 1, 15, 6, 26, 10, 11, 13, 11], 16)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [3, 1, 2, 3, 3, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 10, 3, 2], 60)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [1, 4, 3, 8, 7], 12)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [1, 45, 8, 7, 6, 26, 9, 2, 26], 28)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [11, 22, 33, 54, 32, 44, 55, 66, 77, 66, 100, 44, 54, 44], 340)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [3, 5, 9, 2, 6, 3, 8, 10, 556, 100, 187, 37, 29, 7, 8, 6], 118)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [1, 2, 28, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 6, 15, 16, 17, 18, 19, 20, 10, 8, 13, 18], 124)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [3, 5, 99, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 9, 29], 728)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, 3, 5, 7, 9, 12, 15, 18, 15, 15, 18], 30)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [3, 8, 2, 557, 4, 5, 6, 43, 17, 8, 9, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15], 86)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [2, 0, 20, 3, 8, 7, 6, 9, 1, 2], 2)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9, 1, 9], 68)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [3, 7, 4, 8, 1, 9, 10, 5, 3], 8)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [1, 3, 5, 7, 9, 12, 15, 15, 15], 12)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [16, 122, 5, 7, 187, 16, 11, 13, 2, 4, 6, 8, 10, 12, 14], 162)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 3, 5, 7, 9, 11, 15, 15, 1], 0)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [3, 8, 2, 557, 4, 5, 6, 43, 17, 8, 3, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15, 20], 106)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [16, 14, 4, 6, 26, 10, 11, 122, 15, 26], 178)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [55, 3, 1, 17, 2, 3, 4, 5, 7, 17, 8, 18, 10, 10, 11, 13, 14, 15, 16, 99, 18, 19, 20, 8, 3, 3, 99, 19], 36)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [6, 15, 4, 7, 37, 26, 10, 11, 25, 13, 15], 26)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [2, 4, 6, 42, 8, 10, 14, 16, 18, 20, 22, 24, 26, 28, 30, 28, 14, 4], 176)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, 2, 3, 4, 5, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 7], 86)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [122, 122, 4, 6, 557, 13, 15, 13, 10], 128)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [12, 22, 33, 44, 55, 66, 43, 87, 99, 100, 100], 232)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [4], 0)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [1], 0)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [2, 1], 0)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [1, 2], 2)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [2, 4, 6], 4)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [3, 7, 9, 11, 15, 23], 0)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [3, 5, 100, 7, 9, 12, 15, 18], 30)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [11, 22, 33, 66, 44, 67, 77, 88, 99, 100], 276)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [2, 4, 6, 6, 10, 11, 13], 10)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13], 110)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30], 142)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16], 142)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 26, 28, 30], 112)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [2, 4, 6, 19, 8, 10, 11, 13, 15], 14)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [11, 22, 33, 44, 55, 66, 77, 88, 99, 44], 264)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [3, 6, 2, 7, 4, 8, 1, 9, 10], 14)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [1, 3, 5, 1, 9, 12, 15, 18], 30)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [13, 3, 5, 1, 9, 12, 15], 12)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [3, 5, 100, 7, 9, 12, 18], 12)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [11, 22, 33, 44, 55, 66, 77, 88, 99, 99], 220)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6], 118)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [11, 22, 33, 44, 66, 67, 77, 88, 99, 100], 254)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 138)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 10, 14, 11], 18)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100], 252)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [11, 22, 33, 66, 67, 77, 88, 99, 100], 88)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4], 118)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [2, 4, 6, 8, 10, 12, 14, 16, 18, 37, 22, 24, 26, 28, 30], 92)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [11, 22, 33, 66, 68, 67, 77, 88, 99, 100], 276)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [2, 4, 6, 8, 10, 12, 16, 18, 20, 22, 24, 26, 28, 30, 30], 120)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [2, 4, 6, 8, 10, 19, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16], 138)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [11, 22, 33, 66, 68, 67, 77, 88, 98, 100], 276)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [1, 2, 3, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 48)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [11, 22, 33, 66, 44, 67, 77, 88, 37, 100], 276)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [2, 4, 12, 6, 8, 10, 11, 13, 15], 20)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [11, 22, 33, 44, 55, 65, 77, 88, 99, 99, 11], 154)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [3, 5, 7, 9, 12, 18], 18)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [3, 5, 100, 7, 8, 101, 12, 15, 18, 15], 0)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 4, 3, 8, 16, 7, 10, 14], 26)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [11, 22, 33, 66, 68, 67, 77, 98, 100, 98], 284)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [11, 22, 33, 66, 44, 67, 77, 88, 99], 176)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [23, 11, 22, 33, 66, 68, 67, 77, 88, 98, 100, 100], 266)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [11, 22, 33, 66, 44, 66, 77, 88, 37, 100], 342)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [11, 22, 33, 66, 68, 67, 77, 99, 100], 88)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [11, 8, 33, 66, 67, 77, 88, 99, 100], 74)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [3, 5, 7, 9, 2, 122, 6, 7, 10, 556, 100, 187, 920, 42, 37, 29], 720)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [1, 4, 3, 8, 16, 7, 10, 14, 16], 26)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14], 28)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [2, 4, 7, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 26, 28, 30], 112)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [1, 4, 3, 8, 16, 7, 10, 14, 1, 16, 1], 42)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [22, 33, 44, 55, 66, 77, 88, 99, 44, 22], 22)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 1], 138)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [1, 4, 3, 8, 16, 7, 10, 14, 8, 17], 26)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14, 9], 28)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [1, 15, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 19, 20], 62)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [2, 4, 7, 17, 10, 8, 10, 12, 14, 42, 18, 20, 17, 24, 26, 28, 30], 138)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [1, 2, 3, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20], 68)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [1, 4, 3, 8, 1, 16, 7, 9, 14, 8, 17, 7], 36)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [11, 8, 33, 66, 67, 77, 88, 99, 100, 87], 74)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [3, 6, 2, 7, 4, 8, 1, 9, 5], 14)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [3, 5, 101, 7, 9, 12, 18], 12)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [11, 22, 33, 10, 66, 67, 77, 88, 99, 100], 220)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [11, 22, 33, 66, 68, 67, 77, 920, 88, 99, 100], 1008)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 100], 96)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16, 4], 146)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [1, 15, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 19, 20, 19], 62)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [3, 6, 2, 7, 8, 1, 9, 10], 16)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [55, 11, 22, 33, 44, 55, 66, 77, 88, 99, 99], 0)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 19, 12, 14], 26)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [2, 4, 6, 8, 10, 16, 18, 20, 22, 24, 26, 28, 12, 30, 30], 130)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [11, 22, 33, 10, 44, 55, 88, 77, 88, 99, 10, 100], 132)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [3, 6, 2, 7, 4, 8, 1, 9, 10, 3], 14)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [3, 5, 100, 7, 9, 12, 6], 12)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [2, 4, 6, 8, 10, 13, 15], 12)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4, 2, 4], 120)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [11, 22, 33, 10, 44, 55, 88, 7, 77, 88, 99, 10, 100], 130)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 12], 142)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4, 2, 4, 18], 138)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 6], 142)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [1, 55, 2, 55, 3, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 20, 12], 78)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [11, 8, 33, 66, 67, 77, 88, 99, 100, 77], 74)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [3, 6, 2, 7, 4, 1, 9, 10], 16)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [11, 22, 33, 67, 77, 88, 99, 100], 210)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [2, 4, 6, 19, 8, 10, 11, 13, 15, 4, 4], 18)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [1, 2, 3, 4, 5, 6, 7, 8, 5, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 12, 20], 102)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [2, 4, 6, 11, 17, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6], 118)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [65, 3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29], 1038)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [11, 33, 66, 67, 77, 88, 99, 100], 188)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [11, 8, 33, 66, 67, 77, 88, 100, 77], 174)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [23, 11, 22, 33, 66, 37, 12, 67, 77, 88, 98, 100, 100, 11], 188)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [11, 22, 33, 44, 66, 67, 77, 88, 99, 100, 66], 254)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [11, 22, 2, 33, 67, 77, 88, 99, 100], 22)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14, 14], 28)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [65, 3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 920, 42, 37, 29], 606)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [3, 5, 7, 9, 2, 122, 6, 7, 10, 556, 100, 187, 920, 42, 37, 122, 29], 842)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [3, 5, 28, 101, 23, 7, 9, 12, 18], 12)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [1, 2, 3, 4, 5, 6, 7, 5, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 12, 20], 32)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [3, 6, 2, 7, 4, 8, 1, 10, 3], 24)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [2, 4, 6, 8, 1, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16, 4], 146)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [22, 33, 69, 66, 68, 67, 77, 920, 99, 100], 1086)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [11, 22, 44, 55, 66, 77, 88, 99, 100], 22)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [2, 4, 6, 8, 10, 12, 14, 16, 18, 37, 22, 24, 26, 28, 30, 16, 18], 108)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [3, 5, 100, 6, 9, 12, 6], 18)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [11, 22, 33, 68, 67, 77, 88, 98, 100], 188)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [1, 2, 3, 4, 5, 6, 3, 26, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13], 128)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [3, 2, 7, 4, 1, 9, 10], 6)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [11, 22, 33, 12, 44, 55, 14, 66, 77, 88, 2, 99, 44, 99], 188)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18], 138)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [1, 4, 3, 8, 16, 7, 10, 14, 8, 7, 67, 8], 34)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [3, 6, 24, 7, 4, 8, 1, 9, 10], 14)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6], 94)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100, 10], 262)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [1, 2, 3, 4, 5, 42, 67, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18], 66)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [11, 22, 33, 100, 55, 66, 77, 88, 99, 44], 320)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [3, 5, 100, 77, 9, 12, 18], 12)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [2, 4, 6, 8, 1, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 31, 16, 4], 116)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [2, 4, 556, 6, 8, 10, 11, 13, 15], 20)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 100], 74)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [3, 6, 4, 2, 7, 4, 8, 1, 9, 5], 12)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [1, 29, 3, 8, 16, 7, 10, 14], 22)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [11, 22, 33, 12, 44, 54, 14, 66, 77, 88, 2, 99, 44, 99], 242)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [3, 6, 2, 7, 19, 8, 1, 9, 5], 14)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [1, 4, 3, 8, 16, 7, 10], 12)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [1, 4, 3, 8, 16, 7, 10, 14, 7, 7, 67, 8], 34)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [11, 22, 33, 78, 44, 55, 66, 77, 88, 99, 44], 100)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [2, 6, 6, 10, 11, 13], 16)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [11, 22, 33, 44, 66, 67, 77, 99, 100, 66], 132)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [11, 22, 33, 12, 44, 55, 14, 66, 77, 88, 2, 99, 44], 188)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 100, 67], 96)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [11, 22, 9, 33, 66, 67, 77, 88, 99, 100], 210)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [11, 22, 33, 68, 67, 77, 88, 99, 100], 90)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [3, 6, 2, 7, 8, 9, 10], 6)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [3, 5, 7, 9, 12, 18, 12], 18)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 67, 15, 16, 17, 18, 19, 20, 1, 10], 84)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [11, 22, 33, 55, 65, 88, 99, 99, 11], 110)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [2, 4, 8, 10, 12, 16, 14, 18, 20, 22, 24, 26, 28, 30, 30, 16, 22], 142)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [11, 22, 33, 10, 44, 55, 88, 77, 88, 24, 10, 100], 156)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [11, 22, 68, 67, 77, 88, 98, 100], 210)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2], 66)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [1, 4, 3, 8, 16, 7, 10, 8, 14, 16], 36)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [78, 11, 22, 33, 66, 68, 67, 77, 98, 100], 168)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100, 33], 252)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [11, 22, 33, 44, 55, 77, 88, 99, 10, 100, 33], 166)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [187, 1, 2, 3, 4, 24, 5, 42, 7, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2], 76)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [13, 3, 5, 1, 9, 1, 12, 15], 0)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [187, 1, 2, 18, 4, 4, 24, 5, 42, 7, 187, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2], 32)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [11, 22, 33, 10, 44, 55, 88, 7, 77, 88, 99, 100], 220)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28], 756)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [3, 7, 4, 1, 9, 10], 10)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [1, 5, 3, 8, 7, 10, 6, 9, 23], 18)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [11, 22, 44, 55, 66, 77, 88, 99, 100, 77], 22)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [11, 22, 33, 10, 66, 67, 77, 88, 99, 100, 77], 220)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 5], 728)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 187, 29], 728)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 28, 30, 16], 114)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [3, 5, 100, 7, 9, 12, 15, 33], 12)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [3, 6, 2, 6, 7, 4, 8, 1, 10, 3], 16)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [187, 1, 2, 18, 4, 4, 24, 5, 42, 7, 187, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2, 17, 18], 32)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [11, 8, 33, 66, 66, 77, 67, 88, 99, 100], 262)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [78, 3, 5, 100, 7, 9, 12, 15, 18], 100)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [2, 7, 17, 10, 8, 10, 12, 14, 42, 18, 20, 17, 24, 26, 28, 30, 17], 108)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [2, 4, 6, 8, 10, 12, 16, 18, 20, 22, 24, 26, 28, 30, 30, 30], 150)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [3, 69, 2, 7, 4, 8, 1, 9, 10, 3], 8)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [11, 22, 33, 66, 67, 77, 88, 99, 101], 88)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [3, 6, 2, 7, 8, 920, 9, 10], 936)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [11, 22, 33, 55, 65, 88, 99, 99, 10], 110)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [11, 22, 33, 10, 44, 55, 88, 7, 77, 99, 10, 100, 100], 132)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [2, 4, 8, 10, 12, 16, 14, 18, 101, 22, 24, 26, 28, 30, 30, 16, 22], 142)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [2, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 23, 13, 28, 6], 64)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [1, 3, 5, 7, 9, 11, 13, 2, 3, 6, 8, 13, 10, 14, 11], 22)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [88, 6, 2, 7, 19, 8, 1, 9, 5, 9], 14)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [11, 22, 33, 44, 65, 77, 88, 99, 99, 11], 66)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [22, 11, 22, 33, 10, 44, 55, 88, 77, 88, 99, 10, 100, 100], 330)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [13, 78, 3, 5, 1, 9, 1, 12, 15], 90)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [3, 5, 100, 55, 98, 7, 9, 12, 6], 12)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [2, 4, 6, 17, 10, 8, 10, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6], 74)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 2], 728)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 37, 3, 2], 68)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [78, 67, 11, 22, 33, 66, 68, 67, 77, 98, 100], 186)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 138)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [1, 3, 5, 7, 9, 12, 15, 18, 15], 30)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [3, 6, 2, 6, 7, 4, 8, 1, 10, 3, 6], 16)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [11, 22, 33, 12, 44, 55, 14, 66, 77, 88, 3, 99, 44, 5, 88], 188)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [22, 33, 44, 55, 66, 77, 88, 99, 44, 22, 77], 22)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [13, 5, 8, 9, 12, 15], 0)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [2, 4, 6, 17, 10, 8, 10, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6, 23, 10, 14], 88)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [11, 22, 44, 55, 66, 77, 88, 99, 100, 77, 77], 22)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [22, 33, 44, 55, 66, 77, 100, 88, 99, 44, 22, 77], 132)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [11, 22, 33, 44, 68, 77, 99, 100, 66], 166)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [2, 4, 6, 88, 10, 12, 14, 16, 18, 20, 22, 24, 28, 30, 16], 194)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [2, 4, 8, 10, 12, 16, 14, 18, 101, 22, 24, 26, 28, 30, 16, 22], 148)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [11, 8, 33, 66, 66, 10, 77, 67, 88, 99, 100], 84)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [1, 15, 4, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 13, 20, 19], 62)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [22, 33, 69, 66, 68, 67, 101, 77, 920, 99, 18, 66, 67], 132)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66], 174)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [2, 4, 6, 8, 10, 11, 11, 15], 12)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [11, 22, 33, 44, 66, 8, 67, 4, 77, 88, 99, 100], 266)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [11, 22, 33, 44, 66, 22, 67, 77, 88, 99, 100, 77], 88)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 12, 14, 9], 26)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [2, 6, 11, 17, 8, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6], 120)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100, 10, 88], 262)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [11, 22, 34, 66, 44, 67, 77, 88, 99, 100], 276)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [11, 33, 2, 66, 1, 88, 99], 154)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [1, 2, 16, 7, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13], 110)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [11, 8, 89, 33, 66, 67, 77, 88, 99, 100], 196)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [13, 5, 26, 8, 9, 12, 37], 20)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [1, 5, 1, 9, 12, 15, 18, 5], 0)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [3, 6, 2, 7, 4, 8, 1, 9, 5, 7], 14)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [11, 22, 33, 12, 44, 54, 14, 66, 77, 88, 99, 44, 99], 286)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [23, 11, 22, 33, 66, 68, 67, 77, 88, 98, 100, 100, 68, 23], 266)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [11, 8, 89, 33, 66, 67, 88, 99, 100], 8)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [1, 2, 3, 4, 5, 42, 7, 7, 556, 42, 10, 11, 12, 13, 14, 15, 16, 17, 31, 19, 20], 90)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [5, 1, 2, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18], 80)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [3, 6, 2, 7, 4, 8, 1, 0, 9, 5], 14)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [1, 3, 8, 7, 10, 23], 0)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [2, 4, 6, 8, 10, 11, 11, 15, 8, 4], 16)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [88, 6, 2, 7, 19, 1, 67, 9, 5, 9], 6)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 100, 66], 274)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [8, 4, 12, 6, 13, 8, 10, 12, 13, 15], 30)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [78, 11, 22, 33, 66, 68, 67, 77, 100], 68)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 6)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [3, 5, 100, 77, 54, 9, 12, 18], 18)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [11, 8, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 100, 66], 404)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [11, 22, 33, 66, 67, 77, 68, 88, 99, 101], 176)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [2, 6, 10, 11, 13], 6)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [22, 44, 55, 66, 77, 100, 88, 99, 44, 22, 77], 232)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [11, 22, 32, 68, 67, 77, 88, 98, 100], 188)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [11, 21, 33, 44, 55, 89, 77, 88, 99, 10, 100], 142)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [11, 8, 76, 33, 66, 67, 88, 99, 100, 77, 76, 100, 66], 108)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [1, 3, 5, 6, 7, 9, 8, 11, 13, 4, 6, 20, 9, 12, 14, 9], 42)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 2], 1040)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 37, 3, 2, 5, 20, 18], 88)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [34, 1, 2, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 15], 46)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [22, 44, 55, 66, 77, 100, 88, 99, 44, 22, 37], 232)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [23, 11, 22, 33, 66, 37, 67, 77, 88, 98, 100, 100, 11, 77], 198)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [11, 22, 21, 33, 68, 67, 77, 88, 98, 100], 210)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [78, 67, 11, 22, 33, 66, 68, 77, 98, 100], 188)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [11, 22, 33, 44, 54, 66, 68, 88, 99, 44], 264)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 67, 65], 96)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [11, 8, 89, 33, 66, 67, 77, 88, 99, 100, 33], 196)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [11, 22, 44, 55, 66, 77, 88, 99, 100, 78, 77, 88, 100], 188)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [2, 4, 6, 88, 10, 12, 14, 16, 15, 20, 22, 24, 28, 30, 16, 16, 24], 210)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [3, 5, 7, 9, 2, 122, 7, 10, 556, 187, 920, 42, 37, 122, 29], 296)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [11, 22, 33, 10, 44, 55, 88, 21, 7, 77, 88, 99, 100], 32)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [2, 6, 6, 10, 11, 13, 13], 16)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [11, 11, 22, 33, 66, 67, 77, 68, 88, 99, 101], 68)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [11, 22, 33, 10, 0, 55, 88, 21, 7, 77, 88, 99, 100], 32)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [11, 68, 34, 66, 44, 67, 77, 88, 99, 100], 322)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [3, 6, 2, 7, 8, 6, 920, 9, 10], 12)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [2, 6, 5, 10, 11, 13], 16)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [1, 2, 3, 4, 5, 42, 16, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 48)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [2, 4, 6, 8, 10, 12, 14, 16, 18, 37, 22, 37, 24, 26, 28, 30, 16, 18], 114)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [21, 22, 33, 55, 65, 88, 99, 99, 11], 110)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 3, 100, 187, 920, 42, 37, 29, 2], 1708)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20], 100)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [2, 4, 6, 28, 8, 13, 10, 11, 13, 15], 32)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [11, 22, 33, 44, 54, 14, 66, 77, 88, 99, 44, 99], 80)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [1, 3, 5, 7, 17, 9, 8, 11, 13, 4, 88, 8, 9, 12, 14, 9], 24)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [11, 8, 30, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 66], 240)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [3, 556, 2, 7, 8, 9, 10, 3], 556)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [11, 22, 33, 66, 68, 67, 77, 920, 88, 99, 100, 99], 1008)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [11, 22, 44, 55, 66, 77, 88, 99, 100, 77, 77, 77], 22)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [11, 8, 33, 66, 67, 77, 88, 100, 77, 67], 174)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [11, 22, 44, 55, 66, 77, 88, 99, 100, 11], 22)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [11, 22, 44, 55, 66, 1, 88, 99, 100, 77], 22)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 11, 13, 14, 16, 18, 19, 20], 110)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [1, 2, 3, 4, 5, 7, 8, 22, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 28)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [1, 4, 3, 8, 16, 7, 10, 14, 16, 7], 26)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [3, 5, 55, 98, 7, 9, 12, 6, 12], 104)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [101, 11, 8, 33, 66, 66, 10, 77, 67, 88, 99, 100, 66], 254)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 26, 28, 30, 17], 112)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [3, 100, 55, 98, 7, 9, 12, 6, 3], 204)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [11, 8, 33, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66], 338)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [11, 22, 33, 6, 66, 68, 67, 77, 88, 100, 67], 196)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [1, 4, 3, 8, 20, 16, 7, 10, 14, 8, 7, 67, 7], 46)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [11, 8, 89, 33, 66, 67, 77, 88, 99, 100, 8], 196)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 88], 262)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [55, 11, 22, 68, 33, 45, 66, 77, 88, 99, 99], 68)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [2, 4, 7, 17, 10, 8, 10, 12, 14, 42, 18, 20, 17, 24, 25, 28, 30], 138)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [3, 33, 5, 7, 9, 122, 6, 19, 7, 10, 556, 100, 187, 920, 42, 37, 29, 10], 1162)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [1, 4, 3, 8, 16, 7, 10, 14, 8, 17, 8], 26)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [11, 10, 76, 33, 44, 55, 88, 33, 77, 88, 99, 10, 100], 108)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 65, 100], 196)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [2, 6, 11, 17, 8, 8, 10, 12, 14, 16, 18, 20, 17, 54, 24, 13, 28, 29, 6], 116)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [78, 11, 22, 34, 66, 68, 67, 77, 98, 100], 202)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [11, 22, 33, 66, 44, 67, 77, 66, 88, 99], 154)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [1, 4, 3, 8, 16, 7, 10, 14, 16, 7, 16, 8], 34)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [3, 6, 28, 9, 7, 19, 8, 1, 9, 5], 6)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [3, 5, 28, 101, 23, 7, 9, 12, 18, 28], 40)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [1, 3, 5, 7, 17, 9, 8, 11, 13, 4, 88, 8, 9, 12, 14, 9, 17], 24)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16, 12], 154)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [11, 22, 3, 44, 55, 66, 88, 0, 100, 77], 132)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [11, 22, 33, 10, 44, 55, 88, 21, 7, 77, 88, 100], 132)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [17, 33, 2, 66, 1, 88], 154)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [8, 4, 12, 6, 13, 8, 10, 8, 13, 15], 26)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [88, 6, 2, 7, 19, 8, 1, 9, 5, 9, 1], 14)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [11, 8, 33, 66, 66, 77, 88, 99, 100, 66], 140)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [2, 4, 6, 19, 8, 10, 11, 13, 15, 4, 4, 8, 15], 26)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [11, 22, 44, 55, 66, 77, 87, 99, 100, 77], 22)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [11, 22, 33, 44, 68, 77, 920, 100, 66], 166)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [1, 4, 3, 8, 16, 7, 10, 16], 28)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [11, 22, 98, 33, 12, 44, 54, 14, 66, 77, 88, 99, 44, 99], 80)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [3, 556, 2, 7, 8, 9, 31, 10, 3, 556], 1122)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [3, 28, 5, 7, 9, 2, 122, 6, 8, 10, 556, 3, 100, 187, 920, 42, 37, 29, 2], 88)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [2, 4, 6, 19, 8, 37, 11, 13, 22], 4)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [2, 4, 6, 8, 10, 8, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30], 130)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [65, 3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 26, 37, 29], 1038)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [11, 22, 33, 10, 55, 88, 7, 77, 99, 10, 100, 100], 230)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [11, 22, 16, 55, 66, 77, 88, 99, 100], 22)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [11, 22, 33, 100, 55, 66, 77, 88, 99, 44, 22], 320)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [11, 8, 33, 66, 77, 88, 99, 100, 87], 262)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [11, 22, 101, 10, 44, 55, 88, 21, 7, 77, 88, 100], 132)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [11, 22, 33, 78, 44, 55, 66, 77, 88, 99, 44, 55], 100)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [11, 22, 44, 55, 66, 77, 88, 99, 100, 11, 11], 22)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [3, 5, 7, 9, 2, 122, 7, 10, 556, 187, 920, 42, 122, 29], 174)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [11, 22, 33, 66, 44, 66, 77, 88, 36, 100], 342)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [11, 22, 33, 44, 68, 77, 921, 100, 66, 100], 266)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [11, 8, 89, 33, 66, 67, 88, 99, 100, 88, 100], 96)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [3, 6, 2, 7, 7, 19, 8, 1, 9, 5, 6], 6)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [11, 8, 33, 33, 66, 67, 77, 88, 99, 100, 7, 76, 100, 66, 7], 338)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [3, 6, 2, 7, 4, 8, 1, 9, 10, 3, 3], 14)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [12, 11, 33, 66, 67, 77, 88, 99, 100], 66)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [8, 33, 66, 66, 77, 67, 88, 22, 100], 88)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [11, 22, 33, 6, 66, 67, 68, 67, 77, 88, 99, 65, 100], 116)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [11, 22, 101, 10, 44, 55, 88, 21, 7, 77, 88, 100, 7], 132)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [3, 5, 7, 9, 101, 2, 122, 6, 8, 10, 556, 100, 187, 920, 41, 37, 29, 5], 1038)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 77, 100, 66, 100, 66], 274)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [2, 4, 55, 88, 10, 12, 14, 16, 18, 20, 22, 24, 28, 30, 16, 28], 222)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [11, 11, 22, 33, 66, 66, 77, 68, 88, 99, 101], 134)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [3, 5, 7, 9, 101, 2, 122, 6, 8, 10, 556, 100, 187, 920, 41, 37, 29, 5, 187], 1038)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [3, 6, 24, 7, 4, 8, 0, 9, 10], 14)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [11, 67, 68, 34, 66, 44, 67, 77, 88, 99], 78)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [3, 6, 2, 7, 4, 8, 1, 9, 10, 2], 16)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [3, 6, 24, 7, 4, 8, 1, 10, 10, 4], 28)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [11, 22, 44, 55, 66, 77, 88, 99, 100, 77, 77, 77, 44], 22)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [11, 23, 36, 32, 68, 67, 77, 88, 98, 100], 220)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [3, 101, 7, 9, 12, 18], 18)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [1, 2, 3, 4, 5, 42, 7, 7, 556, 42, 10, 11, 12, 13, 14, 15, 16, 17, 31, 19, 20, 42], 132)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [11, 22, 33, 44, 68, 77, 100, 66, 100], 132)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [2, 4, 6, 8, 1, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 31, 16, 41], 112)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [11, 8, 30, 66, 67, 77, 88, 77, 99, 100, 77, 76, 100, 66, 66], 316)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [2, 4, 6, 17, 10, 8, 10, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6, 23, 10, 15], 74)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [1, 2, 3, 4, 5, 42, 7, 7, 42, 29, 10, 11, 11, 13, 14, 16, 18, 19, 20], 64)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [4, 6, 88, 10, 12, 14, 16, 15, 20, 22, 24, 28, 30, 16, 16, 24], 120)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 17, 20], 118)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [11, 33, 67, 77, 88, 99, 100], 0)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [1, 4, 3, 8, 7, 10, 14, 16, 7, 16, 8], 54)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [11, 8, 33, 66, 66, 77, 67, 88, 3, 99, 100], 162)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [11, 22, 33, 10, 32, 0, 55, 88, 21, 7, 77, 88, 99, 12, 100], 220)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [3, 5, 100, 54, 101, 9, 12, 15, 18], 54)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [23, 11, 22, 33, 100, 55, 66, 77, 88, 99, 44], 0)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [5, 1, 2, 3, 4, 5, 42, 7, 7, 9, 11, 12, 69, 12, 14, 15, 16, 17, 18, 19, 20, 18], 42)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [11, 22, 98, 33, 12, 44, 54, 14, 66, 77, 88, 99, 44, 66], 146)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [1, 15, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 19], 62)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [22, 3, 5, 28, 101, 23, 7, 9, 12, 18], 46)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14, 9, 9], 28)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [1, 2, 34, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 99, 17, 20], 44)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [3, 5, 28, 101, 23, 7, 187, 12, 18], 12)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], 104)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [1, 55, 2, 55, 3, 4, 5, 42, 7, 1, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 20, 78], 118)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [3, 6, 1, 7, 4, 8, 1, 0, 9, 5], 14)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [1, 55, 2, 55, 3, 4, 5, 42, 7, 1, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 20, 78, 78], 196)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [3, 6, 1, 7, 4, 8, 1, 0, 9, 5, 0], 14)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [3, 6, 24, 7, 4, 8, 1, 10, 10, 4, 7, 24], 52)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [100, 1, 29, 3, 8, 16, 7, 10, 14], 26)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 7, 12, 14, 9], 26)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [13, 5, 26, 8, 9, 12], 20)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [3, 5, 7, 4, 12, 18, 12], 22)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [65, 11, 8, 33, 33, 66, 67, 77, 88, 99, 100, 7, 76, 100, 66, 7], 166)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [2, 4, 6, 6, 10, 11, 13, 11], 10)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [12, 8, 33, 66, 67, 77, 99, 100, 77, 100], 274)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [11, 22, 33, 10, 44, 55, 88, 21, 7, 77, 88, 100, 21], 132)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [65, 3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 920, 42, 37, 29, 42], 606)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [6, 6, 10, 11, 13, 13], 6)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 5, 187], 728)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [2, 7, 4, 8, 1, 0, 9, 5], 8)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [23, 11, 22, 33, 66, 37, 67, 77, 88, 98, 100, 100, 11, 77, 98], 198)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 6, 19, 20, 37, 77, 2, 5, 20, 18, 17, 16], 126)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [1, 3, 5, 7, 9, 8, 11, 13, 4, 4, 6, 8, 9, 12, 14, 11], 32)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [1, 4, 3, 5, 16, 7, 10, 14, 10], 18)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [11, 8, 89, 33, 67, 77, 88, 99, 100, 37, 33], 8)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [1, 2, 34, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 32, 99, 17, 20, 42, 17], 64)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [13, 5, 8, 12, 15], 12)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [23, 11, 22, 33, 100, 55, 23, 66, 77, 88, 99, 45], 154)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 4, 17, 18, 19, 20, 1], 100)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [4, 6, 6, 10, 11, 13], 16)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [11, 22, 33, 10, 44, 55, 88, 7, 77, 99, 10, 100, 55], 132)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4, 2, 4, 18, 18], 138)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [33, 5, 100, 77, 54, 9, 18, 3], 0)
    puts "ok 997 HEP_OK_TOKEN"
  end
end
