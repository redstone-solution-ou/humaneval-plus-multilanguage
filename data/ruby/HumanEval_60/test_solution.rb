require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = sum_to_n(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 1, 1)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 6, 21)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 11, 66)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 30, 465)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 100, 5050)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 2, 3)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 3, 6)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 4, 10)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 7, 28)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 15, 120)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 20, 210)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 25, 325)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 50, 1275)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 75, 2850)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 1000, 500500)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 14, 105)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 5, 15)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 16, 136)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 26, 351)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 92, 4278)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 19, 190)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 93, 4371)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 94, 4465)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 999, 499500)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 51, 1326)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 17, 153)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 21, 231)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 22, 253)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 8, 36)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 74, 2775)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 52, 1378)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 23, 276)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 91, 4186)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 76, 2926)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 24, 300)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 90, 4095)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 18, 171)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 13, 91)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 27, 378)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 998, 498501)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 55, 1540)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 65, 2145)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 66, 2211)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 73, 2701)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 89, 4005)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 56, 1596)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 57, 1653)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 997, 497503)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 996, 496506)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 77, 3003)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 28, 406)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 87, 3828)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 88, 3916)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 72, 2628)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 54, 1485)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 53, 1431)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 86, 3741)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 85, 3655)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 78, 3081)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 67, 2278)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 29, 435)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 58, 1711)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 79, 3160)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 995, 495510)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 49, 1225)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 71, 2556)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 994, 494515)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 59, 1770)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 37, 703)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 80, 3240)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 48, 1176)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 47, 1128)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 38, 741)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 64, 2080)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 60, 1830)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 992, 492528)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 40, 820)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 993, 493521)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 81, 3321)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 12, 78)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 84, 3570)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 39, 780)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 9, 45)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 63, 2016)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 10, 55)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 83, 3486)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 62, 1953)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 991, 491536)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 61, 1891)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 36, 666)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 45, 1035)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 35, 630)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 68, 2346)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 990, 490545)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 1001, 501501)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 69, 2415)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 95, 4560)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 34, 595)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 70, 2485)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 96, 4656)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 1000000, 500000500000)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 500000, 125000250000)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 532178, 141606977931)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 215, 23220)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 217, 23653)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 214, 23005)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 216, 23436)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 499998, 124999250001)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 532179, 141607510110)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 499995, 124997750010)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 213, 22791)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 499997, 124998750003)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 499999, 124999750000)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 43, 946)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 212, 22578)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, 532177, 141606445753)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, 499996, 124998250006)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, 999999, 499999500000)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, 500001, 125000750001)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, 499994, 124997250015)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, 1000001, 500001500001)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, 532180, 141608042290)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, 999998, 499998500001)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, 44, 990)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, 532181, 141608574471)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, 500002, 125001250003)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, 42, 903)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, 1000002, 500002500003)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, 999997, 499997500003)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, 218, 23871)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, 532182, 141609106653)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, 1000003, 500003500006)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, 46, 1081)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, 1000004, 500004500010)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, 41, 861)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, 211, 22366)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, 999996, 499996500006)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, 532176, 141605913576)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, 219, 24090)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, 220, 24310)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, 500003, 125001750006)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, 532183, 141609638836)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, 499993, 124996750021)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, 532184, 141610171020)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, 532175, 141605381400)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, 500004, 125002250010)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, 1002, 502503)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, 532174, 141604849225)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, 210, 22155)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, 209, 21945)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, 499992, 124996250028)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, 532173, 141604317051)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, 1003, 503506)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, 532185, 141610703205)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, 221, 24531)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, 82, 3403)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, 1000005, 500005500015)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, 1000006, 500006500021)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, 1004, 504510)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, 1005, 505515)
    puts "ok 159 HEP_OK_TOKEN"
  end
end
