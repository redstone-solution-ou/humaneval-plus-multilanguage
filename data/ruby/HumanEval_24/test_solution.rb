require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = largest_divisor(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 3, 1)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 7, 1)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 10, 5)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 100, 50)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 49, 7)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 2, 1)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 27, 9)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 101, 1)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 235, 47)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 500, 250)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 999, 333)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 1000, 500)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 36, 18)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 72, 36)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 81, 27)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 499, 1)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 234, 117)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 73, 1)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 998, 499)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 35, 7)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 22, 11)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 23, 1)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 1001, 143)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 74, 37)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 236, 118)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 82, 41)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 75, 25)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 99, 33)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 76, 38)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 77, 11)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 24, 12)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 28, 14)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 80, 40)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 238, 119)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 29, 1)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 237, 79)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 56, 28)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 57, 19)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 997, 1)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 30, 15)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 4, 2)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 102, 51)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 37, 1)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 233, 1)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 103, 1)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 78, 39)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 55, 11)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 5, 1)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 58, 29)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 21, 7)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 83, 1)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 25, 5)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 1003, 59)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 996, 498)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 11, 1)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 501, 167)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 34, 17)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 232, 116)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 995, 199)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 231, 77)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 33, 11)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 79, 1)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 502, 251)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 1004, 502)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 54, 27)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 1005, 335)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 1002, 501)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 20, 10)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 230, 115)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 98, 49)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 32, 16)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 31, 1)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 53, 1)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 65, 13)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 59, 1)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 38, 19)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 52, 26)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 19, 1)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 97, 1)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 64, 32)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 12, 6)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 51, 17)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 1006, 503)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 39, 13)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 40, 20)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 60, 30)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 61, 1)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 6, 3)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 96, 48)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 63, 21)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 26, 13)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 104, 52)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 239, 1)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 41, 1)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 88, 44)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 42, 21)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 84, 42)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 503, 1)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 43, 1)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 62, 31)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 18, 9)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 127, 1)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 1321, 1)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 500027, 45457)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 732312, 366156)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 1234567, 9721)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 732313, 23623)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 126, 63)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 500028, 250014)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 1322, 661)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 732314, 366157)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 1234568, 617284)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 1320, 660)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 500029, 1)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 95, 19)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 500030, 250015)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 732311, 1)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 1323, 441)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 1234569, 411523)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 1234566, 617283)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 500031, 166677)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 50, 25)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 732315, 244105)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 1234570, 617285)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 732310, 366155)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 128, 64)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 732309, 244103)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 1324, 662)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 500026, 250013)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 71, 1)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 732316, 366158)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 131, 1)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 125, 25)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 500025, 166675)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 70, 35)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 48, 24)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 47, 1)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 46, 23)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 994, 497)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 69, 23)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 124, 62)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 1234572, 617286)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 1325, 265)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 500024, 250012)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 132, 66)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 1234571, 94967)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 1319, 1)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 94, 47)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 993, 331)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 130, 65)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 992, 496)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 129, 43)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 1318, 659)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 732317, 38543)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 732318, 366159)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 990, 495)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 44, 22)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 989, 43)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 732308, 366154)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 732306, 366153)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 732307, 15581)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, 732305, 146461)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, 732304, 366152)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 1234565, 246913)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 732303, 244101)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, 8, 4)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, 732302, 366151)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, 92, 46)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, 93, 31)
    puts "ok 168 HEP_OK_TOKEN"
  end
end
