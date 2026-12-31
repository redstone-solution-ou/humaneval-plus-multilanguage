require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
      got = cube?(n)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, 1, true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 2, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, -1, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 64, true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 180, false)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 1000, true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 0, true)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 1729, false)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 1728, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, -8, true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 27, true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 125, true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 729, true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 512, true)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, -27, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, -64, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 1000000, true)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, -1000000, true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 120, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 57, false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, -63, false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 510, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 728, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 999999, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, -999999, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 55, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 123, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 56, false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 26, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, -1000001, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 730, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, -7, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 119, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, -28, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 126, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, -6, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, -62, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 58, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, -5, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 727, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, -26, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, -39, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, -1000002, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, -46, false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 999998, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 726, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 731, false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 54, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 725, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, -29, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 59, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, -47, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 31, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 25, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 509, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 124, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, -40, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 511, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 99, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 45, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, -45, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, -999997, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 121, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, -48, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 4, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 732, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, -726, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 1111, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 1331, true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, -13824, true)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 1000000000, true)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, -1000000000, true)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 987654321, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, -987654321, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, -13825, false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, -987654320, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, -987654319, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, -13823, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, -727, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, -729, true)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, -1000000001, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 1332, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 3, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, -25, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 987654322, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, -725, false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 5, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 1112, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 6, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, -1000000002, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 7, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, -68, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 999999999, false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, -728, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, -24, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, -724, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, -13822, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, -987654322, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 1110, false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 8, true)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, -69, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, -70, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, -723, false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, -730, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 999999998, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, -23, false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 10, false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, -13821, false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 1113, false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 122, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, -987654318, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 1330, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, -1000000003, false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, -1000000004, false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, -71, false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 9, false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 81, false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, -22, false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 999999997, false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, -21, false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, -987654317, false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, -75, false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 999999996, false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, -73, false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, -13826, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, -2, false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, -13820, false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 82, false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 987654320, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 1109, false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 28, false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, -41, false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 46, false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, -1000, true)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 99999999999999999999999999, false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, -99999999999999999999999999, false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, -1729, false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, -2147483648, false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 2147483647, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 9223372036854775807, false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, -9223372036854775808, true)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 1000000001, false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 127, false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 1108, false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 1333, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 130, false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 128, false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 129, false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 1107, false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 1334, false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 32, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 1336, false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 1000000002, false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, -18, false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 1000000003, false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 30, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, -19, false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 117, false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 69, false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 118, false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 1000000004, false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, -999999998, false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, -94, false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 29, false)
    puts "ok 163 HEP_OK_TOKEN"
  end
end
