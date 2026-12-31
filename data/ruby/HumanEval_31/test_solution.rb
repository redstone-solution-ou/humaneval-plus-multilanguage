require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = prime?(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 6, false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 101, true)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 11, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 13441, true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 61, true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 4, false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 1, false)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 5, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 17, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 85, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 77, false)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 255379, false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, -5, false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 0, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 2, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 31, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 40, false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 103, true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 199, true)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 1009, true)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 8999, true)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 1234567, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 9000, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 32, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 9001, true)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, -1, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 39, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 1234566, false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, -4, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 9002, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, -6, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 102, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 200, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 56, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 38, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 37, true)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 1010, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 1234568, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 1008, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 33, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 35, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 64, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 63, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 1234564, false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 34, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 1011, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 1234569, false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 197, true)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, -3, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 8998, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 57, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 28, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, -2, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 3, true)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 1234563, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 36, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 9003, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 30, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 1234570, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, -29, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 9004, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, -7, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 16, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 1012, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 55, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, -30, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, -17, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 7937, true)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 34981, true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 42043, true)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, -10, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 10000000029, false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 123456789, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, -9, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, -18, false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 10000000028, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 42042, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 12, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 123456790, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, -16, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 10000000030, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, -15, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 7939, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 7938, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 7936, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 13, true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 7935, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 23, true)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 42044, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, -11, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, -14, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 7934, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 7933, true)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 10000000027, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 14, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 34980, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 24, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 15, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 42041, false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, -8, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 7940, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 70, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, -13, false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, -40, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 18, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, -12, false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, -47, false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, -49, false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 34979, false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 42040, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 34978, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, -41, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, -42, false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 22, false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 25, false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 10, false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 67, true)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, -39, false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 26, false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 62, false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, -48, false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 66, false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, -20, false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 7941, false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, -50, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, -37, false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, -21, false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, -28, false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, -101, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, -255379, false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, -2147483648, false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 9999991, true)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 7567216125, false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 34982, false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 34977, false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 123456788, false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 123456791, true)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, -91, false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 93, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 10000000031, false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, -90, false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 92, false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 34983, false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, -92, false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, -89, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, -78, false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 82, false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, -76, false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 45, false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 10000000032, false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 42045, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 44, false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 46, false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, -100, false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 19, true)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 72, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 91, false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, -38, false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, -75, false)
    puts "ok 158 HEP_OK_TOKEN"
  end
end
