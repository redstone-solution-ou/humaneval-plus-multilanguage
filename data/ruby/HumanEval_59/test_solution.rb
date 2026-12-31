require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = largest_prime_factor(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 15, 5)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 27, 3)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 63, 7)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 330, 11)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 13195, 29)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 100, 5)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 256, 2)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 500, 5)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 873, 97)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 9999, 101)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 121, 11)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 1764, 7)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 4096, 2)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 243, 3)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 1024, 2)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 4097, 241)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 1765, 353)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 120, 5)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 501, 167)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 4095, 13)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 10000, 5)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 255, 17)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 1025, 41)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 4094, 89)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 242, 11)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 1763, 43)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 254, 127)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 9998, 4999)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 872, 109)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 9997, 769)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 502, 251)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 119, 17)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 9996, 17)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 874, 23)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 253, 23)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 252, 7)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 1762, 881)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 122, 61)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 4098, 683)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 871, 67)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 1023, 31)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 9995, 1999)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 870, 29)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 99, 11)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 98, 7)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 118, 59)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 1761, 587)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 117, 13)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 123, 41)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 10001, 137)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 87, 29)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 92, 23)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 869, 79)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 1766, 883)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 93, 31)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 875, 7)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 244, 61)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 9994, 263)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 1767, 31)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 1760, 11)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 124, 31)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 245, 7)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 116, 29)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 9, 3)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 88, 11)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 10, 5)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 86, 43)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 246, 41)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 85, 17)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 115, 23)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 247, 19)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 1022, 73)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 91, 13)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 248, 31)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 125, 5)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 94, 47)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 10002, 1667)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 249, 83)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 1768, 17)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 876, 73)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 38, 19)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 868, 31)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 1020, 17)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 8, 2)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 1026, 19)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 90, 5)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 866, 433)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 39, 13)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 867, 17)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 9993, 3331)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 1027, 79)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 9992, 1249)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 1029, 7)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 1028, 257)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 40, 5)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 18, 3)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 60, 5)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 49, 7)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 95, 19)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 48, 3)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 114, 19)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 96, 3)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 72, 3)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 1030, 103)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 9991, 103)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 13433, 101)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 456745, 547)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 568623, 17231)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 32767, 151)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 4, 2)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 6, 3)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 12, 3)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 21, 7)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 13432, 73)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 13434, 2239)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 22, 11)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 32766, 127)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 13435, 2687)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 20, 5)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 456744, 19031)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 568622, 284311)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 81, 3)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 456743, 919)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 456742, 1597)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 13431, 37)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 32765, 6553)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 80, 5)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 456741, 2671)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 456746, 113)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 32764, 8191)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 32763, 163)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 568621, 6389)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 82, 41)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 568624, 5077)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 32768, 2)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 13430, 79)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 456740, 557)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 13429, 1033)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 456739, 401)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 32762, 16381)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 32769, 331)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 456747, 152249)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 14, 7)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 32761, 181)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 32770, 113)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 568620, 13)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 24, 3)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 52, 13)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 568625, 4549)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 51, 17)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 456738, 76123)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 30, 5)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 50, 5)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 32760, 13)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 13428, 373)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 13427, 463)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 1000000, 5)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 16, 2)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 25, 5)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 13436, 3359)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, 456749, 5503)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, 13437, 1493)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, 26, 13)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, 456748, 1283)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, 568626, 94771)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, 13438, 6719)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, 13439, 151)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, 456750, 29)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, 456751, 691)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, 456752, 28547)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, 28, 7)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, 32759, 47)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, 84, 7)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, 456753, 13841)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, 65, 13)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, 64, 2)
    puts "ok 175 HEP_OK_TOKEN"
  end
end
