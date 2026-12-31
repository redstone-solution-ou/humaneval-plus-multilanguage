require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, lst1, lst2, expected)
    got = exchange(lst1, lst2)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [1, 2, 3, 4], [1, 2, 3, 4], "YES")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [1, 2, 3, 4], [1, 5, 3, 4], "NO")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [1, 2, 3, 4], [2, 1, 4, 3], "YES")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [5, 7, 3], [2, 6, 4], "YES")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [5, 7, 3], [2, 6, 3], "NO")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [3, 2, 6, 1, 8, 9], [3, 5, 5, 1, 1, 1], "NO")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [100, 200], [200, 200], "YES")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [2, 4, 6], [1, 3, 5], "YES")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [1, 3, 5], [2, 4, 6], "YES")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [2, 2, 2], [1, 3, 5], "YES")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [1, 3, 5], [2, 2, 2], "YES")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [1, 3, 5, 7], [2, 4, 6], "NO")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [2, 4, 6], [1, 3, 5, 7], "YES")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [1, 3, 5, 7], [2, 4, 6, 8], "YES")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [2, 4, 6, 8], [1, 3, 5, 7], "YES")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [1, 3, 5, 7], [5, 7, 9, 11], "NO")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [5, 7, 9, 11], [1, 3, 5, 7], "NO")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [1, 5, 7], [5, 7, 9, 11], "NO")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [2, 4, 6, 8, 8], [1, 3, 5, 7], "YES")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [5, 7, 11], [1, 3, 5, 7], "NO")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [1, 3, 5, 7, 7], [2, 4, 6, 8], "NO")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [1, 3, 5, 7], [1, 3, 5, 7], "NO")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [1, 3, 5, 7, 7], [2, 4, 6, 8, 6], "YES")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [1, 3, 5, 7], [5, 7, 4, 11], "NO")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [1, 3, 2, 7, 4, 7], [2, 4, 6, 8], "YES")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [2, 4, 6, 8], [1, 3, 11, 7], "YES")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [1, 3, 5, 7, 5], [1, 3, 5, 7, 5], "NO")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [1, 3, 5], [1, 3, 5], "NO")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [2, 4, 6, 6, 8, 6, 8], [1, 4, 3, 5, 7, 7], "YES")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [1, 3, 2, 5, 7, 3], [1, 3, 2, 5, 7, 3], "NO")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [5, 4, 3, 5, 7], [5, 4, 3, 5, 7], "NO")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [1, 3, 5, 7, 3], [1, 3, 5, 7, 3], "NO")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [1, 3, 2, 2, 7, 4, 7], [2, 4, 6, 8], "YES")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [1, 3, 2, 5, 7, 3, 3], [1, 3, 2, 5, 7, 3, 3], "NO")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [1, 3, 2, 5, 7, 7], [1, 3, 2, 5, 7, 7], "NO")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [1, 3, 2, 5], [1, 3, 2, 5], "NO")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [2, 4, 11, 6, 6], [1, 3, 5], "NO")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [1, 2, 5, 7, 3, 3], [1, 2, 5, 7, 3, 3], "NO")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [3, 5, 7], [3, 5, 7], "NO")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [4, 1, 3, 5, 7, 3, 3], [4, 1, 3, 5, 7, 3, 3], "NO")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [6], [1, 7, 7], "YES")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [-1, 3, 5], [-1, 3, 5], "NO")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [1, 3, 5, 7, 1, 5], [1, 3, 5, 7, 1, 5], "NO")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [1, 2, 5, 7, 3], [1, 2, 5, 7, 3], "NO")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [1, 3, 5, 7, 7], [1, 3, 5, 7, 7], "NO")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [1, 3, 2, 7], [2, 4, 6], "YES")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [2, 5, 4, 6], [2, 5, 4, 6], "YES")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [1, 3, 5, 7, 1], [5, 7, 4, 11], "NO")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [2, 4, 6, 3, 8], [1, 3, 5, 7], "NO")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [1, 3, 5, 5, 1], [1, 3, 5, 5, 1], "NO")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [2, 3, 6, 8, 2], [1, 3, 2, 7, 4, 7], "YES")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [5, 7, 11], [1, 4, 3, 5, 7, 1], "NO")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [1, 4, 5, 7], [1, 4, 5, 7], "NO")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [5, 1, 3, 9, 5, 7], [5, 1, 3, 9, 5, 7], "NO")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [4, 3, 5, 7, 7], [4, 3, 5, 7, 7], "NO")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [3, 4, 7, 3], [3, 4, 7, 3], "NO")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [1, 6, 3, 2, 5, 3, 5], [1, 6, 3, 2, 5, 3, 5], "NO")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [5, 7, 4, 11], [1, 4, 3, 5, 7], "NO")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [1, 8, 2, 5, 3, 3, 3], [1, 8, 2, 5, 3, 3, 3], "NO")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [4, 1, 3, 5, 7, 3, 1, 3], [4, 1, 3, 5, 7, 3, 1, 3], "NO")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [1, 3, 7, 3], [1, 3, 7, 3], "NO")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [1, 3, 11], [2, 2], "NO")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [2, 6, 8, 8], [2, 6, 8, 8], "YES")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [1, 6, 3, 2, 5, 3, 5, 2], [1, 6, 3, 2, 5, 3, 5, 2], "NO")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [1, 3, 2, 7], [2, 6, 6], "YES")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [2, 4, 11, 6, 3, 11, 6], [2, 4, 11, 6, 3, 11, 6], "YES")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [1, 3, 5, 7, 4, 7], [1, 3, 5, 7, 4, 7], "NO")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [2, 2], [1, 3, 5], "YES")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [1, 3, 3], [1, 3, 3], "NO")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [2, 4, 6], [2, 4, 6], "YES")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [5, 2, 3, 9, 5, 7, 2], [5, 2, 3, 9, 5, 7, 2], "NO")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [7, 2, 4, 6, 8, 8], [1, 3, 5, 7], "NO")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [6, 2, 2], [6, 2, 2], "YES")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [1, 3, 2, 7, 8, 4, 7], [1, 3, 2, 7, 8, 4, 7], "NO")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [2, 2], [3, 5], "YES")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [5, 4, 4, 5, 7], [5, 4, 4, 5, 7], "NO")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [1, 4, 5, 1, 7, 5], [1, 4, 5, 1, 7, 5], "NO")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [1, 3, 5, 7, 0, 5], [1, 3, 5, 7, 0, 5], "NO")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [-1, 1, 3], [-1, 1, 3], "NO")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [5, 0, 2, 3, 9, 5, 7, 2], [5, 0, 2, 3, 9, 5, 7, 2], "NO")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [1, 3, 5, 7, 1], [1, 3, 5, 7, 1], "NO")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [1, 3, 2, 5, 7, 3, 5], [1, 3, 2, 5, 7, 3, 5], "NO")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [1, 3, 2, 8, 5, 7, 3], [1, 3, 2, 8, 5, 7, 3], "NO")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [2, 4, 6, 6], [2, 4, 6, 6], "YES")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [1, 4, 11, 6, 3, 11, 6], [1, 4, 11, 6, 3, 11, 6], "NO")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [2, 4, 6], [1, 3, 1, 4, 7], "YES")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [1, 3, 1, 2, 2, 7, 4, 7], [1, 3, 1, 2, 2, 7, 4, 7], "NO")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [1, 3, 2, 1, 2, 2, 7, 4, 7], [1, 3, 2, 1, 2, 2, 7, 4, 7], "NO")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [1, 3, 11, 0, 7], [1, 3, 11, 0, 7], "NO")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [1, 7, 7], [1, 7, 7], "NO")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [2, -1, 11, 8], [2, -1, 11, 8], "YES")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [4, 1, 3, 7, 3, 8, 3, 3], [4, 1, 3, 7, 3, 8, 3, 3], "NO")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [5, 1, 3, 0, 9, 5, 7], [5, 1, 3, 0, 9, 5, 7], "NO")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [1, 4, 5], [1, 4, 5], "NO")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [4, 2, 3, 6, 7, 3, 1, 3], [4, 2, 3, 6, 7, 3, 1, 3], "NO")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [1, 3, 2, 5, 5], [1, 3, 2, 5, 5], "NO")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [4, 2, 3, 6, 7, 3, 1, 3, 4], [4, 2, 3, 6, 7, 3, 1, 3, 4], "NO")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [3, 5, 7, 0, 5], [3, 5, 7, 0, 5], "NO")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [5, 2, 4, 6, 4], [5, 2, 4, 6, 4], "YES")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [0, 1, 4, 5], [0, 1, 4, 5], "YES")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [1, 3, 5, 5, 5], [1, 3, 5, 5, 5], "NO")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [3, 5, 4, 7], [3, 5, 4, 7], "NO")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [2, 2, 2], [1, -1, 5], "YES")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [4, 11, 6, 3, 11, 6], [4, 11, 6, 3, 11, 6], "YES")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [2, 4, 8], [1, 3, 11, 7], "YES")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [1, 3, 5, 7], [2, 4, 6, 8, 8], "YES")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [1, 5, 7, 1, 7], [1, 5, 7, 1, 7], "NO")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [1, 1, 1, 1], [2, 2, 2, 2], "YES")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [7, 3, 5, 2], [4, 6, 8, 1], "YES")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [1, 9, 11, 13], [2, 4, 6, 8], "YES")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [1, 1, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 1], "YES")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [1, 3, 5, 7, 1, 3, 5, 7], [2, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [1, 2, 3, 4], [5, 6, 7, 8], "YES")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [1, 1, 1, 1], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [1, 1, 1, 2], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [1, 1, 1, 2], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [1, 1, 1, 1], [2, 2, 2, 2, 9, 2, 2], "YES")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [1, 1, 1, 3], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [3, 2, 2, 6, 2], [3, 2, 2, 6, 2], "YES")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [2, 2, 6, 2], [2, 2, 6, 2], "YES")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [1, 1, 0, 1, 1], [1, 1, 0, 1, 1], "NO")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [1, 1, 1, 2, 6, 1, 1], [1, 1, 1, 2, 6, 1, 1], "NO")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [1, 1, 0, 1, 0], [1, 1, 0, 1, 0], "NO")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [1, 5, 1, 0, 1, 1], [1, 5, 1, 0, 1, 1], "NO")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [1, 0, 1, 0, 1, 0, 0], [1, 0, 1, 0, 1, 0, 0], "YES")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [4, 2, 2, 2, 2, 2, 2, 2], [4, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [2, 2, 2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [2, 2, 0, 6, 2], [2, 2, 0, 6, 2], "YES")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [4, 2, 2, 2, 2, 2, 2, 2, 2], [4, 2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [1, 1, 0, 1], [1, 1, 0, 1], "NO")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [2, 2, 2, 2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [5, 6, 2, 8, 2], [5, 6, 2, 8, 2], "YES")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [1, 1, 1, 0, 1], [1, 1, 1, 0, 1], "NO")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [1, 1, 1, 6, 1, 1], [1, 1, 1, 6, 1, 1], "NO")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [4, 7, 7, 8, 1], [7, 3, 5, 2], "NO")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [1, 1, 1, 11, 1], [2, 2, 2, 2, 9, 2, 2], "YES")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [1, 9, 13], [2, 4, 6, 8], "YES")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [5, 6, 6, 2, 8, 2], [5, 6, 6, 2, 8, 2], "YES")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [2, 2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [1, 1, 1, 9, 6, 1, 1, 1], [1, 1, 1, 9, 6, 1, 1, 1], "NO")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [1, 3, 5, 7, 1, 3, 5, 7, 7, 3], [1, 3, 5, 7, 1, 3, 5, 7, 7, 3], "NO")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [1, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [1, 2, 1, 1, 1], [2, 2, 2, 2], "YES")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [3, 2, 2, 2], [3, 2, 2, 2], "YES")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [1, 1, 1, 1, 9, 6, 1, 1, 1], [1, 1, 1, 1, 9, 6, 1, 1, 1], "NO")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [2, 3, 6, 8], [1, 9, 11, 13], "NO")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [1, 1, 0, 0, 1, 0], [1, 1, 0, 0, 1, 0], "YES")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [3, 4, 2, 2, 4], [3, 4, 2, 2, 4], "YES")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [2, 4, 6, 8, 2, 4, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7], "YES")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [3, 4, 2, 2, 4, 2, 4], [3, 4, 2, 2, 4, 2, 4], "YES")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [1, 1, 0, 1, 1, 1], [1, 1, 0, 1, 1, 1], "NO")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [2, 4, 6, 8, 1, 4, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7], "NO")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [6, 1, 1, 0, 1], [6, 1, 1, 0, 1], "NO")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [1, 1, 0], [1, 1, 0], "NO")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [9, 6, 1, 1, 0, 1], [9, 6, 1, 1, 0, 1], "NO")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [1, 1, 1, 1], [1, 1, 1, 1], "NO")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [1, 1, 1, 9, 6, 1, 1], [1, 1, 1, 9, 6, 1, 1], "NO")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [3, 4, 2, 2, 4, 3, 2, 4], [3, 4, 2, 2, 4, 3, 2, 4], "YES")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [9, 6, 1, 1, 0, 1, 2], [9, 6, 1, 1, 0, 1, 2], "NO")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [5, 2, 8, 2], [5, 2, 8, 2], "YES")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [4, 7, 7, 8, 5, 1, 7], [4, 7, 7, 8, 5, 1, 7], "NO")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [1, 1, 1, 2], [2, 2, 5, 2, 2, 2, 2], "YES")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [1, 1, 0, 0, 1, 1, 0], [1, 1, 0, 0, 1, 1, 0], "NO")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [5, 6, 6, 2, 8, 2, 2], [5, 6, 6, 2, 8, 2, 2], "YES")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2], "YES")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [7, 3, 5, 2, 2], [7, 3, 5, 2, 2], "NO")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [1, 1, 1, 1, 1], [2, 2, 2, 2], "NO")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [2, 2, 2, 2, 2, 2, 2], [6, 1, 1, 1, 1, 1, 1, 1], "YES")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [1, 1, 1, 1, 1], [1, 1, 1, 1, 1], "NO")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [2, 4, 6, 8, 8], [2, 4, 6, 8, 8], "YES")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [9, 6, 1, 1, 1, 2], [9, 6, 1, 1, 1, 2], "NO")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [13, 1, 0, 1, 0], [13, 1, 0, 1, 0], "NO")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [6, 1, 3, 5, 7, 1, 9, 7, 5, 7], [2, 4, 6, 2, 4, 6, 8], "NO")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [1, 1, 1, 1], [2, 2, 2, 2, 1, 9, 2, 2], "YES")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [1, 1, 1, 1, 9, 6, 1, 1], [1, 1, 1, 1, 9, 6, 1, 1], "NO")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [1, 0, 1, 1, 1], [2, 2, 2], "NO")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [1, 1, 11, 0, 0, 1, 0], [1, 1, 11, 0, 0, 1, 0], "NO")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [1, 2, 3, 4, 3], [5, 6, 7, 8], "NO")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [3, 3, 2, 2, 2, 2, 2], [3, 3, 2, 2, 2, 2, 2], "YES")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [1, 5, 1, 0, 1, 1, 0], [1, 5, 1, 0, 1, 1, 0], "NO")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [2, 2, 2, 2, 1, 2], [2, 2, 2, 2, 1, 2], "YES")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [3, 2, 2, 2, 2], [3, 2, 2, 2, 2], "YES")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [13, 2, 2, 2, 2], [13, 2, 2, 2, 2], "YES")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [2, 2, 2], [2, 2, 2], "YES")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [4, 7, 7, 8, 13, 5, 1, 7, 7], [4, 7, 7, 8, 13, 5, 1, 7, 7], "NO")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [2, 4, 6, 9, 3, 1], [2, 4, 6, 9, 3, 1], "YES")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [2, 2, 2, 2], [2, 2, 2, 2], "YES")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [1, 2, 1, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1, 1], "NO")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [2, 2, 2, 1, 2], [2, 2, 2, 1, 2], "YES")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [1, 1, 6], [1, 1, 6], "NO")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [9, 6, 1, 1, 0, 1, 5], [9, 6, 1, 1, 0, 1, 5], "NO")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [1, 0, 1, 0, 0], [1, 0, 1, 0, 0], "YES")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [2, 4, 6, 8, 8, 2], [2, 4, 6, 8, 8, 2], "YES")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [3, 2, 2, 2, 2, 3], [3, 2, 2, 2, 2, 3], "YES")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [2, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1], "NO")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [2, 2, 0, 2, 2, 2, 1], [2, 2, 0, 2, 2, 2, 1], "YES")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [1, 2, 1, 1, 1, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [4, 7, 7, 8, 13, 5, 1, 7, 7, 7], [4, 7, 7, 8, 13, 5, 1, 7, 7, 7], "NO")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [13, 2, 2, 5, 2, 2], [13, 2, 2, 5, 2, 2], "YES")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [6, 1, 0, 1], [6, 1, 0, 1], "YES")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [5, 5, 2, 8, 2], [5, 5, 2, 8, 2], "YES")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [1, 1, 0, 1, 0, 1], [1, 1, 0, 1, 0, 1], "NO")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [6, 1, 1, 0, 0], [6, 1, 1, 0, 0], "YES")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [5, 5, 7, 2, 8, 2, 5], [5, 5, 7, 2, 8, 2, 5], "NO")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [2, 5, 2, 2, 2, 2], [2, 5, 2, 2, 2, 2], "YES")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [9, 6, 1, 1, 0], [9, 6, 1, 1, 0], "NO")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [4, 7, 8, 5, 1, 7], [4, 7, 8, 5, 1, 7], "NO")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [9, 6, 1, 1, 0, 2], [9, 6, 1, 1, 0, 2], "YES")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [3, 4, 2, 3, 2, 4, 2, 4, 4], [3, 4, 2, 3, 2, 4, 2, 4, 4], "YES")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [4, 6, 4, 4], [4, 6, 4, 4], "YES")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [4, 7, 7, 8, 1], [4, 7, 7, 8, 1], "NO")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [3, 4, 2, 3, 2, 4, 2, 4, 4, 4], [3, 4, 2, 3, 2, 4, 2, 4, 4, 4], "YES")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [3, 0, 2, 6, 2], [3, 0, 2, 6, 2], "YES")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [2, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 1, 1], "YES")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [4, 6, 8, 8, 2], [4, 6, 8, 8, 2], "YES")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [2, 4, 6, 8, 8, 2, 8], [2, 4, 6, 8, 8, 2, 8], "YES")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [13, 5, 2, 2, 5, 1, 2], [13, 5, 2, 2, 5, 1, 2], "NO")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [2, 4, 8, 8], [2, 4, 8, 8], "YES")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [1, 1, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [1, 1, 1, 1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [1, 1, 0, 3, 1, 0], [1, 1, 0, 3, 1, 0], "NO")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [4, 7, 7, 8, 13, 5, 1, 7, 7, 13], [4, 7, 7, 8, 13, 5, 1, 7, 7, 13], "NO")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [4, 7, 7, 7, 8, 13, 5, 1, 7, 7, 7], [4, 7, 7, 7, 8, 13, 5, 1, 7, 7, 7], "NO")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [1, 1, 2], [1, 1, 2], "NO")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [9, 6, 1, 0, 1], [9, 6, 1, 0, 1], "NO")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [1, 1, 1, 1, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2], "NO")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [1, 9], [2, 4, 6, 8], "YES")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [1, 4, 7, 7, 8, 13, 5, 1, 7, 7, 7], [1, 4, 7, 7, 8, 13, 5, 1, 7, 7, 7], "NO")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [2, 4, 6, 2, 4, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7], "YES")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [2, 2, 2, 0, 6, 2, 2], [2, 2, 2, 0, 6, 2, 2], "YES")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [5, 5, 2, 7, 2], [5, 5, 2, 7, 2], "NO")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [2, 1, 1], [2, 1, 1], "NO")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [1, 5, 1, 0, 1, 1, 1], [1, 5, 1, 0, 1, 1, 1], "NO")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [1, 4, 7, 7, 8, 13, 1, 7, 7, 7], [1, 4, 7, 7, 8, 13, 1, 7, 7, 7], "NO")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [1, 1, 5, 2], [1, 1, 5, 2], "NO")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [1, 3, 7, 1, 3, 5, 7], [2, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [1, 5, 7, 1, 3, 5, 7], [2, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [6, 1, 3, 5, 7], [2, 4, 6, 8, 8], "YES")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 2], "YES")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [1, 9], [4, 6, 8], "YES")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [7, 2, 2, 2, 2], [7, 2, 2, 2, 2], "YES")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [2, 4, 6, 5, 3, 1], [2, 4, 6, 5, 3, 1], "YES")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [2, 4, 6, 2, 4, 6, 8], [1, 3, 7, 5, 7, 1, 3, 5, 6], "YES")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [1, 1, 7, 0, 1], [1, 1, 7, 0, 1], "NO")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [6, 1, 4, 5, 7, 1, 9, 7, 5, 7], [6, 1, 4, 5, 7, 1, 9, 7, 5, 7], "NO")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [5, 6, 8, 8], [5, 6, 8, 8], "YES")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [1, 0, 7, 0, 1], [1, 0, 7, 0, 1], "NO")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [3, 0, 2, 7, 2], [3, 0, 2, 7, 2], "YES")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [0, 7, 8, 5, 1, 7, 4], [0, 7, 8, 5, 1, 7, 4], "NO")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [12, 2, 1, 2, 5, 2, 2, 2], [12, 2, 1, 2, 5, 2, 2, 2], "YES")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [1, 2, 3, 4, 3], [6, 7, 8], "NO")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [2, 2, 2, 2, 9, 2, 2], [2, 2, 2, 2, 9, 2, 2], "YES")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [2, 2, 2, 2, 2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2], "NO")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [3, 2, 0, 2], [3, 2, 0, 2], "YES")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [2, 0, 2, 2, 2, 2, 2, 2], [2, 0, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [13, 1, 0, 1], [13, 1, 0, 1], "NO")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [1, 1, 11, 0, 0, 0, 1, 0, 1], [1, 1, 11, 0, 0, 0, 1, 0, 1], "NO")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [2, 6, 2], [2, 6, 2], "YES")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [2, 2, 0, 6, 2, 0], [2, 2, 0, 6, 2, 0], "YES")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [2, 0, 2, 1, 2, 2, 2, 2, 2, 2], [2, 0, 2, 1, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [3, 2, 2, 6, 2, 2], [3, 2, 2, 6, 2, 2], "YES")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [1, 1, 0, 0, 1, 1, 1], [1, 1, 0, 0, 1, 1, 1], "NO")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [1, 0, 7, 0, 5, 1], [1, 0, 7, 0, 5, 1], "NO")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [1, 9, 13], [2, 4, 6, 6, 8], "YES")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [1, 4, 7, 7, 13, 5, 1, 7, 7, 7], [1, 4, 7, 7, 13, 5, 1, 7, 7, 7], "NO")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [4, 7, 7, 8, 13, 5, 7, 7, 13], [4, 7, 7, 8, 13, 5, 7, 7, 13], "NO")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [1, 2, 1, 1, 1], [2, 2, 2], "NO")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [1, 1, 1, 1, 9, 6, 1, 1, 1, 1, 1], [1, 1, 1, 1, 9, 6, 1, 1, 1, 1, 1], "NO")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [2, 2, 1, 2, 2, 2, 2, 2], [2, 2, 1, 2, 2, 2, 2, 2], "YES")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [6, 1, 3, 5, 7], [6, 1, 3, 5, 7], "NO")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [2, 2, 2, 2, 2, 2, 5, 2], [1, 1, 1, 2], "YES")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [1, 3, 7, 5, 4, 7, 1, 3, 5, 6], [1, 3, 7, 5, 4, 7, 1, 3, 5, 6], "NO")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [2, 4, 6, 6, 9, 3, 1, 6], [2, 4, 6, 6, 9, 3, 1, 6], "YES")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [5, 6, 6, 2, 8, 2, 1], [5, 6, 6, 2, 8, 2, 1], "YES")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [9, 6, 1, 1, 0, 1, 2, 1], [9, 6, 1, 1, 0, 1, 2, 1], "NO")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [2, 1, 1, 1, 1, 1], [2, 2, 2, 2], "NO")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [1, 8, 4, 7, 7, 13, 5, 1, 7, 7, 7, 7], [1, 8, 4, 7, 7, 13, 5, 1, 7, 7, 7, 7], "NO")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [1, 2, 1, 1, 1], [1, 2, 1, 1, 1], "NO")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [2, 2, 3, 2, 2, 2], [2, 2, 3, 2, 2, 2], "YES")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [4, 8, 8, 2], [4, 8, 8, 2], "YES")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [1, 8], [4, 6, 8], "YES")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [5, 6, 6, 3, 8, 2], [5, 6, 6, 3, 8, 2], "YES")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [7, 3, 1, 5, 2, 2, 5], [7, 3, 1, 5, 2, 2, 5], "NO")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [6, 1, 1, 1, 0, 1], [6, 1, 1, 1, 0, 1], "NO")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [9, 0, 6, 13, 1, 1], [9, 0, 6, 13, 1, 1], "NO")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [6, 0, 1, 1], [6, 0, 1, 1], "YES")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [1, 1, 0, 0, 1, 13, 1, 1], [1, 1, 0, 0, 1, 13, 1, 1], "NO")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [8, 1, 2, 1, 1, 1, 1, 1, 2], [8, 1, 2, 1, 1, 1, 1, 1, 2], "NO")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [1, 4, 7, 7, 11, 8, 13, 1, 7, 2, 7, 7], [1, 4, 7, 7, 11, 8, 13, 1, 7, 2, 7, 7], "NO")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [9, 6, 1, 5, 5, 0], [9, 6, 1, 5, 5, 0], "NO")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [5, 4, 6, 4], [5, 4, 6, 4], "YES")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [1, 2, 6, 1, 1, 1, 1, 1, 1], [1, 2, 6, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [4, 7, 7, 8, 5, 1, 7, 7, 7], [4, 7, 7, 8, 5, 1, 7, 7, 7], "NO")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [2, 4, 13, 8, 8], [2, 4, 13, 8, 8], "YES")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [13, 5, 2, 2, 8, 5, 1, 1], [13, 5, 2, 2, 8, 5, 1, 1], "NO")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [3, 6, 2, 3, 2, 4, 2, 4, 4], [3, 6, 2, 3, 2, 4, 2, 4, 4], "YES")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [1, 1], [1, 1], "NO")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [13, 5, 2, 5, 2, 8, 5, 1, 1], [13, 5, 2, 5, 2, 8, 5, 1, 1], "NO")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [1, 0, 1, 0, 1, 0, 0, 0], [1, 0, 1, 0, 1, 0, 0, 0], "YES")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [2, 13, 1, 0, 1, 0], [2, 13, 1, 0, 1, 0], "YES")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [2, 2, 2, 2], [2, 1, 1, 1, 1, 1], "YES")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [9, 6, 1, -1, 1, 0, 1, 2], [9, 6, 1, -1, 1, 0, 1, 2], "NO")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [2, 2, 6, 2, 2, 2], [2, 2, 6, 2, 2, 2], "YES")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [1, 0, 1, 1, 12], [1, 0, 1, 1, 12], "NO")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [2, 4, 6, 8, 8], [1, 3, 7, 3], "YES")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [2, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 2, 1, 1, 1], "YES")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [3, 4, 2, 2, 5, 2, 4], [3, 4, 2, 2, 5, 2, 4], "YES")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [3, 5, 2, 2, 4], [3, 5, 2, 2, 4], "YES")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [12, 12, 8], [12, 12, 8], "YES")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [2, 1, 0, 1, 0], [2, 1, 0, 1, 0], "YES")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [1, 5, 0, 1, 1], [1, 5, 0, 1, 1], "NO")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [1, 5, 7, 1, 3, 5, 7, 7], [1, 5, 7, 1, 3, 5, 7, 7], "NO")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [9, 1, 1, 1, 2], [9, 1, 1, 1, 2], "NO")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [1, 2, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1], "NO")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [12, 1, 1, 0, 1, 6], [12, 1, 1, 0, 1, 6], "YES")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [1, 1, 11, 0, 0, 0, 1, 0, 1, 0], [1, 1, 11, 0, 0, 0, 1, 0, 1, 0], "YES")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [5, 5, 2, 9, 2, 5], [5, 5, 2, 9, 2, 5], "NO")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [1, 2, 1, 6, 1, 1, 1, 1, 1, 1, 1], [1, 2, 1, 6, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [1, 3, 7, 1, 3, 5, 7], [12, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [2, 4, 6, 2, 4, 6, 8], [1, 3, 7, 5, 7, 3, 5, 6], "YES")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [5, 5, 7, 2, 8, 6, 2, 5], [5, 5, 7, 2, 8, 6, 2, 5], "YES")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [2, 4, 6, 9, 3, 1, 2], [2, 4, 6, 9, 3, 1, 2], "YES")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [2, 4, 8, 2], [2, 4, 8, 2], "YES")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [9, 6, 0, 5, 1, 1, 0, 1], [9, 6, 0, 5, 1, 1, 0, 1], "NO")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [3, 3, 2, 2, 2, 2], [3, 3, 2, 2, 2, 2], "YES")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [6, 0, 1, 1, 6], [6, 0, 1, 1, 6], "YES")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [-1, 7, 8, 5, 1, 7, 5, 4], [-1, 7, 8, 5, 1, 7, 5, 4], "NO")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [9, 6, 1, -1, 0, 1, 2], [9, 6, 1, -1, 0, 1, 2], "NO")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [3, 4, 2, 2, 4, 2], [3, 4, 2, 2, 4, 2], "YES")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [1, 1, 1, 1, 9, 6, 7, 1, 1, 1, 1, 1], [1, 1, 1, 1, 9, 6, 7, 1, 1, 1, 1, 1], "NO")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [2, 4, 1, 1, 1, 1], [2, 2, 2, 2], "YES")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [2, 4, 6, 2, 4, 6, 8], [3, 7, 5, 7, 3, 5, 6], "YES")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [9, 6, 1, 1, 1, 2, 2], [9, 6, 1, 1, 1, 2, 2], "NO")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [2, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2], "YES")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [5, 4, 6, 6, 4, 5], [5, 4, 6, 6, 4, 5], "YES")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [7, 7, 3, 8, 1, 7, 7, 7], [7, 7, 3, 8, 1, 7, 7, 7], "NO")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [5, 6, 13, 8, 8], [5, 6, 13, 8, 8], "YES")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [5, 6, 9, 13, 8, 8], [5, 6, 9, 13, 8, 8], "YES")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [5, 6, 6, 2, 8, 2, 8], [5, 6, 6, 2, 8, 2, 8], "YES")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [2, 13, 1, 1, 0], [2, 13, 1, 1, 0], "NO")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [3, 2, 1, 1, 1, 1, 1, 1, 2], [3, 2, 1, 1, 1, 1, 1, 1, 2], "NO")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [6, 1, 1, 0, 2, 0], [6, 1, 1, 0, 2, 0], "YES")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [1, 2, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1], [1, 2, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [1, 2, 6, 1, 1, 1, 1, 1], [1, 2, 6, 1, 1, 1, 1, 1], "NO")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [2, 2, 2, 2, 2, 2, 5, 2], [2, 2, 2, 2, 2, 2, 5, 2], "YES")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [1, 5, 1, 0, 1, 1, 0, 1], [1, 5, 1, 0, 1, 1, 0, 1], "NO")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [2, 1, 1, 5, 2], [2, 1, 1, 5, 2], "NO")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [1, 8], [4, 6, 8, 4], "YES")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [1, 1, 1, 9, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2], "NO")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [6, 6, 8, 8], [6, 6, 8, 8], "YES")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [13, 2, 2, 5, 5, 2, 2], [13, 2, 2, 5, 5, 2, 2], "YES")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [1, 1, 2, 1, 1, 1, 1, 1], [1, 1, 2, 1, 1, 1, 1, 1], "NO")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [1, 0, 1, 0, 1, 0, 0, 0, 0], [1, 0, 1, 0, 1, 0, 0, 0, 0], "YES")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [2, 2, 2, 2, 2, 2, 5, 2, 2], [1, 1, 1, 2], "YES")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [1, 0, 0, 1], [1, 0, 0, 1], "YES")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [13, 1, 1], [13, 1, 1], "NO")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [2, 2, 2, 2], [2, 1, 1, 1, 2, 1, 1], "YES")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [1, 6], [1, 6], "YES")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [1, 2, 7, 5, 4, 7, 1, 3, 5, 6], [1, 2, 7, 5, 4, 7, 1, 3, 5, 6], "NO")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [4, 9, 11, 10, 13], [4, 9, 11, 10, 13], "NO")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [9, 6, 0, 0, 5, 1, 1, 0, 1], [9, 6, 0, 0, 5, 1, 1, 0, 1], "NO")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [1, 1, 1, 9, 6, 1, 1, 1, 1, 1], [1, 1, 1, 9, 6, 1, 1, 1, 1, 1], "NO")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [1, 0, 1, 0], [1, 0, 1, 0], "YES")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [6], [6], "YES")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [13, 2, 2, 5, 2, 2, 2], [13, 2, 2, 5, 2, 2, 2], "YES")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [5, 5, 2, 7, 2, 7], [5, 5, 2, 7, 2, 7], "NO")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [5, 5, 7, 2, 8, 11, 6, 2, 5], [5, 5, 7, 2, 8, 11, 6, 2, 5], "NO")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [2, 8, 2], [2, 8, 2], "YES")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [1, 1, 2], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [1, 1, -1, 1, 6, 1, 1], [1, 1, -1, 1, 6, 1, 1], "NO")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [3, -1, 2, 6, 2, 3], [3, -1, 2, 6, 2, 3], "YES")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [4, 7, 7, 7, 8, 13, 5, 1, 8, 7], [4, 7, 7, 7, 8, 13, 5, 1, 8, 7], "NO")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [1, 3, 5, 7, 1, 3, 5, 7, 5], [2, 4, 6, 2, 4, 6, 8], "NO")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [1, 1, 0, 1, 0, 1, 0, 1], [1, 1, 0, 1, 0, 1, 0, 1], "NO")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [5, 2, 8, 2, 2], [5, 2, 8, 2, 2], "YES")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [13, 2, 13], [13, 2, 13], "NO")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [1, 1, 1, 1, 2, 9, 6, 1, 1], [1, 1, 1, 1, 2, 9, 6, 1, 1], "NO")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [1, 3, 5, 7, 1, 3, 5, 7], [2, 4, 6, 12, 2, 4, 6, 8], "YES")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [6, 1, 1, 0], [6, 1, 1, 0], "YES")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [2, 2, 5, 2, 2], [2, 2, 5, 2, 2], "YES")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [6, 1, 0, 2, 0], [6, 1, 0, 2, 0], "YES")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [5, 5, 7, 2, 2, 5, 5], [5, 5, 7, 2, 2, 5, 5], "NO")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [4, 6, 8, 8, 2, 8], [4, 6, 8, 8, 2, 8], "YES")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [2, 2, 0, 2, 2, 2, 2], [2, 2, 0, 2, 2, 2, 2], "YES")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [1, 1, 1, 2, 6, 1, 1, 6], [1, 1, 1, 2, 6, 1, 1, 6], "NO")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [9, 6, 6, 1, 1, 2], [9, 6, 6, 1, 1, 2], "YES")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [1, 2, 3, 4, 3, 1], [5, 6, 7, 8], "NO")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [2, 2, 2, 2, 2, 2, 7, 2, 2], [2, 2, 2, 2, 2, 2, 7, 2, 2], "YES")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [0, 1, 6, 0, 1, 0, 0, 0], [0, 1, 6, 0, 1, 0, 0, 0], "YES")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [2, 5, 6, 2, 4, 6, 8], [2, 5, 6, 2, 4, 6, 8], "YES")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [13, 13, 5, 2, 2, 8, 5, 1, 1], [13, 13, 5, 2, 2, 8, 5, 1, 1], "NO")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [1, 3, 7, 1, 3, 5, 7, 1], [1, 3, 7, 1, 3, 5, 7, 1], "NO")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [6, 1, 2, 0, 3], [6, 1, 2, 0, 3], "YES")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [1, 2, 7, 5, 4, 7, 1, 3, 5, 5], [1, 2, 7, 5, 4, 7, 1, 3, 5, 5], "NO")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [-1, 4, 13, 8, 8], [-1, 4, 13, 8, 8], "YES")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [3, 4, 2, 1, 2, 5, 2, 4], [3, 4, 2, 1, 2, 5, 2, 4], "YES")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [9, 6, 1, 0], [9, 6, 1, 0], "YES")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [2, 4, 1, 1, 1, 1], [2, 2, 2, 2, 2], "YES")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [2, 4, 6, 2, 4, 6, 8, 6], [2, 4, 6, 2, 4, 6, 8, 6], "YES")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [9, 6, 1, -1, 0, 1, 2, 6], [9, 6, 1, -1, 0, 1, 2, 6], "YES")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [2, 2, 2, 2, 2, 5, 2], [2, 2, 2, 2, 2, 5, 2], "YES")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [13, 1, 1, 13], [13, 1, 1, 13], "NO")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [3, 3, 10, 2, 2, 6, 2, 2, 6], [3, 3, 10, 2, 2, 6, 2, 2, 6], "YES")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [2, 2, 0, 2], [2, 2, 0, 2], "YES")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [1, 9], [1, 9], "NO")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [13, 2, 2, 2, 2, 2], [13, 2, 2, 2, 2, 2], "YES")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [1, 2], [1, 2], "YES")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [6, 1, 1, 1, 0, 1, 1], [6, 1, 1, 1, 0, 1, 1], "NO")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [3, 2, 1, 1, 1, 1, 0, 1, 2], [3, 2, 1, 1, 1, 1, 0, 1, 2], "NO")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [2, -1, 1, 1, 1, 1], [2, -1, 1, 1, 1, 1], "NO")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [1, 2, 1, 1, 1, 1, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [2, 4, 6, 8, 2, 4, 6, 8, 8], [2, 4, 6, 8, 2, 4, 6, 8, 8], "YES")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [2, 2, 3, 2, 2, 2, 2], [2, 2, 3, 2, 2, 2, 2], "YES")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [4, 7, 7, 5, 10, 7, 7, 7], [4, 7, 7, 5, 10, 7, 7, 7], "NO")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [2, 2, 2, 2, 2, 2, 6], [2, 2, 2, 2, 2, 2, 6], "YES")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [2, 1, 0, 0, 1, 1, 1, 2], [2, 1, 0, 0, 1, 1, 1, 2], "YES")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [1, 1, 0, 0, 1, 1, -1, 1], [1, 1, 0, 0, 1, 1, -1, 1], "NO")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [1, 5, 1, 5, 8, 7, 2, 2, 5, 5], [1, 5, 1, 5, 8, 7, 2, 2, 5, 5], "NO")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [4, 7, 7, 7, 8, 1, 7, 7, 7], [4, 7, 7, 7, 8, 1, 7, 7, 7], "NO")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [2, 4, 8, 6, 8, 8, 2], [2, 4, 8, 6, 8, 8, 2], "YES")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [1, 4, 7, 6, 7, 13, 5, 1, 7, 7, 7], [1, 4, 7, 6, 7, 13, 5, 1, 7, 7, 7], "NO")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [9, 2, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [6, 0, 1, 1, 0, 0], [6, 0, 1, 1, 0, 0], "YES")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [7, 2, 2, 2, 2, 2], [7, 2, 2, 2, 2, 2], "YES")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [2, 4, 6, 9, 9, 3, 1, 2], [2, 4, 6, 9, 9, 3, 1, 2], "YES")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [1, 1, -1, 1, 1, 9, 6, 1, 1], [1, 1, -1, 1, 1, 9, 6, 1, 1], "NO")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [1, 1, 1, 2, 6, 1, 1, 2], [1, 1, 1, 2, 6, 1, 1, 2], "NO")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [4, 7, 7, 8, 13, 4, 5, 1, 7, 7], [4, 7, 7, 8, 13, 4, 5, 1, 7, 7], "NO")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [10, 1, 11, 0, 0, -1, 1, 0], [10, 1, 11, 0, 0, -1, 1, 0], "YES")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [13, 5, 1, 0, 1, 1], [13, 5, 1, 0, 1, 1], "NO")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [6, 1, 1, 1, 0, 0], [6, 1, 1, 1, 0, 0], "YES")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [1, 9, 9, 13], [2, 4, 6, 8], "YES")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [4, 2, 1, 7, 2, 2], [4, 2, 1, 7, 2, 2], "YES")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [2, 4, 6, 8, 2, 4, 6, 8, 8, 6], [2, 4, 6, 8, 2, 4, 6, 8, 8, 6], "YES")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [1, 1, 1, 6, 1], [2, 2, 2, 9, 2, 2], "YES")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [1, 3, 7, 4, 6, 1, 3, 5, 6], [1, 3, 7, 4, 6, 1, 3, 5, 6], "NO")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [2, 2, 2, 2, 2, 3, 2, 2, 2], [1, 1, 1, 2], "YES")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [3, 2, 2, 6, 2, 2, 2], [3, 2, 2, 6, 2, 2, 2], "YES")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [13, 13], [13, 13], "NO")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [3, 4, 2, 2, 4, 3], [3, 4, 2, 2, 4, 3], "YES")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [4, 7, 7, 8, 13, 5, 1, 7, 7, 13, 8], [4, 7, 7, 8, 13, 5, 1, 7, 7, 13, 8], "NO")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [9, 5, 1, 1, 1, 2], [9, 5, 1, 1, 1, 2], "NO")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [2, 1, 1, 1, 0, 1, 0], [2, 1, 1, 1, 0, 1, 0], "NO")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [7, 3, 2, 2, 2, 9, 2, 2], [7, 3, 2, 2, 2, 9, 2, 2], "YES")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [2, 4, 6, 8, 2, 4, 6, 8, 8, 6, 6, 4], [2, 4, 6, 8, 2, 4, 6, 8, 8, 6, 6, 4], "YES")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [8, 12, -1, 1, -1, 2, 5, 2, 2, 8], [8, 12, -1, 1, -1, 2, 5, 2, 2, 8], "YES")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [5, 5, 7, 2, 6, 2, 5], [5, 5, 7, 2, 6, 2, 5], "NO")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [1, 3, 5, 12, 7], [2, 4, 6, 8], "YES")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [13, 1, 1, 1], [13, 1, 1, 1], "NO")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [13, 2, 14, 13], [13, 2, 14, 13], "YES")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [1, 3, 5, 7, 1, 3, 5, 7], [2, 4, 6, 8, 2, 4, 6, 8, 4], "YES")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [9, 6, 1, 1, 2, 0, 1], [9, 6, 1, 1, 2, 0, 1], "NO")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [13, 2, 2, 2, 2, 2, 2], [13, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [0, 1, 1, 6], [0, 1, 1, 6], "YES")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [1, 1, 6, 1, 6, 1, 1], [1, 1, 6, 1, 6, 1, 1], "NO")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [9, 5, 1, 1, 1, 2, 1], [9, 5, 1, 1, 1, 2, 1], "NO")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [4, 11, 2, 2, 2, 2, 2, 2], [4, 11, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [1, 2, 1, 2], [2, 2, 5, 2, 2, 2, 2], "YES")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [2, 4, 6, 8, 2, 3, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7], "NO")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [1, 12, 1, 1, 2], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [1, 2, 1, 2], [1, 2, 1, 2], "YES")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [9, 1, 1, 0], [9, 1, 1, 0], "NO")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [4, 7, 7, 8, 5, 1, 7, 9, 7, 4], [4, 7, 7, 8, 5, 1, 7, 9, 7, 4], "NO")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [9, 6, 1], [9, 6, 1], "NO")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [6, 6, 8, 8, 8], [6, 6, 8, 8, 8], "YES")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [2, 4, 6, 8, 2, 4, 8, 8], [2, 4, 6, 8, 2, 4, 8, 8], "YES")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [7, 2, 2, 7], [7, 2, 2, 7], "YES")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [1, 3], [1, 3], "NO")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [5, 5, 8, 2], [5, 5, 8, 2], "YES")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [2, 1, 2, 1, 1, 0, 1, 0], [2, 1, 2, 1, 1, 0, 1, 0], "YES")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [2, 2, 0, 2, 2], [2, 2, 0, 2, 2], "YES")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [4, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2], [4, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [2, 5, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [2, 2, 2, 2, 2, 2, 2, 2], [0, 1, 1, 2, 2], "YES")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [1, 5, 1, 0, 1], [1, 5, 1, 0, 1], "NO")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [2, 13, 1, 0], [2, 13, 1, 0], "YES")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [5, 6, 7, 8, 8], [5, 6, 7, 8, 8], "YES")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [5, 5, 7, 2, 6, 2, 5, 6], [5, 5, 7, 2, 6, 2, 5, 6], "YES")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [3, 4, 2, 2, 4, 3, 2, 4, 2], [3, 4, 2, 2, 4, 3, 2, 4, 2], "YES")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [0, 1, 6, 0, 1, 0, 0, 0, 1], [0, 1, 6, 0, 1, 0, 0, 0, 1], "YES")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [12, 4, 6, 8, 2, 4, 6, 8, 4], [12, 4, 6, 8, 2, 4, 6, 8, 4], "YES")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [2, 6, 9, 3, 1, 5, 2], [2, 6, 9, 3, 1, 5, 2], "NO")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [8, 6, 1, 4, 5, 7, 1, 9, 6, 7, 5, 7], [8, 6, 1, 4, 5, 7, 1, 9, 6, 7, 5, 7], "NO")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [1, 2, 3, 4, 3], [5, 5, 7, 8, 8], "NO")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [5, 5, 7, 2, 8, 2, 5, 2], [5, 5, 7, 2, 8, 2, 5, 2], "YES")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [2, 4, 6, 6, 3, 9, 3, 1, 6, 4], [2, 4, 6, 6, 3, 9, 3, 1, 6, 4], "YES")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [2, 2, 4], [2, 2, 4], "YES")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [4, 7, 7, 8, 5, 1, 7, 7], [4, 7, 7, 8, 5, 1, 7, 7], "NO")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [6, 1, 3, 1, 2, 0, 1, 1], [6, 1, 3, 1, 2, 0, 1, 1], "NO")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [6, 6, 2, 8, 2, 2], [6, 6, 2, 8, 2, 2], "YES")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [2, 4, 6, 2, 4, 9, 6, 8, 8], [1, 3, 7, 5, 7, 1, 3, 5, 6], "YES")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [13, 5, 2, 5, 2, 8, 5, 1, 1, 5], [13, 5, 2, 5, 2, 8, 5, 1, 1, 5], "NO")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [2, 2, 3, 2, 2, 2, 2, 3], [2, 2, 3, 2, 2, 2, 2, 3], "YES")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [1, 1, 0, 9, 1], [1, 1, 0, 9, 1], "NO")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [14, 5, 2, 5, 2, 8, 5, 1, 1, 7, 5], [14, 5, 2, 5, 2, 8, 5, 1, 1, 7, 5], "NO")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [12, 2, 2, 1, 2, 5, 2, 2], [12, 2, 2, 1, 2, 5, 2, 2], "YES")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [5, 6, 6, 3, 8, 2, 5], [5, 6, 6, 3, 8, 2, 5], "YES")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [2, 13, 8, 8], [2, 13, 8, 8], "YES")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [2, 3, 4], [5, 6, 7, 8], "YES")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [5, 7, 1, 3, 5, 7, 7], [5, 7, 1, 3, 5, 7, 7], "NO")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 2, 2, 1], "YES")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [1, 2, 3, 5, 3, 2], [5, 5, 7, 8, 8], "NO")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [2, 2, 1, 2, 2, 2, 2], [2, 2, 1, 2, 2, 2, 2], "YES")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [1, 1, 1, 7, 1, 6, 1, 1, 1], [1, 1, 1, 7, 1, 6, 1, 1, 1], "NO")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [1, 4, 7, 1, 3, 5, 7, 7], [2, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [9, 6, 1, 1, 0, 2, 9], [9, 6, 1, 1, 0, 2, 9], "NO")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [13, 2, 5, 2, 2], [13, 2, 5, 2, 2], "YES")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [13, 5, 2, 5, 2, 8, 5, 1, 1, 0, 5], [13, 5, 2, 5, 2, 8, 5, 1, 1, 0, 5], "NO")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [5, 6, 6, 2, 11, 8, 2, 8, 2], [5, 6, 6, 2, 11, 8, 2, 8, 2], "YES")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [1, 1, 2, 1], [2, 2, 2, 2, 2, 2], "YES")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [4, 8, 5, 1, 7], [4, 8, 5, 1, 7], "NO")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [2, 2, 1, 2, 2, 1, 2, 4, 2, 2], [2, 2, 1, 2, 2, 1, 2, 4, 2, 2], "YES")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [2, 4, 6, 8, 2, 4, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7, 7], "YES")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [0, 2, 6, 1, 1, 1, 1, 1], [0, 2, 6, 1, 1, 1, 1, 1], "NO")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [5, 1, 5, 2, 8, 2], [5, 1, 5, 2, 8, 2], "YES")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [14, 2, 0, 2, 2, 2, 1], [14, 2, 0, 2, 2, 2, 1], "YES")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [1, 9, 2, 1, 1, 1, 1], [1, 9, 2, 1, 1, 1, 1], "NO")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [1, 1, 9, 4, 7, 7, 13, 5, 1, 7, 7, 7, 1], [1, 1, 9, 4, 7, 7, 13, 5, 1, 7, 7, 7, 1], "NO")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [3, 6, 3, 2, 3, 2, 4, 5, 4], [3, 6, 3, 2, 3, 2, 4, 5, 4], "YES")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [7, 7, 8, 13, 1, 12, 13, 8], [7, 7, 8, 13, 1, 12, 13, 8], "NO")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [2, 2, 2, 2, 2, 1], [1, 1], "NO")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [1, 1, 7, 13, 5, 1, 7, 7, 7, 1], [1, 1, 7, 13, 5, 1, 7, 7, 7, 1], "NO")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [0, 1, 1, 2, 2], [0, 1, 1, 2, 2], "YES")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [9, 2, 4, 8, 2], [9, 2, 4, 8, 2], "YES")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [4, 8, 5, 7, 5], [4, 8, 5, 7, 5], "NO")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [13, 1, 1, 13, 1], [13, 1, 1, 13, 1], "NO")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [1, 8, 2], [1, 8, 2], "YES")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [2, 4, 6, 2, 4, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7, 7], "YES")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [6, 1, 3, 5, 7, 1, 9, 7, 5, 7], [2, 10, 6, 2, 4, 6, -1, 8], "NO")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [3, -1, 2, 2, 6, 2, 7], [3, -1, 2, 2, 6, 2, 7], "YES")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [3, 2, 6, 2], [3, 2, 6, 2], "YES")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [2, 2, 6, 2, 6], [2, 2, 6, 2, 6], "YES")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [1, 4, 7, 7, 8, 13, 12, 1, 7, 7], [1, 4, 7, 7, 8, 13, 12, 1, 7, 7], "NO")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [1, 3, 5, 6, 0, 7, 1, 3, 5, 7, 5, 1], [1, 3, 5, 6, 0, 7, 1, 3, 5, 7, 5, 1], "NO")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [1, 2, 3, 4, 3, 1], [1, 2, 3, 4, 3, 1], "NO")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [2, 4, 6, 2, 4, 6], [1, 3, 5, 7, 1, 3, 5, 7, 7], "YES")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [3, 4, 2, 2, 4, 3, 2, 5], [3, 4, 2, 2, 4, 3, 2, 5], "YES")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [2, 4, 6, 8, 2, 4, 6, 8], [2, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [2, 8, 6, 8], [2, 8, 6, 8], "YES")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [1, 2, 3, 5, 2], [5, 5, 7, 8, 8], "NO")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [1, 12, 1, 1, 2], [2, 2, 2, 2, 1, 2], "YES")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [2, 0, 2, 2, 2, 1], [2, 0, 2, 2, 2, 1], "YES")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [1, 1, 1, 6, 1], [1, 1, 1, 6, 1], "NO")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [1, 2, 1, 1, 1, 1, 2, 1, 1, 1], [1, 2, 1, 1, 1, 1, 2, 1, 1, 1], "NO")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [1, 1, 1, 1, 2, 9, 6, 1, 1, 1], [1, 1, 1, 1, 2, 9, 6, 1, 1, 1], "NO")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [0, 1, 0], [0, 1, 0], "YES")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [3, 2, 0, 5, 0], [3, 2, 0, 5, 0], "YES")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [1, 2, 3, 4, 3, 2], [6, 7, 8], "NO")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [9, 6, 1, -1, 1, 0, 1, 2, 2], [9, 6, 1, -1, 1, 0, 1, 2, 2], "NO")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [1, 3, 4, 2, 1, 3, 5, 7], [1, 3, 4, 2, 1, 3, 5, 7], "NO")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [13, 9, 7, 11, 13], [13, 9, 7, 11, 13], "NO")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [1, 2, 1, 6, 1, 1, 1, 0, 13, 1, 1], [1, 2, 1, 6, 1, 1, 1, 0, 13, 1, 1], "NO")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [2, 2, 2, 2, 2, 6], [2, 2, 2, 2, 2, 6], "YES")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [4, 2, 2, 3, 2, 2, 2, 2, 2, 2], [4, 2, 2, 3, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [5, 6, 7, 8, 7], [5, 6, 7, 8, 7], "NO")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [1, 12, 1, 1, 2], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [2, 4, 6, 8, 2, 4, 6, 8, 8, 8], [2, 4, 6, 8, 2, 4, 6, 8, 8, 8], "YES")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [9, 11, 8], [9, 11, 8], "NO")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [-1, 13, 1, 0, 1, 0], [-1, 13, 1, 0, 1, 0], "NO")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [4, 7, 7, 8, 13, 4, 5, 1, 7, 7, 8], [4, 7, 7, 8, 13, 4, 5, 1, 7, 7, 8], "NO")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [13, 2, 3, 5, 2, 2], [13, 2, 3, 5, 2, 2], "YES")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [2, 1, 6, 8, 2, 3, 6, 8], [1, 3, 5, 7, 1, 3, 5, 7], "NO")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [6, 6, 3, 8, 2, 5, 5], [6, 6, 3, 8, 2, 5, 5], "YES")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [1, 0, 1], [1, 0, 1], "NO")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [5, 6, 2, 8], [5, 6, 2, 8], "YES")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [9, 6, 1, 1, 0, 2, 8], [9, 6, 1, 1, 0, 2, 8], "YES")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [9, 14, 6, 10, 1, 0], [9, 14, 6, 10, 1, 0], "YES")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [2, 4], [2, 4], "YES")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [3, 3, 2, 2, 2, 3], [3, 3, 2, 2, 2, 3], "YES")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [1, 3, 7, 5, 7, 1, 4, 5, 6], [1, 3, 7, 5, 7, 1, 4, 5, 6], "NO")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [1, 1, 1, 1, 1, 1, 1, 1, 0], [1, 1, 1, 1, 1, 1, 1, 1, 0], "NO")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [9, 6, 5, 1, 1, 0, 5], [9, 6, 5, 1, 1, 0, 5], "NO")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [2, 6, 3, 1, 5, 2, 2], [2, 6, 3, 1, 5, 2, 2], "YES")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [4, 7, 8, 5, 6, 1, 7, 1], [4, 7, 8, 5, 6, 1, 7, 1], "NO")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [1, 1, 11, 0, 0, 1, 0, 1], [1, 1, 11, 0, 0, 1, 0, 1], "NO")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [3, 0, 2, 7], [3, 0, 2, 7], "YES")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1], "NO")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [12, 2, 4, 8, 8], [12, 2, 4, 8, 8], "YES")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [1, 9, 13, 13], [2, 4, 6, 6, 8], "YES")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [1, 2, 1, 1, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [1, 0, 0, 1, 13, 1], [1, 0, 0, 1, 13, 1], "NO")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [2, 0, 2, 2, 1], [2, 0, 2, 2, 1], "YES")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [2, 2, 2, 2, 2, 2, 2], [11, 1, 1, 1, 1], "YES")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [2, 2, 3, 1, 2, 11, 2, 2, 2], [2, 2, 3, 1, 2, 11, 2, 2, 2], "YES")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [13, 1, 0, 13], [13, 1, 0, 13], "NO")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [1, 1, 11, 0, 0, 1, 0, 0, 0], [1, 1, 11, 0, 0, 1, 0, 0, 0], "YES")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [6, 6, 2, 8, 2, 2, 6], [6, 6, 2, 8, 2, 2, 6], "YES")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [1, 1, 11, 5, 0, 1, 0, 0, 0], [1, 1, 11, 5, 0, 1, 0, 0, 0], "NO")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [1, 0, 0, 1, 1], [1, 0, 0, 1, 1], "NO")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [3, 2, 2, 4], [3, 2, 2, 4], "YES")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [1], [1], "NO")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [1, 1, 2], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [5, 8, 3, 6, 6, 2, 11, 8, 2, 8], [5, 8, 3, 6, 6, 2, 11, 8, 2, 8], "YES")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [5, 6, 2, 8, 10], [5, 6, 2, 8, 10], "YES")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [1, 0, 12, 1], [1, 0, 12, 1], "YES")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [0, 1, 6, 0, 1, 0, 0], [0, 1, 6, 0, 1, 0, 0], "YES")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [4, 7, 7, 8, 5, 1, 7, 9, 4], [4, 7, 7, 8, 5, 1, 7, 9, 4], "NO")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [8, 6, 1, 4, 5, 7, 1, 9, 6, 7, 7], [8, 6, 1, 4, 5, 7, 1, 9, 6, 7, 7], "NO")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [1, 4, 6, 8, 8], [1, 3, 7, 3], "NO")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [2, 4, 6, 5, 0, 1], [2, 4, 6, 5, 0, 1], "YES")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [9, 1, 5, 2, 2, 2], [9, 1, 5, 2, 2, 2], "YES")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [4, 7, 8, 5, 1, 7, 7], [4, 7, 8, 5, 1, 7, 7], "NO")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [10, 2, 5, 2, 2], [10, 2, 5, 2, 2], "YES")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [2, 2, 2, 2, 2, 3, 2, 2, 2, 2], [2, 2, 2, 2, 2, 3, 2, 2, 2, 2], "YES")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [0, 0, 2, 6, 1, 1, 1, 1], [0, 0, 2, 6, 1, 1, 1, 1], "YES")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [2, 2, 13, 8], [2, 2, 13, 8], "YES")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [5, 8, 3, 6, 6, 2, 11, 3, 2, 8], [5, 8, 3, 6, 6, 2, 11, 3, 2, 8], "YES")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [3, 4, 2, 7, 2, 4, 3, 2, 4], [3, 4, 2, 7, 2, 4, 3, 2, 4], "YES")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [1, 3, 5, 12, 7, 12, 12], [1, 3, 5, 12, 7, 12, 12], "NO")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [3], [5], "NO")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [6], [8], "YES")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [1, 3, 5], [2, 4], "NO")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [1, 3], [2, 4, 6], "YES")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [1, 3, 5], [7, 9, 11], "NO")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [2, 4, 6], [8, 10, 12], "YES")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [1, 3, 5, 7, 9], [2, 4, 6, 8, 10], "YES")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [1, 1, 1], [2, 2, 1, 2], "YES")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [3, 2, 2, 2, 2, 2, 2, 2, 2], [3, 2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [1, 1, 2, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [9, 11, 13], [9, 11, 13], "NO")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 1], "YES")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [3, 11, 13], [3, 11, 13], "NO")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [12, 9, 11, 13], [12, 9, 11, 13], "NO")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [3, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2], [3, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2], "YES")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [2, 2], [2, 2], "YES")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [1, 3, 5, 4, 7], [2, 4, 6, 9, 8], "YES")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [3, 11, 13, 5, 11, 11], [3, 11, 13, 5, 11, 11], "NO")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1], "YES")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 11, 1, 1, 1], "YES")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [9, 11, 2, 13], [9, 11, 2, 13], "NO")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [3, 11, 13, 5, 11, 11, 13], [3, 11, 13, 5, 11, 11, 13], "NO")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [2, 4, 6, 8, 7], [2, 4, 6, 8, 7], "YES")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [3, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2], [3, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2], "YES")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [9, 11, 10, 13, 11], [9, 11, 10, 13, 11], "NO")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [9, 11], [9, 11], "NO")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [9, 10, 2, 11, 13], [9, 10, 2, 11, 13], "NO")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [1, 1, 1, 1, 1], [2, 2, 2, 1, 2], "NO")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [1, 1, 1, 11, 1, 1, 1], [1, 1, 1, 11, 1, 1, 1], "NO")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [10, 2, 7, 13, 13], [10, 2, 7, 13, 13], "NO")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [5, 2, 8, 1], [5, 2, 8, 1], "YES")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [1, 5, 7, 1, 3, 5, 7, 3], [2, 4, 6, 8, 2, 4, 6, 8], "YES")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [1, 1, 1], [1, 1, 1], "NO")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [2, 2, 2, 2, 2, 2], [1, 1, 1, 11, 1, 1, 1], "YES")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [5, 2, 8, 0], [5, 2, 8, 0], "YES")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [11, 11], [11, 11], "NO")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [2, 3, 2], [2, 3, 2], "YES")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [2, 4, 7, 8, 7, 7], [2, 4, 7, 8, 7, 7], "YES")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [12, 9, 11, 10, 13, 9], [12, 9, 11, 10, 13, 9], "NO")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [2, 2, 11, 2, 2, 3, 2], [1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [9, 6, 0, 0], [9, 6, 0, 0], "YES")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [9, 10, 2, 11], [9, 10, 2, 11], "YES")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [9, 10, 5, 2, 11], [9, 10, 5, 2, 11], "NO")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [1, 5, 7, 1, 3, 5, 7, 3, 5], [2, 4, 6, 8, 2, 4, 6, 8], "NO")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [1, 1, 1, 1, 1], [2, 2, 1, 2, 1, 2], "NO")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [5, 2, 8, 4, 1], [5, 2, 8, 4, 1], "YES")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [1, 5, 7, 1, 3, 6, 7, 3, 5], [1, 5, 7, 1, 3, 6, 7, 3, 5], "NO")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [9, 0, 10, 2, 11], [9, 0, 10, 2, 11], "YES")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [2, 8, 0], [2, 8, 0], "YES")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [1, 8, 3, 4], [5, 6, 7, 8], "YES")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [3, 13, 5, 11, 11, 13], [3, 13, 5, 11, 11, 13], "NO")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [3, 2, 2, 2, 2, 2, 2, 2, 2, 2], [3, 2, 2, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [9, 11, 10, 9, 11, 13], [9, 11, 10, 9, 11, 13], "NO")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [3, 11, 13, 11, 5, 11, 11], [3, 11, 13, 11, 5, 11, 11], "NO")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [5, 8, 4, 1], [5, 8, 4, 1], "YES")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [1, 1, 1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [3, 11, 13, 11, 5, 10, 11], [3, 11, 13, 11, 5, 10, 11], "NO")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [9, 6, 11, 13, 10], [9, 6, 11, 13, 10], "NO")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [1, 1, 1, 2, 1], [2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [10, 2], [10, 2], "YES")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [3, 4, 13, 11, 5, 10, 11], [3, 4, 13, 11, 5, 10, 11], "NO")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [8, 11, 10, 10, 11, 13], [8, 11, 10, 10, 11, 13], "YES")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [1, 1, 1, 1, 1, 1, 1, 1, 11], [1, 1, 1, 1, 1, 1, 1, 1, 11], "NO")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [9, 2, 11, 13], [9, 2, 11, 13], "NO")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [9, 10, 2, 11, 10], [9, 10, 2, 11, 10], "YES")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [1, 1, 1, 11, 11, 1, 1, 1], [1, 1, 1, 11, 11, 1, 1, 1], "NO")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [8, 9, 11, 2, 13, 11], [8, 9, 11, 2, 13, 11], "NO")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [1, 5, 7, 1], [1, 5, 7, 1], "NO")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [5, 2, 8, 1, 5], [5, 2, 8, 1, 5], "NO")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [9, 6, 11, 13, 10, 9], [9, 6, 11, 13, 10, 9], "NO")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [9, 11, 13, 9], [9, 11, 13, 9], "NO")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [1, 5, 7, 1, 3, 5, 7, 3, 7, 3], [1, 5, 7, 1, 3, 5, 7, 3, 7, 3], "NO")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [1, 5, 7], [1, 5, 7], "NO")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [5, 6, 7, 8], [5, 6, 7, 8], "YES")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [3, 12, 11], [3, 12, 11], "NO")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [1, 5, 7, 1, 3, 6, 7, 5], [1, 5, 7, 1, 3, 6, 7, 5], "NO")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [9, 11, 2, 14], [9, 11, 2, 14], "YES")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [3, 12, 11, 12, 12], [3, 12, 11, 12, 12], "YES")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [9, 0, 10, 5, 2, 11], [9, 0, 10, 5, 2, 11], "YES")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [9], [9], "NO")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [1, 5, 7, 1, 3, 10, 6, 7, 3, 5], [1, 5, 7, 1, 3, 10, 6, 7, 3, 5], "NO")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [1, 1, 0, 1, 1, 1, 1, 1, 1], [1, 1, 0, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [10, 9, 10, 2, 11, 10], [10, 9, 10, 2, 11, 10], "YES")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [2, 2, 2, 2, 2], [1, 1, 8, 11, 1, 1, 1], "YES")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [3, 2, 2, 2, 2, 2, 2, 2, 6, 2], [3, 2, 2, 2, 2, 2, 2, 2, 6, 2], "YES")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [2, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 11, 1, 1, 1], "YES")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [1, 5, 7, 1, 3, 5, 7, 3, 2, 7, 3], [1, 5, 7, 1, 3, 5, 7, 3, 2, 7, 3], "NO")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [3, 11, 13, 11, 5, 10, 11, 13], [3, 11, 13, 11, 5, 10, 11, 13], "NO")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [2, 2, 5, 2, 2, 2, 2, 2, 2], [2, 2, 5, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [11, 3, 12], [11, 3, 12], "NO")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [8, 10, 11, 13], [8, 10, 11, 13], "YES")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [2, 2, 2, 2, 2], [1, 12, 8, 11, 1, 1, 1], "YES")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [1, 1, 1, 1], [2, 2, 2], "NO")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [9, 11, 11, 13, 13], [9, 11, 11, 13, 13], "NO")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [5, 2, 8, 1, 8, 8], [5, 2, 8, 1, 8, 8], "YES")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [5, 2, 8, 1, 8, 8, 2], [5, 2, 8, 1, 8, 8, 2], "YES")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [1, 1, 11, 11, 1, 1, 1], [1, 1, 11, 11, 1, 1, 1], "NO")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [2, 8], [2, 8], "YES")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [2, 6, 8, 2, 10, 4, 6, 8], [2, 6, 8, 2, 10, 4, 6, 8], "YES")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [3, 11, 13, 5, 11, 13], [3, 11, 13, 5, 11, 13], "NO")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [3, 11, 13, 5, 11, 11, 11], [3, 11, 13, 5, 11, 11, 11], "NO")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [11, 13, 9], [11, 13, 9], "NO")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [9, 6, 11, 13, 1, 9], [9, 6, 11, 13, 1, 9], "NO")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [2, 8, 0, 8], [2, 8, 0, 8], "YES")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [9, 9, 11, 10, 13, 11], [9, 9, 11, 10, 13, 11], "NO")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [1, 7, 1], [1, 7, 1], "NO")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [1, 12, 13, 8, 11, 1, 1, 1, 1], [1, 12, 13, 8, 11, 1, 1, 1, 1], "NO")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [1, 5, 7, 1, 3, 2, 5, 7, 3, 2, 7, 3], [1, 5, 7, 1, 3, 2, 5, 7, 3, 2, 7, 3], "NO")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [11, 9], [11, 9], "NO")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [5, 2, 1, 5, 1], [5, 2, 1, 5, 1], "NO")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [9, 0, 10, 10, 11], [9, 0, 10, 10, 11], "YES")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [1, 5, 7, 1, 3, 2, 5, 7, 3, 2, 7, 7, 3, 7], [1, 5, 7, 1, 3, 2, 5, 7, 3, 2, 7, 7, 3, 7], "NO")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [8, 2, 8, 1, 5], [8, 2, 8, 1, 5], "YES")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [8, 10, 10, 13, 10], [8, 10, 10, 13, 10], "YES")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [10, 9], [10, 9], "YES")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [7, 2, 11, 13], [7, 2, 11, 13], "NO")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [12, 9, 11, 13, 10, 13, 13, 9], [12, 9, 11, 13, 10, 13, 13, 9], "NO")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [2, 2, 2, 2, 2, 2, 2], [0, 1, 1, 1, 1, 1], "YES")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [8, 2, 8, 1, 5, 8], [8, 2, 8, 1, 5, 8], "YES")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [2, 2, 4, 6, 8], [2, 2, 4, 6, 8], "YES")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [1, 1, 2, 1, 1, 7, 1], [2, 2, 2, 2, 2, 3, 2], "YES")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [10, 9, 6, 10, 13, 1, 9], [10, 9, 6, 10, 13, 1, 9], "NO")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [9, 0, 0], [9, 0, 0], "YES")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [13, 9, 11, 13], [13, 9, 11, 13], "NO")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [1, 5], [1, 5], "NO")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [1, 0, 1, 1, 1, 1, 1, 1], [1, 0, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [3, 4, 4, 13, 11, 5, 10, 11], [3, 4, 4, 13, 11, 5, 10, 11], "NO")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [1, 1, 1, 11, 2, 1, 1, 1], [1, 1, 1, 11, 2, 1, 1, 1], "NO")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [1, 1, 1, 1, 1, 1, 1, 1], [2, 2, 2, 2, 2, 2, 2], "NO")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [3, 2, 2, 2, 2, 2, 2, 2, 3, 2], [3, 2, 2, 2, 2, 2, 2, 2, 3, 2], "YES")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [2, 6, 8, 2, 10, 6], [2, 6, 8, 2, 10, 6], "YES")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [1, 5, 7, 1, 3, 7, 7], [1, 5, 7, 1, 3, 7, 7], "NO")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [9, 11, 8, 2, 13], [9, 11, 8, 2, 13], "NO")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [7, 5, 2, 8, 1, 8, 8], [7, 5, 2, 8, 1, 8, 8], "YES")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [3, 7, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2], [3, 7, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2], "YES")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [2, 2, 4, 7, 9], [2, 2, 4, 7, 9], "YES")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [2, 2, 2, 2, 2, 2, 3, 2], [1, 1, 1, 1, 1, 1], "NO")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [2, 10, 9, 12, 10, 1, 9], [2, 10, 9, 12, 10, 1, 9], "YES")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [2, 2, 5, 2, 2, 11, 3, 2, 2, 2], [2, 2, 5, 2, 2, 11, 3, 2, 2, 2], "YES")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [3, 13, 7, 11, 11, 13], [3, 13, 7, 11, 11, 13], "NO")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [2, 2, 2, 8, 2], [1, 1, 1, 1, 1, 1, 1], "YES")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [9, 9, 11, 13], [9, 9, 11, 13], "NO")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [5, 2, 0, 8, 1], [5, 2, 0, 8, 1], "YES")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [1, 1, 0, 1, 1, 1, 1, 1], [1, 1, 0, 1, 1, 1, 1, 1], "NO")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [2, 8, 6, 8, 2, 4, 6, 8, 8, 2], [2, 8, 6, 8, 2, 4, 6, 8, 8, 2], "YES")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [10, 2, 2], [10, 2, 2], "YES")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [3, 4, 13, 11, 5, 10, 11, 5], [3, 4, 13, 11, 5, 10, 11, 5], "NO")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [3, 4, 13, 5, 10, 11], [3, 4, 13, 5, 10, 11], "NO")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1, 1, 1, 1], "YES")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [3, 13, 11, 5, 10, 11], [3, 13, 11, 5, 10, 11], "NO")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [8, 8, 1, 5, 5], [8, 8, 1, 5, 5], "NO")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [9, 2, 11, 11, 1, 13], [9, 2, 11, 11, 1, 13], "NO")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [2, 3, 7, 8, 7, 7, 7], [2, 3, 7, 8, 7, 7, 7], "NO")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [9, 11, 11, 1, 13, 13], [9, 11, 11, 1, 13, 13], "NO")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [1, 5, 7, 1, 3, 10, 12, 7, 3, 5], [1, 5, 7, 1, 3, 10, 12, 7, 3, 5], "NO")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [10, 11, 13], [10, 11, 13], "NO")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [2, 2, 2, 2, 2, 2, 2, 2], [1, 1, 1], "YES")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [2, 2, 11, 4, 2, 2, 3, 2], [1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [3, 2, 2, 2, 2, 4, 2, 2, 2, 2], [3, 2, 2, 2, 2, 4, 2, 2, 2, 2], "YES")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [3, 11, 13, 5, 13], [3, 11, 13, 5, 13], "NO")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [2, 2, 2, 5, 2], [2, 2, 2, 5, 2], "YES")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [10, 9, 6, 10, 13, 9], [10, 9, 6, 10, 13, 9], "YES")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [2, 3, 7, 8, 6, 7, 7, 2], [2, 3, 7, 8, 6, 7, 7, 2], "YES")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2], [3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2], "YES")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [1, 5, 7, 1, 3, 6, 7], [1, 5, 7, 1, 3, 6, 7], "NO")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [0, 1, 1, 1, 1], [2, 2, 1, 2, 1, 2], "YES")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [1, 1, 2, 1, 1, 1, 1], [1, 1, 2, 1, 1, 1, 1], "NO")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [9, 10, 5, 11], [9, 10, 5, 11], "NO")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [12, 9, 11, 13, 10, 10, 13, 9, 12], [12, 9, 11, 13, 10, 10, 13, 9, 12], "NO")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [1, 1, 1, 1], [1, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [5, 2, 8, 1, 8, 2], [5, 2, 8, 1, 8, 2], "YES")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [3, 4, 14, 13, 11, 5, 10, 11], [3, 4, 14, 13, 11, 5, 10, 11], "NO")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [10, 1, 11, 10], [10, 1, 11, 10], "YES")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [11, 13, 4, 9], [11, 13, 4, 9], "NO")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [10, 13], [10, 13], "YES")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [5, 2, 8, 1, 8, 7, 2], [5, 2, 8, 1, 8, 7, 2], "YES")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [1, 2, 1, 1, 7, 1], [2, 2, 2, 2, 2, 3, 2, 2], "YES")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [2, 3, 7, 8, 6, 1, 7, 2], [2, 3, 7, 8, 6, 1, 7, 2], "YES")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [9, 6, 0, 0, 0], [9, 6, 0, 0, 0], "YES")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [5, 2, 2, 4, 7, 9, 2], [5, 2, 2, 4, 7, 9, 2], "YES")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [3, 2, 2, 2, 2, 2, 2, 3, 2, 2, 3], [3, 2, 2, 2, 2, 2, 2, 3, 2, 2, 3], "YES")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [1, 1, 2, 1, 1, 1, 1, 1, 2], [1, 1, 2, 1, 1, 1, 1, 1, 2], "NO")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [9, 11, 11], [9, 11, 11], "NO")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [0, 9, 11, 9], [0, 9, 11, 9], "NO")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [10, 1], [10, 1], "YES")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [2, 2, 2, 9, 2, 14], [2, 2, 2, 9, 2, 14], "YES")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [9, 1, 1, 9], [9, 1, 1, 9], "NO")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [5, 2, 8, -1], [5, 2, 8, -1], "YES")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [10, 9, 2, 11, 9], [10, 9, 2, 11, 9], "NO")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [2, 2, 2, 2, 2, 3, 2], [2, 2, 2, 2, 2, 3, 2], "YES")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [13, 5, 11, 11, 1], [13, 5, 11, 11, 1], "NO")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [2, 2, 2, 2, 1, 3, 2], [2, 2, 2, 2, 1, 3, 2], "YES")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [8, 10, 10, 13, 10, 10], [8, 10, 10, 13, 10, 10], "YES")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [-1, 5, 7, 1, 3, 10, 6, 7, 3, 5, 10], [-1, 5, 7, 1, 3, 10, 6, 7, 3, 5, 10], "NO")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [2, 2, 2, -1, 0, 2, 1, 3, 2, -1, 1], [2, 2, 2, -1, 0, 2, 1, 3, 2, -1, 1], "YES")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [1, 1, 1, 2, 1], [1, 1, 1, 2, 1], "NO")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [2, 2, 2, -1, 0, 2, 1, 3, 2, -1, 1, -1, 2, 2], [2, 2, 2, -1, 0, 2, 1, 3, 2, -1, 1, -1, 2, 2], "YES")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [2, 2, 11, 2, 2, 2, 2], [2, 2, 11, 2, 2, 2, 2], "YES")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [2, 2, 2, 5, 2, 2], [2, 2, 2, 5, 2, 2], "YES")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [1, 5, 7, 1, 3, 10, 6, 7, 3, 5, 7], [1, 5, 7, 1, 3, 10, 6, 7, 3, 5, 7], "NO")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [8, 9, 11, 13, 13, 11], [8, 9, 11, 13, 13, 11], "NO")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [1, 2, 7], [1, 2, 7], "NO")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [10, 13, 13], [10, 13, 13], "NO")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [5, 2, 8, 4, 8, 7, 2], [5, 2, 8, 4, 8, 7, 2], "YES")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [1, 1, 1, 1], [2, 2], "NO")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [9, 10, 5, 11, 10, 10], [9, 10, 5, 11, 10, 10], "YES")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [8, 2, 8, 5, 8, 1, 8], [8, 2, 8, 5, 8, 1, 8], "YES")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [3, 2, 2, 3, 2, 2, 2, 2, 3, 2, 2, 6, 6, 2], [3, 2, 2, 3, 2, 2, 2, 2, 3, 2, 2, 6, 6, 2], "YES")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [2, 0, 8, 1, 2], [2, 0, 8, 1, 2], "YES")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [9, 12, 11], [9, 12, 11], "NO")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [-1, 10, 9], [-1, 10, 9], "NO")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [2, 2, 2, 9, 0, 2, 14], [2, 2, 2, 9, 0, 2, 14], "YES")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [3, 12, 11, 12, 12, 12], [3, 12, 11, 12, 12, 12], "YES")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [1, 5, 7, 1, 3, 6, 7, 7], [1, 5, 7, 1, 3, 6, 7, 7], "NO")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [9, 8, 11, 13], [9, 8, 11, 13], "NO")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [3, 2, 2, 14, 2, 2, 2, 2, 2, 3, 2, 2], [3, 2, 2, 14, 2, 2, 2, 2, 2, 3, 2, 2], "YES")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [2, 2, 11, 3, 2, 2, 2, 2, 2, 2], [2, 2, 11, 3, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [9, 10, 1, 11, 10, 10], [9, 10, 1, 11, 10, 10], "YES")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [1, 1, 2, 1, 7, 1], [1, 1, 2, 1, 7, 1], "NO")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [3, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2, 2], [3, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2, 2], "YES")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [10, 5, 11], [10, 5, 11], "NO")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [5, 5, 6, 7, 8], [5, 5, 6, 7, 8], "NO")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [2, 6, 8, 2, 10, 4, 6], [2, 6, 8, 2, 10, 4, 6], "YES")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [1, 1, 2, 1], [1, 1, 2, 1], "NO")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [2, 2, 5, 2, 2, 2, 2, 1, 2], [2, 2, 5, 2, 2, 2, 2, 1, 2], "YES")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [3, 3, 6, 13, 7, 11, 11, 6, 11], [3, 3, 6, 13, 7, 11, 11, 6, 11], "NO")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [11, 0, 3, 12], [11, 0, 3, 12], "YES")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [3, 4, 13, 8, 5, 11, 5], [3, 4, 13, 8, 5, 11, 5], "NO")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [9, 0, 10, 1, 11], [9, 0, 10, 1, 11], "NO")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [2, 2, 2, 2, 9, 2, 2, 2], [2, 2, 2, 2, 9, 2, 2, 2], "YES")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [9, 11, 11, 1, 13, 1], [9, 11, 11, 1, 13, 1], "NO")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [2, 2, 2, 1, -1, 0, 2, 1, 3, 2, -1, 1], [2, 2, 2, 1, -1, 0, 2, 1, 3, 2, -1, 1], "YES")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [3, 2, 0, 2, 2, 2, 2, 2, 6, 2, 2], [3, 2, 0, 2, 2, 2, 2, 2, 6, 2, 2], "YES")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [1, 5, 5, 8, 1], [2, 4, 6, 8], "YES")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [3, 13, 7, 11, 7, 11, 13], [3, 13, 7, 11, 7, 11, 13], "NO")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [5, 2, 0, 8], [5, 2, 0, 8], "YES")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [7, 5, 2, 8, 1, 8, 7, 2], [7, 5, 2, 8, 1, 8, 7, 2], "YES")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [8, 10, 11, 13, 8], [8, 10, 11, 13, 8], "YES")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [9, 2, 10, 13, 9], [9, 2, 10, 13, 9], "NO")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [14, 1, 3, 1], [14, 1, 3, 1], "NO")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [9, 1, 1, 2], [9, 1, 1, 2], "NO")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [9, 5, 11, 5], [9, 5, 11, 5], "NO")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [2, 2, 2, 1, -1, 4, 2, 1, 3, 2, -1, 1], [2, 2, 2, 1, -1, 4, 2, 1, 3, 2, -1, 1], "YES")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [1, 1, 1, 1], [0, 1, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [-1, 4, 6, 8, 7], [-1, 4, 6, 8, 7], "YES")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [0, 1, 1, 9, 1, 1], [0, 1, 1, 9, 1, 1], "NO")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [9, 6, 11, 13, 10, 10, 6], [9, 6, 11, 13, 10, 10, 6], "YES")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [8, 2, 6, 1, 5, 8], [8, 2, 6, 1, 5, 8], "YES")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [11, 13, 5, 11, 13], [11, 13, 5, 11, 13], "NO")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [1, 7, 1, 3, 1, 6, 7, 3, 3, 5, 7], [1, 7, 1, 3, 1, 6, 7, 3, 3, 5, 7], "NO")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [3, 4, 13, 11, 5, 10, 11, 11], [3, 4, 13, 11, 5, 10, 11, 11], "NO")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [11, 0, 3, 0], [11, 0, 3, 0], "YES")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [13, 9, 4, 13], [13, 9, 4, 13], "NO")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [9, 2, 13], [9, 2, 13], "NO")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [3, 3, 6, 5, 13, 7, 11, 11, 6, 4], [3, 3, 6, 5, 13, 7, 11, 11, 6, 4], "NO")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [8, 11, 10, 10, 11, 13, 8], [8, 11, 10, 10, 11, 13, 8], "YES")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [5, 1, 3, 5, 7, 3, 2, 7, 3, 2], [5, 1, 3, 5, 7, 3, 2, 7, 3, 2], "NO")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [2, 2, 3, 2, 2, -1, 2, 2, 2], [2, 2, 3, 2, 2, -1, 2, 2, 2], "YES")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [4, 3, 3], [4, 3, 3], "NO")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [2, 2, 2, 2, 2, 9, 2], [2, 2, 2, 2, 2, 9, 2], "YES")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [3, 12, 4, 4, 13, 11, 5, 10, 11], [3, 12, 4, 4, 13, 11, 5, 10, 11], "NO")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [13, 9, 13], [13, 9, 13], "NO")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [11, 10, 2], [11, 10, 2], "YES")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [-1, 2, 11, 13], [-1, 2, 11, 13], "NO")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [2, 4, 6, 7, 2, 4, 6, 8], [2, 4, 6, 7, 2, 4, 6, 8], "YES")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [9, 11, 10, 10, 9, 11, 13], [9, 11, 10, 10, 9, 11, 13], "NO")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [1, 1, 11, 12, 4, 1, 1], [1, 1, 11, 12, 4, 1, 1], "NO")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [11], [11], "NO")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [9, 6, 11, 13, 7, 10, 9], [9, 6, 11, 13, 7, 10, 9], "NO")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [2, 2, 5, 1, 2, 2, 2, 2, 2], [2, 2, 5, 1, 2, 2, 2, 2, 2], "YES")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [3, 2, 0, 2, 2, 6, 2, 2, 6, 2], [3, 2, 0, 2, 2, 6, 2, 2, 6, 2], "YES")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [5, 14, 4, 1], [5, 14, 4, 1], "YES")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [1, 1, 1, 1, 1, 1, 1], [2, 2, 5, 2, 2, 2, 2, 2], "YES")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [8, 1, 5, 1], [8, 1, 5, 1], "NO")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [3, 2, 5, 2, 2, 2, 2, 2, 2], [3, 2, 5, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [7, 0, 10, 5, 2, 11], [7, 0, 10, 5, 2, 11], "YES")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [1, 5, 1, 3, 10, 6, 9, 7, 3, 5], [1, 5, 1, 3, 10, 6, 9, 7, 3, 5], "NO")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [2, 2, 11, 4, 2, 2, 3, 2, 4], [2, 2, 11, 4, 2, 2, 3, 2, 4], "YES")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [9, 11, 13, 11], [9, 11, 13, 11], "NO")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [9, 0, 10, 11], [9, 0, 10, 11], "YES")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [1, 5, 1, 3, 10, 6, 9, 7, 9, 3, 5], [1, 5, 1, 3, 10, 6, 9, 7, 9, 3, 5], "NO")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [2, 2, 2, 2, 2, 2, 2], [1, 1, 1, 1, 1], "YES")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [9, 6, 11, 13, 7, 13, 10, 9], [9, 6, 11, 13, 7, 13, 10, 9], "NO")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [5, 2, 8, 0, 8, 1, 0], [5, 2, 8, 0, 8, 1, 0], "YES")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [11, 13, 14, 9, 9], [11, 13, 14, 9, 9], "NO")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [10, 11, 13, 11], [10, 11, 13, 11], "NO")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [11, 4, 6, 10, 11], [11, 4, 6, 10, 11], "YES")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [1, 2, 1, 1, 7, 1], [1, 2, 1, 1, 7, 1], "NO")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [2, 2, 2, -1, 2, 1, 3, 2, -1, 1], [2, 2, 2, -1, 2, 1, 3, 2, -1, 1], "YES")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [2, 3, 7, 8, 6, 7, 13, 7, 2], [2, 3, 7, 8, 6, 7, 13, 7, 2], "NO")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [9, 6, 0, 4, 0, 9], [9, 6, 0, 4, 0, 9], "YES")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [2, 6, 8, 2, 10, 6, 2], [2, 6, 8, 2, 10, 6, 2], "YES")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [1, 5, 7, 6, 1, 3, 10, 6, 1, 3, 5], [1, 5, 7, 6, 1, 3, 10, 6, 1, 3, 5], "NO")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [8, 10, 11, 13, 8, 13], [8, 10, 11, 13, 8, 13], "YES")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [2, 1, 2, 2, 9, 2], [2, 1, 2, 2, 9, 2], "YES")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [9, 11, 9, 2, 13], [9, 11, 9, 2, 13], "NO")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [5, 13, 14, 9, 14, 9], [5, 13, 14, 9, 14, 9], "NO")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [1, 9, 11, 12, 9], [2, 4, 6, 8], "YES")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [7, 10, 5, 2, 11], [7, 10, 5, 2, 11], "NO")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [2, 6, 8, 2, 10, 3, 6, 8], [2, 6, 8, 2, 10, 3, 6, 8], "YES")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [9, 5, 11], [9, 5, 11], "NO")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [3, 14, 5, 11, 11, 13], [3, 14, 5, 11, 11, 13], "NO")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [1, 5, 1, 3, 10, 6, 9, 4, 7, 3, 5], [1, 5, 1, 3, 10, 6, 9, 4, 7, 3, 5], "NO")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [5, 1, 8, 1, 8, 7, 2], [5, 1, 8, 1, 8, 7, 2], "NO")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [11, 8, 2, 13], [11, 8, 2, 13], "YES")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [10, 9, 2, 3, 11, 9], [10, 9, 2, 3, 11, 9], "NO")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [3, 4, 13, 8, 5, 11, 5, 3], [3, 4, 13, 8, 5, 11, 5, 3], "NO")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [2, 2, 1, 2, 1, 2], [2, 2, 1, 2, 1, 2], "YES")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [1, 1, 2, 1, 1], [1, 1, 2, 1, 1], "NO")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [3, 4, 13, 11, 5, 11, 5], [3, 4, 13, 11, 5, 11, 5], "NO")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [9, 11, 0, 0, 0], [9, 11, 0, 0, 0], "YES")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [11, 3], [11, 3], "NO")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [14, 2, 3, 1, 2], [14, 2, 3, 1, 2], "YES")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [1, 1, 2, 1, 1, 1], [1, 1, 2, 1, 1, 1], "NO")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [1, 5, 6, 1, 4, 5, 7, 3, 5, 1, 1], [1, 5, 6, 1, 4, 5, 7, 3, 5, 1, 1], "NO")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [3, 2, 2, 2, 2, 2, 2, 8, 2, 3, 2], [3, 2, 2, 2, 2, 2, 2, 8, 2, 3, 2], "YES")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [2, 2, 2, 1, -1, 0, 2, 1, 3, 2, -1, 8, 1], [2, 2, 2, 1, -1, 0, 2, 1, 3, 2, -1, 8, 1], "YES")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [2, 2, 2, 2], [1, 1, 0, 1, 1], "YES")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [8, 10, 11, 0, 13, 8], [8, 10, 11, 0, 13, 8], "YES")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [3, 11, 13, 5, 11, 11, 13, 13], [3, 11, 13, 5, 11, 11, 13, 13], "NO")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [-1, 1, 5, 7, 1, 3, 10, 6, 7, 3, 5, 10, 10], [-1, 1, 5, 7, 1, 3, 10, 6, 7, 3, 5, 10, 10], "NO")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [11, 13, 5, 11, 13, 11], [11, 13, 5, 11, 13, 11], "NO")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [9, 1, 1, 1, 11, 2, 1, 1, 11], [9, 1, 1, 1, 11, 2, 1, 1, 11], "NO")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [1, 1, 2, 1, 2], [1, 1, 2, 1, 2], "NO")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [0, 1, 9, 1, 1], [0, 1, 9, 1, 1], "NO")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [1, 1, 4, 1, 1, 1, 1, 1, 1, 1], [1, 1, 4, 1, 1, 1, 1, 1, 1, 1], "NO")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [10, 2, 11, 10, 11], [10, 2, 11, 10, 11], "YES")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [9, 4, 11, 5, 9], [9, 4, 11, 5, 9], "NO")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [3, 0, 11, 13, 12, 5, 11, 11, 13, 13], [3, 0, 11, 13, 12, 5, 11, 11, 13, 13], "NO")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [2, 8, 2, 10, 3, 6, 8, 7], [2, 8, 2, 10, 3, 6, 8, 7], "YES")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [14, 3, 12, 11, 12, 12, 12, 12], [14, 3, 12, 11, 12, 12, 12, 12], "YES")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [12, 9, 11, 10, 9, 12], [12, 9, 11, 10, 9, 12], "YES")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [4, 9, 11, 0, 0, 0], [4, 9, 11, 0, 0, 0], "YES")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [8, 0, 8], [8, 0, 8], "YES")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [2, 2, 5, 2, 2, 2, 2, 3, 1, 2], [2, 2, 5, 2, 2, 2, 2, 3, 1, 2], "YES")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [9, 5, 11, 5, 5], [9, 5, 11, 5, 5], "NO")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [10, 11, 13, 14, 10, 9], [10, 11, 13, 14, 10, 9], "YES")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [8, 9, 11, 2, 11], [8, 9, 11, 2, 11], "NO")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [1, 1, 1, 1, 7], [2, 2, 1, 2, 1, 2], "NO")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [1, 2, 1, 7, 1], [1, 2, 1, 7, 1], "NO")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [9, 1, 11, 11, 1, 13], [9, 1, 11, 11, 1, 13], "NO")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [3, 2, 2, 2, 2, 2, 8, 2, 3, 2], [3, 2, 2, 2, 2, 2, 8, 2, 3, 2], "YES")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [3, 13, 7, 11, 12, 13], [3, 13, 7, 11, 12, 13], "NO")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [5, 2, 8, 0, 0], [5, 2, 8, 0, 0], "YES")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [2, 4, 13, 6], [2, 4, 13, 6], "YES")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [2, 3, 7, 8, 6, 7, 7, 2, 8], [2, 3, 7, 8, 6, 7, 7, 2, 8], "YES")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [9, 14, 11, 13, 9], [9, 14, 11, 13, 9], "NO")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [9, 11, 13, 2], [9, 11, 13, 2], "NO")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [8, 14, 11, 13, 9], [8, 14, 11, 13, 9], "NO")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [1, 5, 5], [1, 5, 5], "NO")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [2, 2, -1, 5, 2, 2, 2, 2, 2, 2, 2], [2, 2, -1, 5, 2, 2, 2, 2, 2, 2, 2], "YES")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [2, 2, 11, 2, 2, 2, 1, 2], [2, 2, 11, 2, 2, 2, 1, 2], "YES")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [2, 8, 0, 8, 8], [2, 8, 0, 8, 8], "YES")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [3, 12, 13], [3, 12, 13], "NO")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [2, 2, 2, 2, 13, 2], [2, 2, 2, 2, 13, 2], "YES")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [13, 11, 13, 13], [13, 11, 13, 13], "NO")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [9, 10, 5, 12, 11, 10, 10, 10], [9, 10, 5, 12, 11, 10, 10, 10], "YES")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [14, 2, 3, 1], [14, 2, 3, 1], "YES")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [2, 8, 2, 10, 3, 6, 8, 7, 7], [2, 8, 2, 10, 3, 6, 8, 7, 7], "YES")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [3, 2, 2, 2, 2, 2, 2, 3, 2, 2], [3, 2, 2, 2, 2, 2, 2, 3, 2, 2], "YES")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [3, 2, 2, 2, 2, 1, 3, 2], [3, 2, 2, 2, 2, 1, 3, 2], "YES")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [2, 2, 9, 0, 2, -1, 14], [2, 2, 9, 0, 2, -1, 14], "YES")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [3, 4, 13, 3, 6, 10, 5, 11, 5, 3], [3, 4, 13, 3, 6, 10, 5, 11, 5, 3], "NO")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [5, 2, 0, 1, 5, 1], [5, 2, 0, 1, 5, 1], "NO")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [-1, 5, 2, 8, 1, 5], [-1, 5, 2, 8, 1, 5], "NO")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [12, 9, 11, 10, 4, 9, 12], [12, 9, 11, 10, 4, 9, 12], "YES")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [1, 7, 1, 3, 1, 6, 7, 3, 3, 5, 7, 7], [1, 7, 1, 3, 1, 6, 7, 3, 3, 5, 7, 7], "NO")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [9, 12, 11, 12, 11, 9], [9, 12, 11, 12, 11, 9], "NO")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [10, 11, 1], [10, 11, 1], "NO")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [1, 1, 1, 1, 2, 1], [1, 1, 1, 1, 2, 1], "NO")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [3, 13, 7, 11, 12, 13, 11], [3, 13, 7, 11, 12, 13, 11], "NO")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [-1, 4, 6, 8, 8, 7], [-1, 4, 6, 8, 8, 7], "YES")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [3, 0, 11, 13, 12, 5, 11, 11, 13, 13, 11], [3, 0, 11, 13, 12, 5, 11, 11, 13, 13, 11], "NO")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [1, 7], [1, 7], "NO")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [1, 1, 2, 7, 1], [1, 1, 2, 7, 1], "NO")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [11, 13, 9, 9], [11, 13, 9, 9], "NO")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [1, 1, 2, 1, 1, 7], [2, 2, 1, 2, 1, 2], "NO")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, [9, 8, 11, 13, 9], [9, 8, 11, 13, 9], "NO")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, [2, 2, 5, 1, 2, 2, 2, 2, 3, 2], [2, 2, 5, 1, 2, 2, 2, 2, 3, 2], "YES")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, [2, 2, 2, 3, 2, 3, 2, 2], [2, 2, 2, 3, 2, 3, 2, 2], "YES")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, [8, -1, 8, 8], [8, -1, 8, 8], "YES")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, [2, 2, 2, 2, 3, 3, 2, 2], [2, 2, 2, 2, 3, 3, 2, 2], "YES")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, [12, 9, 11, 10, 13, 8], [12, 9, 11, 10, 13, 8], "YES")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, [1, 0, 1, 1, 1, 1, 1], [1, 0, 1, 1, 1, 1, 1], "NO")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, [10, 10, 9], [10, 10, 9], "YES")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, [-1, 4, 0, 6, 8, 8, 7], [-1, 4, 0, 6, 8, 8, 7], "YES")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, [0, 1, 9, 1], [0, 1, 9, 1], "NO")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, [9, 11, 2, 14, 14], [9, 11, 2, 14, 14], "YES")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, [1, 2, 1, 1, 7, 1, 1], [1, 2, 1, 1, 7, 1, 1], "NO")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, [1, 1, 12], [2, 2, 1, 2], "YES")
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, [5, 2, 11, 13], [5, 2, 11, 13], "NO")
    puts "ok 1006 HEP_OK_TOKEN"
  end
end
