require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = next_smallest(numbers)
    assert(expected.eql?(got), "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, [1, 2, 3, 4, 5], 2)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [5, 1, 4, 3, 2], 2)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [], nil)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [1, 1], nil)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [1, 1, 1, 1, 0], 1)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [-35, 34, 12, -45], -35)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [1, 2, 3, 4, 5, 6], 2)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [10, 8, 14, 9, 7, 15], 8)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [-5, -3, -2, -8, -1], -5)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [2, 2, 2, 2, 2, 2, 3, 3, 3, 3], 3)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [4, 4, 4, 4, 4, 4, 4], nil)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [2, 2, 2, 3, 3, 3], 3)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [5, 5, 5, 5, 1], 5)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [7, 6, 5, 4], 5)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [0, 0, 0, 0, 1, 1, 1], 1)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, 4, 2, 6, 9, 0, -1, -5], -1)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [4, 15, 4, 4, 3, 4, 4, 4], 4)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [7, 5, 4, 5], 5)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [7, 6, 5, 4, 4], 5)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 2], 3)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [1, 4, 2, 6, 9, 0, -1, -5, 1], -1)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [5, 5, 5, -5, 5, 1], 1)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [4, 4, 4, 4, 4, 4, 4, 4], nil)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [2, 2, 1, 2, 2, 10, 2, 3, 3, 3, 3], 2)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [4, 4, 4, 5, 4, 4, 4], 5)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [1, 4, 10, 6, 9, 0, -1, -5, 1, -1], -1)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, 4, 2, 6, 9, 0, -1, -5, -5], -1)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [4, 15, 4, 4, 3, 4, 4, 4, 4], 4)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [5, 5, 2, 5, 5, 1, 5, 5], 2)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [6, 5, 5, 5, 1], 5)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [5, 5, 5, -5, 5, 1, 1], 1)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [5, 2, 5, 2, 5, 5, 5, 1, 5, 5], 2)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [-5, 5, 5, 5, -5, 5, 1], 1)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [9, 2, 2, 2, 3, 3, 3], 3)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [7, -2, 10, 4], 4)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [10, 8, 14, 9, 15], 9)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [13, 10, 8, 14, 9, 7], 8)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [3, 1, 4, 2, 6, 9, 0, -1, -5, -1], -1)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 2, 2], 3)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [7, 6, 5, 4, 8, 4], 5)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [2, 2, 2, 2, 1, 1, 3, 3, 3, 3, 2, 2], 2)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [5, 2, 5, 5, 14, 5, 5], 5)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [10, 8, 14, 7, 9, 7, 15], 8)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [2, 2, 2, 2, 3, 1, 1, 3, 3, 3, 3, 2, 2, 2], 2)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [7, 15, 4, 4, 3, 4, 4, 4, 4], 4)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [2, 6, 9, 0, -1, -5, -5], -1)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [2, 2, 2, 2, 3, 1, 1, 3, 3, 3, 3, 2, 2, 2, 1], 2)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [5, 2, 5, 2, 5, 5, 10, 5, 1, 5, 5], 2)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [4, 4, 4, 4, 5, 4], 5)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [6, 6, 5, 5, 5, 1], 5)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [8, 14, 7, 9, 7, 15], 8)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 2, 3], 3)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [4, 4, 4, 4, 4, 5, 4, 4], 5)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [10, 8, 14, 7, 9, 7, 7], 8)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [7, 15, 4, 4, 3, 4, 4, 4, 4, 3, 15], 4)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [10, 8, 14, 9, 14], 9)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [4, 4, 15, 4, 4, 5, 4], 5)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [4, 4, 5, 10, 4, 4, 10], 5)
    puts "ok 57 HEP_OK_TOKEN"
    check(59, [8, 14, 7, 9, 7, 15, 7], 8)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [6, 5, 5], 6)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 4, 2, 6, 9, 0, -1, -5, 9], -1)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [10, 8, 14, 9, 7, 10, 15], 8)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [4, 4, 15, 4, 4, 5, 4, 4], 5)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [5, 5, 5, 5, -5, 5, 1], 1)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [2, 2, 2, 2, 2, 2, 3, 4, 3, 3, 3], 3)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [10, 8, 14, 9, 7, 15, 9], 8)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [15, 4, 4, 3, 4, 4, 4], 4)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [2, 2, 2, 2, 3, 2, 1, 3, 3, 3, 3, 2, 2, 2, 1], 2)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [1, 4, 2, 6, -6, 9, -5, 9, 9], -5)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [7, 15, 4, 3, 4, 4, 4, 4, 3, 15], 4)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [7, 6, 5, 4, 4, 7], 5)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [7, 6, 5, 3, 4, 7], 4)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [1, 4, 2, 9, 0, -1, -5, -5], -1)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [8, 14, 7, 7, 15, 7], 8)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [7, 15, 4, 4, 4, 4, 4, 3, 15], 4)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, 4, 2, 8, 6, 9, 0, -1, -5], -1)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [-5, 5, -2, -8, -1], -5)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [10, 8, 14, 8, 7, 7, 9, 7, 7], 8)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [8, 14, 9, 7, 15, -8], 7)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [5, 6, 9, 0, -1, -8, -5, -5], -5)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [7, 6, 4, 4], 6)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [7, 6, 5, 3, 4, 7, 4], 4)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [8, 10, 8, 14, 8, 9, 7, 15, 9], 8)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [1, 4, 2, 2, 6, 9, 0, -1, -5, -5, -5], -1)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [4, 4, -1, 4, 4, 5, 4, 4], 4)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [3, 1, 4, 2, 6, 0, -1, -5, -1], -1)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [2, 2, 2, 3, 3, 2, 3, 3, 3, 3], 3)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [6, 5, 5, 5, 1, 5], 5)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [7, 6, 5, 4, 6, 7], 5)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [8, 14, -78, 7, 9, 7, 15, 7], 7)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [2, 3, 2, 1, 2, 2, 10, 2, 3, 3, 3, 3], 2)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [1, 4, 2, 6, 9, 0, -1, -5, 1, 6], -1)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [10, 8, 14, 10, 9, 7, 10, 15, 15], 8)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [2, 6, 10, 0, -1, -5, -5], -1)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [7, 6, 5, 3, 7], 5)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [8, 10, 8, 14, 9, 7, 15], 8)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [-5, -5, -3, -8, -1], -5)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [4, 4, -1, 4, 5, 5, 4, 4], 4)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-8, 14, 6, 5, 3, 4, 7], 3)
    puts "ok 99 HEP_OK_TOKEN"
    check(100, [10, 14, 7, 5, 10, 7, 9, 7, 7], 7)
    puts "ok 100 HEP_OK_TOKEN"
  end

  def test_0002
    check(101, [8, 14, -78, 7, 9, 7, 15, 7, 7], 7)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [1, 2, -3, -4, 5], -3)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [1, 1, 1, 0, -1, -2, 2, 3], -1)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [11, 15, 13, 16, 12, 14, 15], 12)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [5, 3, 7, 8, 2, 1, 9, -1, -10, 0], -1)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -100, -110], -100)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10], -9)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [1, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23], 5)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [23, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1], 5)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -1)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10], -8)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [11, 15, 13, 16, 12, 10, 14, 15], 11)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [5, 3, 7, 8, -80, 1, 9, -1, -10, 0], -10)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [1, 1, 1, 0, -1, -2, 16, 2, 3], -1)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 2, -4], 1)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [-10, -20, -30, -50, -61, -70, -80, -90, -100, -110], -100)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -100, 15, -110, -30, -90], -100)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 23], 5)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [23, 15, 13, 11, 9, 7, 5, 1], 5)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [5, 3, 7, -80, 1, 9, -1, -10, 0], -10)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [5, 3, 8, 2, 1, 9, -1, -10, 0], -1)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [11, 15, 13, 13, 16, 12, 10, 14, 15], 11)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 1, 1, -1, -2, 12, 2], -1)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [-10, -20, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110], -100)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 2, 3, 4, 5, 6, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [11, 15, 13, 16, 12, 14, 15, 15], 12)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [11, 15, 13, 13, 16, 12, 10, 14], 11)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [-10, -20, -30, -50, -60, -70, -80, -90, -100, -110], -100)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [1, 1, 2, 1, 0, -1, -2, -2, 16, 2, 3], -1)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [-10, -20, -30, -30, -61, -70, -80, -90, -100, 7, -110], -100)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, -8, -10, 2, 3], -8)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [11, 15, 13, 16, 12, 14, 15, 15, 15], 12)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -6, -3, -4, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -1)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [5, 3, 8, 2, 1, 9, -10, 0], 0)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13], 5)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [5, 3, 7, 8, 8, -6, 1, 9, -1, -10, 0, -10, -80], -10)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [5, 3, 7, 8, 2, 1, 9, -1, -10, -2, 0], -2)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [-10, -20, -30, -30, -61, -69, -80, -90, -100, 7, 4, -110], -100)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [-10, -30, -30, -61, -69, -80, -9, -90, -100, 7, 4, -110], -100)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [-10, -20, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 1, 1, -1, -2, 12, 2, 1], -1)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [-90, 11, 13, 16, 12, 14, 15, 15], 11)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [-90, 11, 13, 8, 14, 15], 8)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [11, 15, 13, 16, 12, 10, 14, 15, 15], 11)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [1, 2, 0, 1, 1, -1, -2, 12, 2, 1], -1)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -4, -3, -4, -6, -7, -8, -10, 2], -8)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [1, 2, 0, 1, 1, -1, -2, 12, 10, 2, 1], -1)
    puts "ok 149 HEP_OK_TOKEN"
    check(150, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -110, -50], -100)
    puts "ok 150 HEP_OK_TOKEN"
  end

  def test_0003
    check(151, [1, 2, 3, 4, 5, 6, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, 2], -7)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [1, 2, -3, -4, 5, 1], -3)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [-10, -20, -50, -61, -70, -80, -90, -100, -110], -100)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [-10, -19, 46, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [15, 13, 16, 12, 14, 15, 15], 13)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [-10, -20, -30, -30, -61, -69, -80, -90, -100, 13, 4, -110], -100)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [11, 15, 13, 13, 16, 12, 10, 1, 14, 15], 10)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -110, -50, -10], -100)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [-10, -20, -50, -61, -70, -80, -90, -100, -110, -20], -100)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [-90, 11, 13, 20, 12, 14, 15, 15], 11)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [11, 12, 13, 16, 19, 12, 14, 15], 12)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [1, 1, -1, 1, -1, -2, 12, 2, 1, -2], -1)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [-10, 6, -20, -30, 12, -61, -70, -80, -90, -100, -110, -110], -100)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 6], -1)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [11, 15, 13, 16, 12, 14, 15, 15, 15, 13], 12)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [11, 15, 13, -9, 12, 14, 15, 15], 11)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [1, 2, 3, 3, -6, 5, 6, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [-10, -20, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10, -70, -60], -100)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [-90, 11, 13, 20, 12, 14, 15, 15, 15], 11)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [-10, -19, 46, -51, -30, -40, -50, -60, -70, -90, -100, -110, -10], -100)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [1, 1, 2, 1, 0, -1, -2, -2, 16, 2], -1)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [-8, -20, -30, -40, -50, -60, -80, -90, 12, -100, -9, -110, -50, -10], -100)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [-10, -20, -30, -50, -7, -61, -70, -80, -90, -100, -110], -100)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [23, 16, 13, 11, 9, 7, 5, 1, 11], 5)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [1, 1, 2, 1, 0, -1, -70, -2, 16, 2, 3], -2)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [-10, -20, -51, -30, -40, -50, -60, -70, -80, -90, -100, -90], -90)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [-11, -20, -30, -40, -50, -60, -80, -90, -100, -110, -50, -40], -100)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [1, 1, 1, -1, 16, 2, 2, 3], 1)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [1, 5, -50, 9, 11, 13, 15, 17, 19, 21, 10, 23], 1)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [-10, -19, 46, -51, -30, -40, -50, -60, -70, -80, 74, -100, -110, -10], -100)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 1], -1)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, -60, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -2)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [-30, 11, 13, 8, 14, 15], 8)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -50], -90)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [-90, 11, 13, 16, 12, 14, 15, 15, 15], 11)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, -60, 3, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -2)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [-10, -20, -51, -69, -30, -40, -50, 10, -70, -80, -90, -100, -90], -90)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [1, 2, 1, 0, -1, -2, -2, 16, 2], -1)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [-19, 15, 23, 13, 13, 16, 12, 10, 14, 15], 10)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [-90, 11, 13, -20, 8, 21, 14, 15], -20)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [-10, -20, -30, 8, -60, -80, -90, -100, -110], -100)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [-10, -20, -10, 13, 8, -60, -80, -90, -100, -110], -100)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [17, 11, 15, 13, 13, 17, 16, 12, 10, 14, 15], 11)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [-10, -20, -51, -69, -30, -40, -50, 10, -70, -80, -90, -100, -90, -50], -90)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [23, 16, 13, 11, 9, 7, 16, 1, 11], 7)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [1, 2, 0, 1, 1, -2, -1, -2, 12, 10, 2, 1], -1)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [-90, 11, 13, 20, 12, 14, 15, 15, 15, 14], 11)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1, 2, 1, 1, -1, 12, 10, 2, 1, 1], 1)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [1, 5, -50, 9, 11, 13, 15, 17, 19, 21, 10, 23, 11], 1)
    puts "ok 199 HEP_OK_TOKEN"
    check(200, [11, 74, 13, 16, 13, 14, 15, 15, 15, 15], 13)
    puts "ok 200 HEP_OK_TOKEN"
  end

  def test_0004
    check(201, [1, 1, 1, 0, -2, 2, 3], 0)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [11, 15, 13, 16, 12, 10, 14, 15, 15, 15], 11)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [-10, -20, -51, -69, -30, -40, -50, 10, -70, -80, -90, -100, -90, -50, -80], -90)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [1, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [1, 9, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [-10, -20, -50, -61, -70, -80, -90, -100, -110, -20, -20], -100)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [2, 1, 2, -3, -4, 5], -3)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [-90, 11, 13, 16, 15, 12, 14, 15, 15, 15], 11)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [-10, -20, -30, -50, -7, -61, -70, -90, -100, -110], -100)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [1, 1, -1, 1, -1, -2, 12, 2, 1, -2, 1], -1)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [-90, 11, 13, 16, 12, 14, 15, 15, 15, -90], 11)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [1, 1, 1, 0, 0, -1, -1, -2, 2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8], -1)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [-10, -20, -9, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [1, 1, 0, -1, 13, 3, 2, 3], 0)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [1, 2, 3, 3, 5, -7, 7, 9, 10, -2, -3, -4, -5, -8, -6, -7, -8, -10, 2, -8, 3, 1], -8)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [1, 2, 3, 4, 5, 6, 7, 9, 10, -1, -2, -3, -4, -5, -7, -8, -10, 2], -8)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [-10, -20, -30, -50, -61, -70, -80, -90, -10, -69, -110, -10], -90)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [1, 2, 3, 4, 5, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10], -9)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [-10, -20, -50, -61, -70, -80, -100, -110, -20], -100)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 4, 5, 5, 5, 6, 7, 7, 8, 6], -1)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [1, 2, 3, 4, 5, -3, 6, 7, 9, 10, -1, -2, -3, -4, -5, -7, -8, -10, 2, -7], -8)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [11, 15, 13, 16, 12, 14, 15, 15, 16, 15], 12)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [-10, -20, -69, -60, 19, -60, -80, -90, -100, -110], -100)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [-10, -20, -30, 8, -60, -80, -90, -100, -110, -10, -60], -100)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [-90, 11, 13, 14, 15, 14], 11)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [11, 15, 13, 13, 16, 12, 10, 1, -61, 14, 15], 1)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [-10, -20, -30, -50, -60, -80, -90, -100, -110, -50, -10, -30], -100)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [11, 15, 12, -61, 16, 12, 53, 10, 14, 15, 15, 15], 10)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [11, 12, 13, 16, 19, 12, 14, 15, 15], 12)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [1, 5, -50, 9, 11, 13, 15, 17, 19, 21, 10, 23, 11, 13], 1)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [-90, 11, 13, 16, 15, 12, 14, 53, 15, 15], 11)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [5, 3, 7, 8, -1, 5, -6, 0, 9, -1, -10, -10, -80], -10)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [-10, -51, 17, -40, -50, -61, -70, -80, -90, -100, -90], -90)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [5, 3, 8, 2, 1, 3, 9, -1, -10, 0], -1)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [11, 12, 13, 16, 19, 12, 14, 15, 15, 16], 12)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [5, 7, 9, 8, -80, 1, 9, -1, -10, 0], -10)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [-10, -20, -51, -30, -40, -50, -60, -70, -80, -90, -100, -2, -110, -10, -70, -60], -100)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [5, 3, 7, 8, 1, 9, -1, -10, 0], -1)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [1, 1, 2, -4], 1)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 1], -1)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [5, 3, 8, 8, 1, 9, -1, -10, 0], -1)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -80, -110, -50], -100)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [1, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, 8, -8, -10, 2, 3, -10], -8)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [-10, -20, -30, 8, -60, -80, -7, -90, -100, -110, -20], -100)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [-90, 11, 13, 20, 14, 15, 15, 15], 11)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [5, 3, 8, 8, 1, 9, -1, -10, 0, 9], -1)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [-10, -20, -51, -30, -50, -60, -70, -80, -90, -100, -90], -90)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [11, 15, 13, 16, 12, 15, 14, 15], 12)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [1, 22, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13], 5)
    puts "ok 249 HEP_OK_TOKEN"
    check(250, [1, 2, 1, 0, -1, -2, -2, 17, 2], -1)
    puts "ok 250 HEP_OK_TOKEN"
  end

  def test_0005
    check(251, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, -1], -1)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [-10, -30, 8, -60, -80, -7, -90, -100, -110, -20], -100)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [-90, 11, 13, 16, 12, 15, 15, 15], 11)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [5, 3, 7, 8, 1, 9, -1, 0], 0)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [1, -3, -4, 5], -3)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [15, 12, -61, 16, 12, 53, 10, 14, 15, 15, 15], 10)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [11, 15, 13, 16, 12, 10, 14, 15, 15, 11, 15], 11)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, -8, 5], -8)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [11, 15, 12, -61, 16, 12, 10, 14, 15, 15, 15], 10)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [5, 3, 9, -80, 1, 9, -1, 0], -1)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -20, -2], -2)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [-10, -20, -50, -61, -70, -80, -90, -101, -110, -20, -20], -101)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13, 1], 5)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [23, 16, 13, 11, 9, 7, 16, 1], 7)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [5, 7, 9, 8, -81, 2, 9, -1, -10, 0], -10)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [-10, -20, -51, -50, -60, -70, -80, -90, -100, -90, -20], -90)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [1, 1, 74, 1, 0, 0, -1, -1, -2, -60, 3, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 7], -2)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [-90, 11, 13, 20, 14, 15, 15], 11)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [11, 13, 16, 15, 12, 14, 15, 15, 15, 15, 14], 12)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [23, 16, 14, 11, 9, 7, 16, 1, 11], 7)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [11, 15, 13, 16, 12, 5, 14, 15, 15, 15], 11)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [11, 15, 13, 14, 16, -11, 12, 10, 14, 15], 10)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [1, -1, 1, -1, -2, 12, 2, 1, -2], -1)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [-10, -30, 8, -60, -80, -7, -90, -100, -110, -20, -20], -100)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [1, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, 2, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [5, 3, 8, 2, 1, 9, -10, 0, 5], 0)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [-90, 11, 13, 16, 12, 15, 15], 11)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [-10, -20, -30, 8, -60, -80, -90, -110, -10, -60], -90)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [11, 15, 13, -20, 14, 16, -11, 12, 10, 14, 15], -11)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [1, 2, 3, 3, 5, 7, 9, 10, -1, -2, -3, -4, -5, 2, -6, -7, -8, -10, 2, -8, 10], -8)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [-10, -20, -30, -30, -61, -69, -80, -90, -100, 7, 4, 13], -90)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [23, 21, 19, 17, 15, 13, 5, 11, 9, 7, 5, 1, 5], 5)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [1, 2, 3, 3, 5, 6, -11, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, 1], -10)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13], 7)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -100, 15, -110, -30, -90, -50, -110], -100)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [11, 15, 13, 16, 12, 14, 15, 16], 12)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [-10, -20, -9, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10, -51], -100)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [-10, -20, -30, -30, -61, -69, -90, -100, 7, 4, -110], -100)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [-5, 1, 2, 3, 3, 5, 6, -11, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, 1], -10)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 2, 3, 4, 5, 7, 8, 9, 10, -1, -2, -3, -5, -6, 3, -7, -8, -9, -10, -8], -9)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [11, 12, 13, 16, 19, 12, -80, 15, 15, 15], 11)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [-5, -90, 11, 13, 16, -3, 15, 12, 14, 15, 15, 15], -5)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [1, 1, 1, -1, 12, 2, 1], 1)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [-10, -20, -50, -61, -70, -80, -100, -110, -20, -80], -100)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [1, 1, -1, -2, 12, 2, 1], -1)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [-90, 11, 13, 20, 12, 14, 15, 9], 9)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [11, 15, 13, 16, 12, 10, 15, 15, 11, 16], 11)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 1, 1, -1, 2, 12, 2, 1], 1)
    puts "ok 299 HEP_OK_TOKEN"
    check(300, [1, 9, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 300 HEP_OK_TOKEN"
  end

  def test_0006
    check(301, [-10, -20, -30, 8, -60, -80, -90, -110, -10], -90)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [15, 13, 16, -70, 12, 14, 15, 15], 12)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [5, 3, 7, 8, 2, 9, -1, -10, 0], -1)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [-90, 11, 13, -20, 8, 21, 14, 15, 13], -20)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [23, 16, 13, 11, 9, 7, 7, 5, 1, 11], 5)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [11, -20, 15, 13, 16, 12, 14, 15, 15], 11)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [-5, 1, 3, 3, 5, 6, -11, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, 1], -10)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [0, -60, 2, 0, -1, -2, 12, 2, 1, -60], -2)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [1, 2, 3, 3, -6, 5, 6, 7, 9, 10, -1, -2, -3, -4, -5, -6, -8, -10, 2], -8)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -50, -30], -90)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [1, 1, 2, 1, 0, -1, -2, -2, 16], -1)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [0, -60, 2, 0, 0, -30, 12, 2, 1, -60], -30)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [11, 15, 13, 16, 12, 14, 15, 15, 16, 15, 15], 12)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [23, 16, 13, 11, -80, 7, 5, 1, 11], 1)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [1, 2, 3, 5, 6, 7, 9, 10, -1, -2, -4, -3, -4, -6, -7, -8, -10, 2, 2, 2], -8)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [-30, 11, 13, 8, 14, 0], 0)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [11, 15, 12, -61, 16, 23, 10, 14, 15, 15, 15], 10)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [14, -100, -90, 11, 13, 20, 14, 15, 15, 15, 15], -90)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [-10, -19, 46, -51, -30, -40, -50, -60, -70, -80, 74, -100, -110, -10, -40], -100)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [11, 12, 13, 16, 19, 12, 13, 15, 15, 12], 12)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [5, 3, 7, 8, -10, 9, -1, -10, 0], -1)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [15, 13, 16, -70, 12, 14, 15, 15, 15, 13], 12)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [-5, -90, 11, 13, 16, -3, 12, 14, 15, 15, 15], -5)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [11, 15, 12, 15, -61, 16, 23, 14, 15, 15, 15], 11)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [1, 1, 1, 2, -1, -2, 12, 2, -10], -2)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [-2, 1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -6, -3, -4, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [-90, 11, 13, 8, 17, -81, 15], -81)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [5, 3, 7, 8, 8, -6, 1, 9, -1, -10, 0, -10, -80, 7], -10)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [-10, -20, -51, -30, -40, -50, -60, -80, -90, -100, -2, -110, -10, -70, -60], -100)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6], -1)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [1, 2, 3, 3, -6, 5, 7, 9, 10, -1, -2, -3, -4, -5, -6, -8, -10, 2], -8)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [23, 21, 19, 17, 15, 13, 5, 11, 9, 8, 5, 1, 5, 15], 5)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [11, 13, 13, 16, 12, 14], 12)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [1, 9, 2, 3, 2, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [-20, -30, -50, -60, -20, -80, -90, -100, -50, -30], -90)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [0, 2, -3, -4, 10, 2, -61, 1], -4)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [23, 16, 14, 11, 7, 16, 1, 11], 7)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [-2, 1, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -6, -3, -4, -5, -6, -7, -8, -9, 2], -8)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [1, 1, -1, -2, 12, 13, 2, 1, 12], -1)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [1, 1, 2, 2, -4], 1)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [1, 1, 1, 0, 0, -1, -1, -2, 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3], -1)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [15, 12, -61, 16, 12, 53, 10, -3, 15, 15, 15], -3)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [1, 1, 1, -80, -2, 2, 3], -2)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [-10, -20, -30, -50, -61, -70, -80, -90, -90, -100, -110], -100)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [1, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, 8, -8, -10, -2, 2, 3, -10], -8)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [-10, -20, -30, -30, -61, -69, -90, -100, 7, 4, -110, -90], -100)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [1, 1, 74, 1, 0, 0, -1, -1, 74, -2, -2, -60, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -2)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [-10, -20, -31, -30, -61, -69, -90, -100, 7, 4, -110], -100)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [11, 15, 13, 16, 12, 14, 15, 15, 15, 15], 12)
    puts "ok 349 HEP_OK_TOKEN"
    check(350, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -20, -8, -10, -4], -10)
    puts "ok 350 HEP_OK_TOKEN"
  end

  def test_0007
    check(351, [-10, -20, -51, -30, -40, -50, -60, -70, -79, -90, -100, -110, -10, -70, -60], -100)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [-10, -20, -9, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [1, 5, -50, 9, 11, 13, 15, 17, 19, 21, 10, -80, 11], -50)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [11, 12, 13, 16, 19, 12, -80, 15, 15, 15, 15], 11)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [1, 1, 1, 0, -1, -2, 2, 3, -2], -1)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [5, 9, -80, 9, -1, 0], -1)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [5, 3, -2, 2, 1, -1, -10, 0], -2)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [-90, 11, 13, 12, 14, 15, 15], 11)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [-90, 11, 13, 13, 12, 14, 15, 15], 11)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [-10, -20, -30, 13, -61, -70, -80, -90, -90, -100, -30], -90)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [-90, 11, 13, 20, 12, 14, 8, 15, 9], 8)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [1, 2, 1, 0, -1, -2, -2, 0, 16, 2], -1)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [1, 1, 74, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 11, 8, 1], -1)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 1, 1, 0, 0, -1, -19, -2, 2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8], -2)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [5, 3, 7, 8, 8, -6, 1, -5, 9, -1, -10, 0, -10, -80], -10)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [-90, 11, 13, 16, 13, 14, 15, 15], 11)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [11, 74, 13, 16, 15, 13, 14, 15, 15, 15, 15, 13], 13)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [1, 5, -50, 9, 11, -50, 13, 15, 17, 19, 21, 10, 23, 9], 1)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [11, 15, 13, 16, 12, 10, 14, 15, 15, 15, 16], 11)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [1, 2, 1, 0, -1, -2, -2, 17, 2, -2], -1)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [1, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, 3], -8)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [1, 2, 3, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -11, -8, -10, 2, -8, 5], -10)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [-30, 11, 13, -51, 8, 14, 0, -30], -30)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [-10, -20, -50, -61, -70, -80, -100, -110, -20, -70], -100)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [-10, -9, -40, -50, -69, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [1, 1, -1, 1, -1, -2, 12, 2, 1, -2, 2], -1)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, 1, 2, 1, 0, -1, -70, -2, 16, 2, 3, 1], -2)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [2, 1, 2, -3, -4, 5, 2], -3)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [1, 2, 3, 4, 5, 5, 7, 9, 10, -1, -2, -3, -101, -4, -5, -6, -7, -8, -10, 2], -10)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [11, 15, 12, 15, -40, -61, 16, 23, 14, 15, 15, 15], -40)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [-90, 11, 13, 12, 15, 15], 11)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [1, 1, 74, 13, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 11, 8, 1, 6], -1)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [23, 15, 13, 11, 9, 7, 5, 1, 9], 5)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [1, 1, 1, -80, -2, 2], -2)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [11, 15, 13, 16, 12, 10, 15, 13, -51, 15, 16], 10)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [1, 2, 0, 1, 1, -1, 12, 10, 2, 1], 0)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [-10, -9, -40, -50, -69, -70, -80, -90, -100, -110, -10, -9], -100)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [-90, 11, 13, 16, 15, 12, 14, 53, 15, 16], 11)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [1, 1, 74, 1, 0, 0, -1, -1, 74, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -1)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [-10, -20, -30, -30, -61, -69, -91, -100, 7, 4, -110, -90], -100)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [-10, -20, -9, -30, -40, -50, 22, -60, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [1, 1, 2, -4, -4, 2], 1)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [-10, -20, -9, -51, -30, -40, -50, -60, -70, -80, -100, -110, -10, -51], -100)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [-10, -20, -30, -50, -60, -70, -79, -90, -100, -110], -100)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [-30, 11, 1, 46, 8, 14, 0], 0)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [-90, 11, 13, 20, 15, 15], 11)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [1, 5, -50, 11, 13, 15, 17, 19, 10, 23, 11], 1)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [1, -1, 1, -1, 1, -1, -2, 12, 2, 1, -2, 2], -1)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [-1, 1, 2, 1, -2, 0, -2, -2, 0, 16, 2, 2], -1)
    puts "ok 399 HEP_OK_TOKEN"
    check(400, [-10, -20, -90, -51, -30, -40, -50, -60, -70, -80, -90, -110, -10, -10], -90)
    puts "ok 400 HEP_OK_TOKEN"
  end

  def test_0008
    check(401, [-100, 1, 1, 0, 0, -1, -2, 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3], -2)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [2, 4, 5, 5, 7, 9, 10, -1, -2, -3, -101, -4, -5, -6, -7, -8, -10, 2], -10)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [1, 1, 1, 0, 0, -1, -1, -2, 2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8, 4], -1)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [5, 3, 7, 8, 2, 1, 9, -1, -10, 0, -1], -1)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [1, 3, 3, 5, 6, 7, 9, 10, -2, -3, -5, -6, -7, -8, -10, 2, 3, -10], -8)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [1, 9, 2, 3, 2, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 53, -8, 1, -7], -8)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [-90, 11, 13, 16, 15, 12, 14, 53, 15], 11)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [1, 2, 3, 3, 5, 6, 7, 9, 10, 0, -1, -2, -3, -5, -6, -7, -6, -10, 2, 3], -7)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [-10, -30, 8, -60, -80, -7, 6, -100, -110, -20], -100)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 1, 1, 0, 0, -1, -1, -2, 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3, 0], -1)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [1, 1, 2, -4, 1], 1)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [1, 2, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, 2, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [-90, 11, 13, 16, 13, 14, 16, 15], 11)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 2, 3, 5, 6, 7, 10, -1, -2, -3, -5, -6, -7, -8, -10, 2], -8)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [-10, -20, -30, -50, -60, -70, -79, -90, -100], -90)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [5, 9, 8, -80, 1, 9, -1, -10, 0], -10)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [-10, -19, -61, -51, -30, -40, -50, -60, -70, -80, 74, -100, -110, -10, -40], -100)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [11, 15, 13, 16, 12, 10, 15, 13, -51, 16], 10)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [-90, 11, 13, -20, 8, 17, 14, 15], -20)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [-10, -20, -10, 13, 8, -60, -80, -90, -100, -110, -20], -100)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [-10, -40, -50, -69, -70, -80, -90, -100, -110, -9], -100)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [1, 2, 3, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, 2, 19, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [1, 2, 3, 4, 6, 7, 9, 10, -1, -2, -3, -4, -5, -7, -8, -10, 2], -8)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [11, 15, 12, -61, 16, 12, 14, 15, 15, 15], 11)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [-10, -20, -50, -61, -70, -80, -69, -90, -100, -110, -20, -90], -100)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [-19, 15, 23, 13, 13, 74, 16, 12, 10, 14, 15, 14], 10)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [-5, -90, 11, 13, 16, -3, 15, 12, 15, 15, 15], -5)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -100, 16, -110, -30, -90], -100)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [11, 13, 13, 17, 12, 14], 12)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [5, 3, 8, 2, 1, -5, -1, -10, 0, 1, 5], -5)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [15, 12, -61, 16, 12, 53, 10, 14, 15, 15, 15, 10], 10)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [1, 2, 3, 3, 5, -7, 7, 9, 10, -2, -3, -4, -5, -8, -6, -7, -8, -10, 2, -8, -9, 3, 1], -9)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [1, 1, 1, 0, 0, -1, -1, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -1)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [23, -10, -30, 8, -60, -80, -7, -90, -100, -110, -20, -20], -100)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [1, 2, -3, -31, 5, 1], -3)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [11, 15, 13, -20, 14, 16, 15, 12, 10, 14, 15], 10)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 1, 1], -1)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [1, 1, 1, 0, -1, 12, 2, 1], 0)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [-19, 15, 23, 2, 16, 12, 10, 14, 15], 2)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [1, 1, -1, 1, -1, 3, -2, 12, 2, 1, -2, 1], -1)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [-1, -20, -9, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10], -100)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [1, 1, 1, 0, 0, -1, -1, -1, 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3], 0)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [15, 12, -61, 16, 12, 53, 10, -3, 15, 1, 15, 15], -3)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [11, 15, 13, 16, 12, 10, 14, 15, -30, 15, 11, 15], 10)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [-10, -20, -49, -30, -40, -50, -60, -80, -90, -100, -50, -30], -90)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, -40, 23, 13, 1], 1)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [-90, 11, 13, 16, 12, 15, 15, 15, 15], 11)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [11, 12, 13, 16, 19, 12, 19, -80, 15, 15, 15, 13, 13], 11)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [1, 5, -6, -50, 9, 11, 13, 15, 17, 19, 21, 23, 17], -6)
    puts "ok 449 HEP_OK_TOKEN"
    check(450, [-90, 11, 13, 16, 12, 14, 15, 15, 12], 11)
    puts "ok 450 HEP_OK_TOKEN"
  end

  def test_0009
    check(451, [1, 3, 3, 5, -7, 7, 4, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [5, -20, -30, 8, -60, -80, -90, -110, -10, -60, 5], -90)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [11, 13, 16, 15, 12, 14, 15, 15, 15, 15, 14, 12], 12)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -50, -30, -10, -50], -90)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [-10, -51, 17, -40, -50, -61, -70, -80, -90, -100, -90, -61], -90)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [-10, -50, 17, -40, -50, -61, -70, -80, -90, -100, -90, -90], -90)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [11, -101, 12, 13, 16, 19, 12, 13, 15, 15, 12], 11)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [-5, -90, 11, 13, 16, -3, 15, 12, 0, 15, 15, 15], -5)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [-69, 7, 9, -81, 2, 9, -1, -10], -69)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [-10, -20, -51, -60, -70, -80, -90, -100, -90, -20], -90)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [-10, -20, -9, -51, -30, -40, -50, -60, -80, -90, -100, -110, -10], -100)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [-10, -20, -51, -20, -30, -40, -50, -60, -80, -90, -100, -2, -110, -10, -70, -60], -100)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [-100, 1, 1, 0, 0, -1, -2, 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3, 7], -2)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [-2, 1, -9, 2, 3, 3, 5, 6, 7, 9, 10, -1, -2, -6, -3, -4, -5, -6, -7, -8, -10, 2], -9)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [1, 2, 3, 4, 5, 6, 7, 0, 10, -1, -2, -3, -4, -5, -6, -7, -8, 2], -7)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [11, 15, 21, 13, 16, 12, 10, 14, 15, 15], 11)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [-10, -20, -51, -60, -70, -90, -100, -90, -20], -90)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [1, 2, 1, 0, -1, -2, -2, 15, 2], -1)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [11, 15, 13, 16, 12, 14, 15, 15, 15, 16], 12)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [-10, -20, -50, -61, -70, -80, -90, -100, -110, -20, -80], -100)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [-10, -51, 17, -40, -11, -50, -61, -70, -80, -90, -100, -90], -90)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [-10, -20, -10, 8, -60, -80, -90, -100, -110], -100)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [-81, 15, 13, 16, 12, 14, 15, 16], 12)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [2, 1, 1, 1, -3, -4, 2], -3)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [-10, -20, -30, -50, -61, -70, -80, -90, -10, -69, -110, -89, -10], -90)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [11, 15, 13, 16, 12, 10, 21, 15, 15, 15, 16, 15], 11)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [1, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, 8, -8, -10, 2, 3, -10, -5], -8)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [-10, -20, -30, -40, -50, -60, -90, -100, -80, -110, -50], -100)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [-90, 11, 15, 12, 14, 15, 15], 11)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13, 15], 7)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [-10, -20, -9, -51, -30, -40, -50, -60, -70, -80, -100, -110, -10, -51, -80], -100)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [1, 1, 1, 0, -1, 12, 2, 1, 1], 0)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 4, 5, 5, 5, 6, 7, 7, 8, 6], -1)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [-61, 11, -101, 12, 13, 16, 19, 12, 13, 15, 15, 12], -61)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [-10, -20, -51, -30, -40, -50, -60, -70, -80, -100, -60, -110, -10, -70, -60], -100)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [-10, -20, -50, -61, -70, -80, -90, -100, -110, -20, -80, -100], -100)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [1, 3, 3, 18, 5, -7, 7, 9, 10, -1, -2, -3, -4, -5, 2, 19, -6, -7, -8, -10, 2, -8], -8)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [0, -60, 2, 0, -89, 0, -30, 12, 2, 1, -60], -60)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [-10, -20, -30, -50, -61, -70, -80, -90, -90, -100, -110, -70], -100)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [1, 1, 74, 1, 0, 0, -1, -1, 74, -2, -2, -60, 2, 0, 3, 3, 5, 5, 5, 6, 7, 7, 8], -2)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [15, 12, -61, 16, 53, 10, -3, 15, 1, 15, 53], -3)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [-69, 3, 9, -81, 2, 9, -1, -10], -69)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [1, 1, 2, 1, 0, -1, -2, 15, 16, 2, 1], -1)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [1, 1, 74, 1, 0, 0, -1, -1, 74, -2, -2, -60, 2, 0, 3, 3, 5, 5, 5, 6, 7, 7, 8, 74], -2)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [11, 15, 12, 21, -61, 16, 12, 10, 14, 15, 15, 15], 10)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [2, 1, 1, 1, -3, -4, 2, -3, -3, -3], -3)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [1, 1, 0, 74, 1, 0, 0, -1, -1, -2, -2, 2, -70, 2, 3, 4, 5, 5, 5, 6, 7, 11, 8, 1], -2)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [-10, -20, -51, 4, -69, -30, -40, -50, 10, -70, -80, -90, -100, -90, -50], -90)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [-10, 6, -109, -20, -30, 12, -61, -70, -80, -90, -100, -110, -110], -109)
    puts "ok 499 HEP_OK_TOKEN"
    check(500, [-79, -21, -10, -20, -30, -50, -60, -70, -79, -90, -100, -21], -90)
    puts "ok 500 HEP_OK_TOKEN"
  end

  def test_0010
    check(501, [-10, -20, -30, -50, -61, -70, -80, -90, -90, -100, -110, -70, -90], -100)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [5, 3, 7, 8, 8, -6, 1, 9, -1, -10, 0, -10, 1, -80, 7, -6], -10)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [5, 3, 7, 8, 2, 1, 9, 10, -10, 0, -1], -1)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [1, 2, 3, 3, 5, -7, 7, 9, 10, -2, -3, -4, -5, -8, -6, -7, -8, -10, -7, 2, -8, -9, 3, 1, 9], -9)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13, 0], 1)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [-51, -10, -20, -9, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -52, -10], -100)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [-10, 6, -109, -20, -30, 12, -61, -10, -70, -80, -90, -20, -110, -110], -109)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [-10, -20, -30, -40, -50, -60, -70, -80, -80, -90, -100, -110], -100)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [14, -100, -90, 11, 13, 20, 14, 15, 15, 15], -90)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [-10, -20, -30, -40, -50, -51, -60, -80, -90, -100, -50, -30], -90)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [23, 15, 13, 9, 7, 5, 1, 9], 5)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [1, 5, 7, 9, 11, 13, 22, 15, 17, 17, 21, 23], 5)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [-11, -20, -50, -61, -70, -80, -90, -100, -110, -20, -20], -100)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [-10, -20, 14, -10, 13, 8, -60, -80, -90, -100, -110, -20], -100)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [-10, -10, -101, 8, -60, -80, -90, -100, 22], -100)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [-90, 11, -70, 13, 14, 13, 14, 15, 15], -70)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [-10, -20, -60, -70, -90, -100, -90, -20], -90)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [-10, -20, -9, -9, -51, -30, -40, -50, -60, -70, -80, -90, -100, -110, -10, -51], -100)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [-10, -19, 46, -51, -30, -40, -50, -60, -70, -80, -100, 10, -110, -10, -70], -100)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [-8, -20, -30, -40, -50, -60, -80, -90, 12, -100, -9, -110, -50, -10, -50], -100)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [5, 7, 9, 8, -81, 2, 9, -90, -10, 0], -81)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [1, 3, 3, 5, 6, 7, -6, 9, 10, -2, -3, -6, -7, -8, -10, 2, 3, -10], -8)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [-90, 11, 13, -90, 12, 14, 15, 15], 11)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [-10, -20, -30, -40, -50, -60, -80, -90, -100, -50, -30, -51, -10, -50], -90)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [11, 15, -61, 16, 12, 53, 10, 14, 15, 15, 15], 10)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [1, 2, 3, 4, 5, 5, 7, 9, 10, -1, -2, -3, -2, -101, -4, -5, -6, -7, -8, -10, 2], -10)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [1, 3, 3, 5, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, 8, -8, -10, -2, 2, 3, -10, 6], -8)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [11, 12, 13, 16, 19, 12, 14, 15, 16, 14, 16], 12)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [11, 13, 16, 13, 14, 15, 15], 13)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [1, 3, 3, 6, 7, 9, 10, -1, -2, -3, -5, -6, -7, 8, -8, -10, -2, 2, 3, -10], -8)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [-10, -20, -5, 13, -61, -70, -10, -80, -90, -100, -30, -90], -90)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [-10, -20, -30, 8, -60, -80, -90, -110, -10, -60, -30], -90)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [-10, -19, 46, -51, -30, -40, -50, -60, -70, -21, -80, -90, -100, -110, -10], -100)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [1, 1, 5, -4, 1], 1)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [-9, -10, -40, -50, -69, -70, -80, -90, -100, -110, -9, -40], -100)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [-10, -20, -30, -50, -60, -70, -79, -90, -100, -100], -90)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [1, 5, -6, -50, -80, 11, 13, 15, 17, 19, 21, 23, 17], -50)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [-10, -20, -9, -9, -51, -30, -40, -50, -60, -70, -80, -90, -4, -110, -10, -51], -90)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [15, 13, 16, -70, -109, 12, 14, 15, 15, 15], -70)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [11, 12, 13, 16, 19, 12, -80, 15, -60, 15, 15, 15], -60)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [1, 1, 1, -1, 16, 2, 2, 3, 2], 1)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [-10, -20, -30, -50, -70, -80, -90, -10, -69, -110, -89, -10], -90)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [1, 5, -50, 9, 11, 13, 15, 3, 19, 21, 10, 23, 11, 13], 1)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [5, 3, 7, 8, 8, -6, 1, 9, -1, -10, -10, 1, -80, 7, -6], -10)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [-5, -3, -10, -7, -20, -15], -15)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [5], nil)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [3, 3, 3, 3, 3], nil)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1], nil)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 1, 1, 1], nil)
    puts "ok 549 HEP_OK_TOKEN"
    check(550, [5, 4, 3, 2, 1], 2)
    puts "ok 550 HEP_OK_TOKEN"
  end

  def test_0011
    check(551, [-1, -2, -3, -4, -5], -4)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [0, 0, 0, 0, 0], nil)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [0, 1, 1, 1, 1], 1)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [1, 1, 2, 2, 3, 3, 4, 4, 5, 5], 2)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [23, 21, 17, 15, 13, 11, 9, 7, 5, 1], 5)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [23, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 11], 5)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [-10, -20, -30, -40, -50, 21, -70, -80, -90, -100, -110], -100)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [-20, 1, 1, 0, -1, -2, 2, 4], -2)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [1, 2, 3, 4, 5, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -7, -8, -9, -10], -9)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [5, 3, 7, 8, -30, 1, 9, 23, -10, 0], -10)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, 2, -3, -4, 5, -3], -3)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [-20, 1, 1, 0, -2, -1, -2, 2, 4], -2)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [5, 3, 7, 8, 2, 1, 9, -1, 14, 0], 0)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [1, 1, 1, 0, 0, -1, -1, -2, 3, -2, 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0], -1)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [1, 2, 3, 4, 5, 6, 7, 8, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -8], -9)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [-80, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8], -50)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [11, -4, 15, 13, 16, 12, 14, 15, 15], 11)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [-20, 1, 1, 1, -2, -1, -2, 2], -2)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [1, 0, 2, -7, -10, -4, 5, -3, 1], -7)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [23, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11], 5)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [-20, 1, 1, 1, -2, -1, -2, -1, -21, 2], -20)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [-4, 15, 13, 16, 12, 14, 15, 15, 15], 12)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [23, 21, 19, 17, 15, 13, 11, 9, 6, 5, 1, 19], 5)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [1, 1, 1, 0, 0, -1, -1, -2, 3, -2, -50, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 6], -2)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [23, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 11, 11], 5)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [5, 3, 3, 7, 8, 2, 1, 9, -1, 14, 0], 0)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [1, 2, 3, 4, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -8, 4], -9)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [-80, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8, 7], -50)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [1, 1, 1, 0, -1, -1, -2, 2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -1)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [-20, 1, 1, 1, -2, -1, -2, -1, -21, 2, -1, 1], -20)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [-2, -20, 2, 1, -2, -1, -2, 2, -2], -2)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [-40, -20, 2, 1, -2, -1, -2, 2, -2], -20)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [23, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 5], 5)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [23, 21, 17, 15, 13, 11, 9, 7, -90, 1], 1)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [5, 3, -110, 8, -30, 1, 9, 23, -10, 0, 23], -30)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [-8, 2, -3, -4, -3, 2], -4)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [22, 21, 19, 17, 15, 13, 11, 9, 6, 5, 1, 19], 5)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [5, 3, -110, 8, -2, -30, 1, 9, 23, -10, 0, 23], -30)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [23, 14, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 5, 7], 5)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [1, 5, 9, 13, 17, 19, 21, 23], 5)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [23, 17, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1], 5)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [-8, 3, -3, -4, -3, 2], -4)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [3, 7, 8, 2, 1, 9, -1, -10, 0], -1)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [5, 3, -110, 8, 1, -30, 1, 9, 23, -10, 0, 23], -30)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [23, 21, 19, 17, 15, 12, 11, 9, 7, -2, 1, 11], 1)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [-8, 2, -3, -4, -3, -3, 2], -4)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [1, 1, 0, -1, -2, 2, 3], -1)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [5, 16, -110, 3, 7, 2, 1, 9, -1, 14, 0, 1], -1)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [23, 2, 19, 17, 15, 12, 11, -2, 9, 7, 5, 0, 11, 5], 0)
    puts "ok 599 HEP_OK_TOKEN"
    check(600, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 7], -1)
    puts "ok 600 HEP_OK_TOKEN"
  end

  def test_0012
    check(601, [-10, -20, -30, -40, -50, -109, 21, -70, -80, -90, -100, -110], -109)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [-4, -20, 15, 13, 16, 12, 14, 15, 15, 15, 14], -4)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [3, -20, -20, -30, -40, -50, -109, 21, -70, -80, -90, -100, -110], -109)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [-8, 3, -3, -4, -3, -3, 2, -3], -4)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19], 5)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [1, 2, -4, 5, -3], -3)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [-8, 2, -3, -4, -3, -3, 2, 2], -4)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [6, 3, 7, 8, 1, 9, -1, -10, 0, -1], -1)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -9, -3, -4, -5, -6, -7, -8, -9, -10], -9)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [-8, 3, -3, -4, 2], -4)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [-80, 1, 1, 0, 0, -1, -1, -2, -2, 2, 9, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8, 7], -50)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [1, 2, 1, 0, -1, -2, 2, 3], -1)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [-8, 3, -3, -5, 2], -5)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [1, 1, 0, 1, 0, -1, -2, 8, 3], -1)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [1, 1, 1, 0, -1, -1, -2, 2, -2, 2, -80, 3, 4, 5, 5, 5, -8, 6, 7, 7, 8], -8)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [5, 3, 3, 7, 8, 2, 1, -50, -1, 14, 0], -1)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [1, 2, 3, 22, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -8, 4], -9)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [-10, -20, -30, -40, -50, 21, -70, -50, -90, -100, -110, -80], -100)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [23, 2, 19, 17, 15, 12, 11, -2, 9, 7, 5, 0, 11, 5, 7], 0)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [-20, 1, 1, 1, -1, 2], -1)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [5, 3, 7, 8, -30, 1, 9, 23, -10, 0, -30], -10)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [-80, 1, 1, 0, 0, -1, -1, -30, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8, 4], -50)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [1, 1, 1, 0, -1, -2, 8, 3], -1)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [-20, 1, 1, 1, -2, -1, -2, -1, -21, 2, 6, -1, 1], -20)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [1, 2, 1, 0, -1, -2, 2, 3, -1], -1)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [5, 3, -110, 8, 1, -30, 1, 9, 23, -10, 16, 23], -30)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [11, -4, 15, 16, 12, 14, 15, 15], 11)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [-8, -20, 3, -3, -4, 2, 3], -8)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [-40, -20, 2, -2, -1, -2, -2, 2, -2, -2], -20)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [1, 5, 9, 13, 17, 19, 21, 23, 23], 5)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 2, 3, 4, 5, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -7, -8, -9, -10, 9, -6], -9)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [5, 3, 7, 8, -10, 1, 9, 23, -10, 0, -30, 9], -10)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [1, 1, 1, 0, 0, -1, -1, -2, 3, -2, 2, 3, 3, 5, 5, 6, 7, 7, 8, 0], -1)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [-20, 1, 1, -2, -1, -2, 2, 4], -2)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [-2, -20, 2, 1, -2, -1, -2, 2, -2, -2], -2)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [23, 21, 17, 15, 13, 11, 9, 7, -90, 1, 17], 1)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [5, 3, -110, 7, -2, -30, 1, 9, 23, -10, 0, 23], -30)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [23, 21, 17, 15, 13, 11, 9, 7, -90, 1, 17, 9], 1)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [11, -4, 15, 16, 12, -7, 15, 15], -4)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [1, 5, 7, 9, 11, 13, 15, 17, 19, 21], 5)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [1, 1, 1, 0, 0, -1, -1, -2, 3, -2, -50, 3, 3, 4, 5, 6, 5, 6, 7, 7, 8, 0, 6], -2)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -100, -110, -40], -100)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 1, 1, 0, -1, -2, 8, 3, -1], -1)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [-20, 1, 1, 1, -1, 2, 2], -1)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [1, 2, 1, 0, -1, -2, 2, 3, -1, 2], -1)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [1, 1, 0, 1, -1, -2, 8, 3], -1)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 1, 1, -2, -1, -2, -1, -21, 2], -2)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [1, 2, 3, 22, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, -8, 4, -10], -8)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [5, 3, 8, 2, 1, 10, -1, -10, 0, 10], -1)
    puts "ok 649 HEP_OK_TOKEN"
    check(650, [1, 5, 9, 13, 17, 19, 21, 23, 23, 17], 5)
    puts "ok 650 HEP_OK_TOKEN"
  end

  def test_0013
    check(651, [1, 10, 13, 17, 19, 21, 17], 10)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [1, 2, -3, -4, 5, -3, 5, 1], -3)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [-10, -20, 21, -40, -50, -60, -70, -80, -90, -100, -110, -40], -100)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [-80, 1, 1, 0, 0, -1, -1, -30, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8, 4, 5], -50)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [-10, -20, -30, -40, -100, -50, 21, -70, -80, -90, -100, -110], -100)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [-20, 1, 1, 1, 0, -2, -1, -2, 2, 4], -2)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [-10, -20, -30, -40, -50, 21, -70, -50, -90, -100, -110, -80, -100], -100)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [5, 3, 7, 7, 2, 9, -1, -10, 0], -1)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [-10, -20, -30, -40, -50, -60, -70, -80, -50, -90, -100, -110, -30], -100)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [-20, 1, 1, -2, -1, -2, 2, 4, -20], -2)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [2, 5, 3, -110, 8, 1, -30, 1, 9, 23, -10, 0, 23], -30)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [-3, -8, 2, -3, -4, -3, 2], -4)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [-80, 1, 1, 0, 0, -1, -29, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8], -50)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [-6, 1, -5, 5, 9, 13, 17, -80, 21, 23, 23], -6)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, 21, 15], 5)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [-10, -20, -30, -40, -50, -60, -70, -80, -50, -90, -100, -110, -30, -40], -100)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [-20, 2, 1, 1, 1, -1, 2, 2], -1)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [-4, -20, 15, 13, 16, 12, 14, 15, 15, 15, 14, 14], -4)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [-2, -20, 2, 1, -1, -2, 2, -2], -2)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [-4, 15, 13, 16, 12, -1, 15, 14, 15, 15, 15], -1)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [-10, -20, -30, -40, 2, -91, -109, 21, -70, -80, -90, -100, -110], -109)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, -2], -1)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [5, 3, 7, 8, -10, 1, 9, 23, -10, 0, -30, 19], -10)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [-8, 3, -3, -4, -3, -3, 2, -3, 2], -4)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [23, 21, 19, 15, 13, 11, 9, 7, 4, 1, 11], 4)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [-8, 3, -3, -5, 2, 2], -5)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [-20, 1, 1, 0, 0, -1, -2, 2], -2)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [-109, 23, 21, 17, 15, 13, 11, 9, 7, -90, 1, 17, 9], -90)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [-8, -10, -3, -4, -3, -3, -4], -8)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [1, 5, 7, 8, 11, 13, 15, 17, 19, 21, 23, 21], 5)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [1, 1, 1, 0, 0, -1, -1, -2, 3, -2, 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 0], -1)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [-10, -20, -30, -40, -50, -80, -90, -91, -110], -91)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [-4, 17, -20, 15, 13, 16, 12, 14, 15, 15, 15, 14, 14], -4)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [-4, -20, 15, 13, 16, 12, 13, 15, 15, 15, 14, -20], -4)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [0, 1, 2, 1, 0, -1, -1, 2, 3], 0)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [5, 3, 7, 8, -30, 1, 9, 23, -10, 0, 23], -10)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [1, 1, 1, 15, -1, -2, -1, -21, 2], -2)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [23, 2, 19, 17, 15, 12, 11, -2, 9, 7, 5, 0, 11, 5, 7, 5], 0)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [-8, 1, -3, -4, -3, -3, 2], -4)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [-20, 1, 1, 1, -2, -1, -2, 2, -1, -21, 2, 6, -1, 1], -20)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [22, 21, 19, 17, 15, 13, 11, 9, 5, 1, 19], 5)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [1, 2, -3, -4, 5, -3, 5, 1, -3], -3)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -100, -110, -90], -100)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [5, 3, 7, 7, 2, -100, 9, -1, -10, 5, 0], -10)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [2, 5, 3, -110, 8, 1, 1, 9, 23, -10, 0, 23], -10)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [5, 3, 7, 8, -10, 1, 9, 23, -11, 0, -30, 9], -11)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [23, 4, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 11], 4)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [-61, -10, -20, 21, -40, -50, -60, -70, -80, -90, -100, -110, -40], -100)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [1, 1, 0, -1, -2, -31, 2, 3, -1, -2], -2)
    puts "ok 699 HEP_OK_TOKEN"
    check(700, [2, 0, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10], -9)
    puts "ok 700 HEP_OK_TOKEN"
  end

  def test_0014
    check(701, [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, 21], 5)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [1, 2, 1, 0, -1, -2, 2, 3, 2], -1)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [5, 3, 21, 7, 7, 9, -10, 5, 0], 0)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, -31, 21, 15], 1)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [-20, -30, -40, -50, -109, 21, -70, -80, -90, -100, -110, -90], -109)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [23, 21, 19, 17, 16, 13, 11, 9, 5, 1, 11, 19], 5)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [5, 3, -110, -1, -30, 0, 9, 23, -10, 0, 23, 5], -30)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [1, 23, 1, 15, -1, -2, -1, -21, 2], -2)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [-10, -20, -30, -40, -50, -60, -70, -110, -80, -90, -100, -110, -90, -90], -100)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [-8, 0, -3, -5, 2], -5)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [23, 21, 17, 15, 13, 11, 9, 7, 5, 1, 13], 5)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [-4, 15, 13, 16, 12, 14, 15, 15], 12)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [5, 3, 7, 8, -10, 1, 9, 23, -10, 0, -30], -10)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [1, -8, 3, 22, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -8, -10, -8, 4, -10], -8)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [6, 3, 8, 1, 9, -1, -10, 0, -1, 8], -1)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [-80, 1, 1, 0, 0, -1, -1, -30, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8, 5], -50)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [2, 0, 3, 4, 5, 6, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, 6], -9)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [-109, 23, 21, 17, 15, 13, 11, 9, -109, 7, -90, 1, 17, 9], -90)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [6, 3, 8, 1, 9, -1, -10, -10, 0, 0, 8], -1)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [22, -11, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, -31, 21, 15, 19], -11)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [-8, 3, -5, 2], -5)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [23, 4, 21, -100, 17, 15, 13, 11, 9, 7, 5, 1, 11], 1)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [-20, 1, 1, 1, -2, -21, -2, -1, -21, 2, 2], -20)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [23, 4, 21, 19, 17, 13, 11, 9, 7, 1, 11], 4)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [5, 3, 8, 2, 1, -50, -1, 14, 0], -1)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [1, 2, 0, -2, 2, 17], 0)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [1, 1, 1, 0, -1, -2, 17, 8, 3], -1)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [-5, -8, -20, 3, -3, -4, -11, 3], -11)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, -2, 2], -1)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [6, 3, 7, 8, 9, -1, -10, 0, -1], -1)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [5, 3, 8, 2, 1, -1, 14, 0], 0)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [2, -8, 3, -5, 2], -5)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [24, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 5], 5)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [-40, -20, 2, -2, -1, -1, -2, 2, -2, -2], -20)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [11, -4, 15, 23, 16, 12, 14, 15, -3, 15], -3)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [-10, -20, -40, 2, -91, -109, 21, -70, -80, -90, -100, -110, -109], -109)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [-4, 15, 13, 16, 14, 12, 14, 15, 15], 12)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [1, 7, 9, 11, 13, 15, 17, 19, 21, 23], 7)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -9, -3, -4, -5, -6, -7, -8, -9, -10, -4], -9)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [22, 21, 19, 17, 15, 13, 11, 9, 5, 5, 1, 19], 5)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [6, 3, 1, 9, -1, -10, 0, -1, 8], -1)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [-8, 2, -3, -4, -3, 2, -3], -4)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, -2, 2, -2], -1)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [-40, -20, 2, -2, -1, -2, -2, 2, -2, -2, -2], -20)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [23, 21, 19, 13, 11, 9, 7, 4, 1, 11], 4)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [1, 2, -3, -4, 5, -2], -3)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [23, 17, 15, 13, 11, 9, 7, -90, 1], 1)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [1, 2, 3, 4, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -9, -10, -8, 4, -9], -9)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -9, -3, -4, -5, -6, -7, -8, -9, -10, -1], -9)
    puts "ok 749 HEP_OK_TOKEN"
    check(750, [-20, 1, 1, -2, -1, -2, 1, 4], -2)
    puts "ok 750 HEP_OK_TOKEN"
  end

  def test_0015
    check(751, [11, -4, 4, 16, -7, 15, 15], -4)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [-8, -10, -3, -4, -4, -3, -3, -4], -8)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [5, 3, 7, 8, -10, 0, 1, 9, 23, -10, 0, 6, -30], -10)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [22, -11, 19, 17, 15, 13, 9, 9, 6, 5, 1, 13, 19, -31, 21, 15, 19], -11)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [5, -10, -20, -30, -40, 2, -91, -109, 21, -70, -80, -90, -100, -110], -109)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [22, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, -31, 21, 15], 1)
    puts "ok 756 HEP_OK_TOKEN"
    check(758, [2, 3, 4, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -9, -10, -8, 23, 4, -9], -9)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [23, 21, 19, 17, 15, 13, 9, -1, 6, 6, 1, 19, -31, 21, 15], -1)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [-20, 2, 3, 22, 5, 6, 8, 22, -1, -2, -3, -4, -5, -6, -8, -10, -8, 4, -10], -10)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [23, 2, -90, 17, 15, 12, 11, -2, 9, 7, 5, -80, 0, 11, 5, 7, 17], -80)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [5, 3, -110, -1, -30, 0, 9, 23, -10, 0, 23], -30)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [5, 3, 21, 7, 7, 9, 5, 0], 3)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [1, 2, 3, 5, 7, 8, 9, 10, -1, -2, -3, -5, 14, -6, -7, -7, -8, -9, -10, 9, -6, -5], -9)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [-10, -20, -30, -40, -60, -70, -80, -90, -100, -110, -90], -100)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [5, -110, 8, -2, -30, 1, 9, 23, -10, 0, 23], -30)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -9, -3, -4, -5, -6, -7, -8, -9, -10, -8], -9)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [2, 5, 3, -110, 8, 1, 1, 9, -91, -10, 0, 23], -91)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [11, -4, 15, 13, 16, 12, 14, 15], 11)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [-20, -30, -40, -50, -109, 21, -70, -80, -90, -100, -110, -90, -70], -109)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [1, 5, 22, 9, 13, 17, 19, 21, 23, 23], 5)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [1, 20, 1, 0, 1, -1, -2, 8, 4], -1)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [-80, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -50, 8, 7, -1], -50)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [21, 19, 17, 15, 13, 11, 9, 5, 1, 19], 5)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [-10, -20, -30, -40, -50, 21, -50, -90, -100, -110, -80, 21], -100)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [-10, -20, -30, -40, -50, 21, -50, -90, -100, -110, -80, 21, -50], -100)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [1, 1, 1, 0, -1, -2, 8, 3, -1, -1], -1)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [23, 17, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 1], 5)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [-10, -20, -30, -40, -50, -90, -21, -91, -110], -91)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [1, 1, 1, 0, -1, -2, 17, 8, 11], -1)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -9, -3, -4, -5, -6, 0, -8, -9, -10, -8], -9)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [20, 2, 1, 0, -1, -2, 2, 3, -1], -1)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [23, 2, -90, 17, 15, 12, 11, -2, 9, 7, 5, -80, 0, 7, 17, 2], -80)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [23, 19, 21, 17, 15, 13, 11, 9, 7, -90, 1, -1], -1)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [-80, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, -81, 8], -80)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 21, 15], 5)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [-60, -20, 1, 1, 1, -2, -1, -2, -1, -21, 2, -1, 1], -21)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [23, 21, 19, 17, 15, 12, 11, 9, 7, -109, 1, 11], 1)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [-5, 1, 1, 2, -4, 5, -3], -4)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [23, 21, 19, 17, 15, 12, 11, 8, 9, 7, 5, 1, 11, 5], 5)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [23, 2, -90, 17, 15, 12, 11, -2, 9, 7, 5, -80, 0, 11, 5, 7, 17, 12, -90], -80)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [1, 2, 1, 0, -1, -2, 2, 3, -1, 2, -2], -1)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [23, 21, 19, 17, -29, 13, 9, 9, 6, 5, 1, 19, 21], 1)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [-10, -5, -30, -40, 2, -91, -109, 21, -70, -80, -90, -100, -110], -109)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [6, 3, 7, 8, 9, -1, -10, 1, -1], -1)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [0, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8], -1)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [1, 9, 3, 4, 5, 6, 8, 10, -1, -2, -3, -4, -5, -6, -7, -9, -10, -8, 4, -9], -9)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [5, 3, 21, 7, 7, 9, -10, 5, 0, 9], 0)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [5, 3, 7, 8, -30, 1, 9, 23, -10, 0, 0, -30, 7], -10)
    puts "ok 799 HEP_OK_TOKEN"
    check(800, [23, 21, 19, 15, 13, 11, 9, 7, 4, 1, 11, 11], 4)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [1, 5, 9, 13, 11, 17, 19, 21, 23], 5)
    puts "ok 801 HEP_OK_TOKEN"
  end

  def test_0016
    check(802, [5, 3, 9, 2, 1, 10, -1, -10, 0, 10], -1)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [23, 21, 19, 17, 16, 11, 9, 5, 1, 11, 19], 5)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [1, 2, 3, 4, 5, 7, 8, 9, 10, -1, -2, -9, -5, -3, -4, -5, -6, -7, -8, -9, -10, -1], -9)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [1, 1, 1, 0, 0, -1, -1, -3, 3, -2, -50, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 6], -3)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [13, 21, 19, 17, 16, 11, 9, 5, 1, 11, 13, 2, 19], 2)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [1, 1, 1, 0, 0, -1, -1, -2, 3, -2, -50, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 6, 1], -2)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [1, 2, 1, 0, -1, -2, 3, 3, -1, -60, -1, 2, -2], -2)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [11, 14, 13, 16, 12, 14, 15], 12)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [-10, -20, 21, -40, -50, -60, -70, -80, -90, -100, -110, -90, -40], -100)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [1, 2, 1, 0, -1, -2, -81, 3, -1], -2)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [1, 2, 3, 4, 5, 6, 7, 8, -20, 10, -1, -2, -9, -3, -4, -5, -6, 0, -8, -9, -10, -8], -10)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [1, 1, 1, 0, -1, -1, -2, 2, -2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8], -1)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [-10, -20, -30, -40, -50, -60, -70, -80, -90, -91, -100, -110, -90], -100)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [-10, -20, -30, -40, -50, 21, -70, -50, -90, -100, -110, -80, -100, -40], -100)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [-10, -20, -30, -40, -50, -60, -70, -80, -1, -90, -100, -110, -40], -100)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [5, 3, 7, 8, 2, 1, -1, -10, 0], -1)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [23, 21, 17, 15, 13, 11, 9, 7, 5, 8, 1, 13, 9], 5)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [-8, 3, -3, -5, -3], -5)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [1, 2, 3, 4, 5, 7, 8, 9, 10, -1, -2, -3, -4, -5, -6, -7, -7, -8, -9, -10, -7], -9)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [-8, -100, -10, -3, -4, -4, -3, -3, -4], -10)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [-10, -20, -30, -51, -40, -50, -80, -91, -110], -91)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [1, 1, 1, 0, 0, -1, -1, -2, -2, 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 7], -1)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [1, 1, 1, -2, -30, -1, -2, -1, -21, 2, 1], -21)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [1, 5, 9, 13, 17, 19, 23, 23], 5)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [23, 17, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 7], 5)
    puts "ok 826 HEP_OK_TOKEN"
  end
end
