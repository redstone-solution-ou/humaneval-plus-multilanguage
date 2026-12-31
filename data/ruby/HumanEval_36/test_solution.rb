require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = fizz_buzz(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 50, 0)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 78, 2)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 79, 3)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 100, 3)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 200, 6)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 4000, 192)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 10000, 639)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 100000, 8026)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 1, 0)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 10, 0)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 20, 0)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 30, 0)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 70, 0)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 71, 0)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 72, 0)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 73, 0)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 74, 0)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 75, 0)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 31, 0)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 69, 0)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 9, 0)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 77, 0)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 76, 0)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 8, 0)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 2, 0)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 21, 0)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 68, 0)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 22, 0)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 29, 0)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 23, 0)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 32, 0)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 3, 0)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 11, 0)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 33, 0)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 19, 0)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 86, 3)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 7, 0)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 12, 0)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 4, 0)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 28, 0)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 6, 0)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 60, 0)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 85, 3)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 5, 0)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 80, 3)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 61, 0)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 59, 0)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 62, 0)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 63, 0)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 84, 3)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 18, 0)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 27, 0)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 81, 3)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 64, 0)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 26, 0)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 83, 3)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 82, 3)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 13, 0)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 66, 0)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 24, 0)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 34, 0)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 43, 0)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 42, 0)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 14, 0)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 65, 0)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 67, 0)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 94, 3)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 25, 0)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 51, 0)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 17, 0)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 52, 0)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 41, 0)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 40, 0)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 16, 0)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 58, 0)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 15, 0)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 555555, 43688)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 303, 10)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 12345, 747)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 2000, 95)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 9999, 639)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 123456, 9487)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 304, 10)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 9998, 639)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 12344, 747)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 302, 10)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 12346, 747)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 12347, 747)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 12348, 747)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 12343, 747)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 123455, 9487)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 123454, 9487)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 555554, 43688)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 123453, 9487)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 10001, 639)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 301, 10)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 123457, 9487)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 12341, 747)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 1999, 95)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 12342, 747)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 123452, 9487)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 555556, 43688)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 9997, 638)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 92, 3)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 90, 3)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 91, 3)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 123451, 9487)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 93, 3)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 12350, 747)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 555552, 43688)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 12351, 747)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 555551, 43688)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 123458, 9487)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 9996, 638)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 12352, 747)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 555550, 43688)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 555557, 43688)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 12340, 747)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 10002, 639)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 555553, 43688)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 555558, 43688)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 44, 0)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 12349, 747)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 555549, 43688)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 45, 0)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 123459, 9487)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 12339, 747)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 305, 10)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 49, 0)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 300, 10)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 555559, 43688)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 555560, 43688)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 123460, 9487)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 95, 3)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 1000, 47)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 2001, 95)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 2002, 95)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 2004, 95)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 1998, 95)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 2003, 95)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 53, 0)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 54, 0)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 2005, 95)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 555561, 43688)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 1997, 95)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 55, 0)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 48, 0)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 555562, 43688)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 1996, 95)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 47, 0)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 306, 10)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 307, 10)
    puts "ok 151 HEP_OK_TOKEN"
  end
end
