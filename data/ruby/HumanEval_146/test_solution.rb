require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, nums, expected)
    got = special_filter(nums)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [5, -2, 1, -5], 0)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, [15, -73, 14, -15], 1)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [33, -2, -3, 45, 21, 109], 2)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, [43, -12, 93, 125, 121, 109], 4)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, [71, -2, -33, 75, 21, 19], 3)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, [1], 0)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [], 0)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [24, -25, 9, 37, -71, -18], 1)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, [57, -23, -15, 42, 99, 104], 2)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [6, 89, -12, 77, 13, 196], 2)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, [101, -35, 16, 44, -67], 1)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, [22, -33, -46, 89, -91, 128], 0)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, [55, -62, 7, 99, 23, 18], 2)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, [14, -8, 62, 71, -123, 39], 2)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, [10, 12, 22, -76, 37], 1)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, [39, 153, 240, -339], 2)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, [11, 232, 324, -876, 799], 2)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, [57, -23, -15, 42, 99, 56, 104, 42], 2)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, [6, 89, -12, 77, 13, 196, 196], 2)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, [24, -25, 37, -71, -18], 1)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, [-23, -15, 42, 99, 56, 104, 42], 1)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, [71, 55, -62, 7, 99, 23, 18], 3)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, [57, -23, -15, 42, 99, 56, 104, 42, 42], 2)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, [24, -25, 9, 37, -71, -91, -18, -71, -18], 1)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, [24, -25, 9, 37, -71, -91, -71, -18], 1)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, [57, -15, 42, 99, 56, 104, 42], 2)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, [6, 12, 77, 13, 196, 196, 89, 196], 2)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, [24, -25, 9, 37, -71, -35, -25], 1)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, [-23, -15, 42, 99, 56, 104, 42, 104], 1)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [57, -23, -15, 42, 56, 104, 42, 42], 1)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, [104, 14, -8, 62, 72, 39], 1)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, [57, -23, -15, 42, 56, 104, 42, 42, 104], 1)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, [10, 12, 22, 12], 0)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, [6, 12, 22, 12], 0)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, [6, 12, 324, 12], 0)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, [14, -8, 62, 5, 6, -123, 39], 1)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, [24, -25, 9, -91, -71, -91, -71, -18], 0)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, [39, 152, 240, -339], 1)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, [57, 57, -15, 42, 99, 104], 3)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, [24, -25, 9, 37, -71, -17], 1)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, [44, 152, 240, -339], 0)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, [-23, -15, 42, 99, 56, 42], 1)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, [89, -25, 9, -91, -71, -91, -71, -18, 5], 0)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, [57, -23, -15, -76, 99, 104], 2)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, [11, 232, 324, -877, -876, 152, 799, 324], 2)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, [14, -8, 62, 5, 6, -76, 6], 0)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, [-8, 62, 37, 6, -76, 6], 1)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, [71, 55, -62, 7, 99, 23, 18, 99], 4)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, [239, 39, 152, 240, -339], 1)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, [39, 154, 240, -339], 1)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, [10, 22, -76, 37], 1)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, [101, -35, 16, 44, -67, -67], 1)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, [39, 155, 240, -339], 2)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [39, 152, 241, -339], 1)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, [24, -25, 9, -91, -67, -71, -91, -71, -18], 0)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, [24, -25, 9, -71], 0)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, [57, -15, 99, 56, 104, 42], 2)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, [240, 39, 152, 241, -339], 1)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, [39, 151, 152, 240], 2)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, [-23, -15, 42, 99, 56, 104, -339, 42, 104], 1)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, [57, -23, -15, 42, 104, 42, 42, 104, 42], 1)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, [71, 55, -62, 7, 99, 23, 18, 99, 18], 4)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, [39, 152, 240, 39], 2)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, [71, 55, -62, 7, 99, 23, 18, 71, 55], 5)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, [239, 39, 152, -35, 240, -339], 1)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, [-23, -15, 42, 56, -339, 42, 104], 0)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, [-23, -15, 42, 99, 56, 104, 42, 104, 56], 1)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, [24, -25, 9, 12, 37, -71, -35, -25], 1)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, [-8, 6, 62, 37, 6, -76, 36, 6], 1)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, [6, 89, -12, 77, 196, 196], 1)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, [39, 152, 241], 1)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, [239, 39, 152, 39, 240, -339, -339], 2)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [240, 39, 152, 241], 1)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, [-62, 232, 324, -877, -876, 152, 799, 324], 1)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, [11, 232, 324, -877, 62, -876, 152, 799], 2)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, [57, -23, -15, 42, 99, 56, 104, 42, 99], 3)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [39, 153, 99, 240, -339], 3)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, [39, 104, 152, 240, 152], 1)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, [12, 239, 152, 39, 240, -339], 1)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [10, 22, -76, 37, 10], 1)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, [-25, 9, 12, 37, -71, -35, -25], 1)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, [57, -15, 99, 56, 104, 42, 104], 2)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, [57, -15, -123, 99, 56, 104, 42], 2)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, [101, -35, 44, -67, -67], 1)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, [55, -62, 7, 23, 18], 1)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, [14, -8, 62, 5, 6, -76, 6, 14], 0)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, [14, -8, 62, -123, 39, -8], 1)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, [14, -8, 62, -18, 6, -76, 6, 5], 0)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, [24, -25, -876, 9, 37, -71, -18], 1)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, [55, -62, 7, 241, 99, 23, 18], 2)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, [-23, 42, 99, 56, 104, 42], 1)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, [101, -35, 16, 44, -67, 42], 1)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, [76, 6, 89, -12, 77, 13, 196, 196], 2)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, [-23, -16, 42, 99, 56, 104, 42, 104], 1)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, [57, -15, 56, 104, 42], 1)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, [57, -23, -15, 42, 105, 104, 42, 42, 44, 104, 42], 2)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, [-23, -16, 99, 56, 104, 42, 104], 1)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, [55, -62, 7, 24, 18], 1)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, [22, -33, -46, -91, 128], 0)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, [-23, -15, 42, 99, 154, 42, -15], 1)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, [14, -8, -18, 6, -76, 6, 6], 0)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, [240, 39, 152, 240, -339], 1)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, [-62, 232, 324, -46, -876, 152, 799, 324], 1)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, [39, 240], 1)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [39, 241, 240, 39], 2)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, [101, -35, 62, 16, 44, -67, 42], 1)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, [123, 505, 789, 111], 4)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, [63, 24, 84, 75, -56, 13], 2)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, [11, 12, 13, 14, 15, 16], 3)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, [100, 101, 102, 103, 104], 2)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, [-324, 456, 1111, 7113], 2)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, [-2, 4, 6, 8, 10, 12, 15], 1)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [11, -12, 93, -125, 121, 109], 4)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, [33, -2, -3, 45, 21, 109, 121, 357, 1892], 4)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, [120, 122, 414, 214, 615, 218, 8518, 21517, 2123, 918], 0)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, [-123, 456, 789, 111], 2)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, [100, 101, 102, 103, 21517, 104], 2)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, [-2, 4, 6, 8, 14, 10, 12, 15], 1)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, [120, 122, 414, 214, 615, 8518, 21517, 2123, 918], 0)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [11, -12, 93, -125, 121, 109, -125], 4)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [-12, 93, -125, 1111, 109], 3)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, [123, 505, 505, 789, 111], 5)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, [456, 789, 111], 2)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, [100, 101, 102, 103, 104, 102], 2)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, [-2, 4, 6, 8, 14, 10, 12, 103, 15], 2)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, [100, 101, 102, 103], 2)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [11, 12, 13, 14, 15, 16, 13], 4)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [120, 122, 414, 214, 357, 8518, 21517, 2123, 918], 1)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, [33, -2, -3, 45, 21, -2, 121, 357, 1892, -2], 3)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, [11, 12, 103, 14, 15, 16], 3)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [33, 8, -3, 45, 21, -2, 121, 357, 1892, -2], 3)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, [-123, 456, 789, 456], 1)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, [-122, 456, 789, 456], 1)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, [-123, 456, 789, 456, 789], 2)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, [33, -2, -3, 45, 21, 109, 121, 1892], 3)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, [120, 122, 414, 214, 357, 8518, 21517, 2123, 918, 2123], 1)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, [120, 122, 414, 214, 218, 8518, 21517, 2123, 918], 0)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, [123, 21517, 789, 111], 3)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, [-123, 456, 1111, 111], 2)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, [63, 24, 84, 75, -56], 1)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, [120, 121, 122, 214, 357, 8518, 21517, 2123, 918], 2)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, [-324, 4, 6, 8, 14, 12, 15], 1)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, [123, 505, 788, 111, 123], 4)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, [100, 101, 102, 102], 1)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, [120, 122, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 21517], 1)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, [15, 11, 12, 103, 14, 12, 16], 3)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, [11, -12, 93, -125, 121, 109, 93, 11], 6)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, [-123, 93, 456, 789, 456], 2)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, [100, 101, 103, 102], 2)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, [120, 122, 414, 109, 615, 8518, 21517, 2123, 918], 1)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, [789, 123, 789, 111], 4)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, [-324, 4, 6, 8, 14, 12, 6], 0)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, [100, 102, 103, 103], 2)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, [100, 102, 102, 103, 104], 1)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, [-324, 456, 1111, 7113, 1111], 3)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [120, 122, 414, 214, 8518, 21517, 2123, 918], 0)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, [63, 24, 84, 75, -56, 214, 13], 2)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, [456, -123, 93, 456, 111, 456], 2)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, [12, 789, 13, 15, 16], 3)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, [100, 102, 102, 103, 104, 100, 102, 102], 1)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, [123, 21517, 789, 111, 789], 4)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, [63, -55, 84, 83, 75, -56, 214, 13], 2)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, [123, 505, 504, 789, 111], 4)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, [63, 24, 84, 75, -56, 214, 13, -56], 2)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, [-12, 93, -125, 121, 109, 10, -125, 11], 4)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, [123, 505, 122, 504, 789, 111, 789, 504, 789], 6)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, [121, 120, 121, 122, 214, 357, 8518, 21517, 2123, 918, 358, 357], 4)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, [-2, 4, 6, 8, 14, 10, 1892, 103, 15, 10], 2)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, [-122, 456, 789, 455], 1)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, [120, 121, 122, 214, 357, 8518, 21517, 100, 918], 2)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, [-123, 456, 1111, 111, 1111], 3)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, [33, -2, -3, 46, 21, -2, 121, 357, 1892, -2, -2], 3)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, [100, 101, 102, 103, 104, 102, 102], 2)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [123, 505, 504, 789, 504], 3)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, [120, 122, 414, 214, 357, 8518, 21517, 918, 2123, 21517], 1)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, [11, 12, 13, 14, 15, 16, 16], 3)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, [120, 121, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 21517], 2)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, [455, 123, 789, 111, 21518, 789], 4)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, [-2, 4, -324, 6, 8, 10, 12, 15], 1)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, [-122, 101, 102, 103], 2)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, [100, 120, 121, 122, 214, 357, 8518, 21517, 100, 918], 2)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, [100, 101, 103, 104, 102], 2)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, [12, 789, 13, 15, 16, 15], 4)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, [1892, 121, 122, 214, 357, 8518, 21517, 100, 918], 2)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, [456, 789, 111, 456], 2)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, [-324, 456, 1111, 7113, 63], 2)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, [120, 414, 214, 8518, 21517, 2123, 918], 0)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, [-123, 456, 112, 1111], 1)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, [33, -2, 45, 21, 109, 121, 357, 1892], 4)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, [456, 789], 1)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, [-12, 93, -125, 1111, 109, 109], 4)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, [100, 8518, 102, 103, 104, 102], 1)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, [63, -55, 84, 83, 75, -56, 13, 13], 3)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, [-2, 4, 6, 8, 14, 10, 123, 103, 15, 10], 3)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, [11, -12, 93, -125, 121, 109, 93, 11, -12], 6)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, [120, 121, 122, 357, 8518, 21517, 100, 918], 2)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, [789, 93, -125, 121, 109, 10, -125, 11], 5)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, [120, 122, 414, 214, 415, 357, 8518, 21517, 2123, 122, 918, 2123, 21517, 918], 1)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, [120, 122, 214, 218, 8518, 21517, 2123, 918, 2123], 0)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, [120, 121, 122, 214, 414, 8518, 21517, 2123, 918], 1)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, [63, -55, 84, 83, 75, -56, 13, 12, -55], 2)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, [123, 505, -123, 789, 111], 4)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, [123, 505, 789, -3, 111], 4)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, [-12, 93, -125, 122, 1111, 109, 110], 3)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, [100, 101, 103, 83, 102], 2)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, [11, -12, 93, 121, 109, 93, 11, -12, 93, -12], 7)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, [102, 505, 789], 2)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, [11, -12, 93, -125, 10, 121, 109, 93, 11], 6)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, [102, 505, 789, 102], 2)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, [789, 93, -125, 121, 109, 10, -125, 11, 10], 5)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, [-324, 456, 1111, 7113, 63, 1111], 3)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [615, 4, 6, 5, 14, 12, 6], 0)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, [11, -12, 93, 121, 109, 93, 11, -12, 93, -12, 121], 8)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, [100, 102, 103, 104], 1)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, [120, 122, 414, 4, 615, 8518, 21517, 2123, 918], 0)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, [615, 4, 6, 5, 505, 12, 6], 1)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, [102, 790, 505, 789, 102], 2)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, [11, -12, 93, 121, 109, 93, 11, 8, 93, -12, 121], 8)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, [120, 122, 13, 4, 615, 8518, 21517, 2123, 918], 1)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, [11, 12, 13, 14, 14, 16, 16], 2)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, [-123, 456, 789, 111, 111], 3)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, [104, 456, -123, 93, 456, 111, 456], 2)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, [63, -55, 84, 83, 75, -56, 13, 12, -55, 63], 2)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, [100, 101, 102, 103, 21517, 104, 104], 2)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, [120, 122, 414, 214, 415, 45, 357, 8518, 21517, 2123, 122, 918, 2123, 21517, 918], 1)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, [-123, 456, 789, 456, -123], 1)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, [120, 121, 122, 357, 8518, 21517, 100, 919], 3)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, [11, 12, 13, 14, 16], 2)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, [100, 101, 102, 103, 104, 103], 3)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, [6, 100, 102, 102, 103, 104], 1)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, [104, 456, -123, 93, 456, 110, 456], 1)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, [100, 102, 103, 103, 103], 3)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, [120, 121, 122, 214, 357, 8518, 8518, 21517, 100, 918], 2)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, [789, 93, -125, 121, 109, 10, -125, 11, 10, 789], 6)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, [-122, 456, 789, 456, -122], 1)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, [100, 101, 505, 83, 102], 2)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, [12, 790, 13, 15, 16], 2)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, [123, 505, 789, 790], 3)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, [24, 84, 75, -56, 214, 13, -56], 2)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, [120, 121, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 21517, 214], 2)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, [12, 415, 789, 13, 15, 16], 3)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, [456, 112, 111, 456], 1)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, [63, 24, -57, 84, 75, -56, 24], 1)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, [456, -123, 93, 455, 111, 456, -123], 2)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, [63, -55, 84, 83, 75, 13, 12, -55, 63], 2)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, [123, 505, 789, -3, 111, -3], 4)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, [789, 93, -125, 121, 109, 24, 10, 112, -125, 11, 11, 10, 789], 7)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, [-55, 84, 83, 75, -56, 13, 12, -55, 63], 2)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, [112, -324, 456, 1111, 7113, 456, 100, 63], 2)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, [101, 100, 8518, 103, 104, 102], 2)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, [-122, 101, 102, 101], 2)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, [100, 102, 102, 100, 103, 104], 1)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, [84, 75, -56, 214, 14], 1)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, [11, 12, 103, 1892, 15, 16], 3)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, [6, 100, 102, 102, 103, 104, 6], 1)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, [615, 4, 5, 14, 12, 6], 0)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, [100, 101, 102, 103, 21517], 2)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, [456, 789, 456, -123, 456], 1)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, [123, 21517, 789, 111, 789, 111], 5)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, [-123, 93, 455, 789, 456], 2)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, [357, 21518, 120, 122, 414, 213, 357, 8518, 21517, 2123, 918, 2123, 21517, 2123], 2)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, [-2, 1111, 4, 6, 8, 10, 12, 15], 2)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, [120, 121, 122, 122, 214, 357, 8518, 21518, 21517, 100, 918], 2)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, [11, -12, 93, 121, 109, 93, 11, 93, -12, 2123, 121, 11, 121], 10)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, [101, 45, 8518, 103, 104, 102], 2)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, [-2, 4, 8, 14, 10, -324, 123, 103, 15, 10], 3)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, [120, 121, 122, 357, 8518, 100], 2)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, [455, 123, 789, 111, 121, 21518, 1892], 4)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, [83, 102, 102, 103, 104, 100, 102, 102], 1)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, [103, 101, 102, 102], 2)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, [64, 24, 84, 75, -56, 214, 13], 2)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, [120, 122, 414, 214, -324, 8518, 21517, 2123, 918, 8518], 0)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, [456, -123, 93, 456, 456, 456], 1)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, [123, 789, 111, 789, 111, 109, 789], 7)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, [12, 103, 1892, 15, 16, 1892, 1892], 2)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, [123, 504, 505, 505, 789, 111], 5)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, [100, 8518, 102, 103, 104, 102, 8518], 1)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, [99, 100, 101, 102, 100, 99], 3)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, [789, 93, -125, 213, 121, 109, 10, -125, 10, 10, 789], 5)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, [12, 1892, 15, 16, 1892, 1892], 1)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, [456, -123, 93, 93, 455, 111, 456, -123], 3)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [120, 121, 122, 63, 214, 357, 8518, 21517, 2123, 918], 2)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [-2, 4, 8, 10, 12, 15], 1)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, [120, 122, 414, 214, 357, 8518, 21517, 2123, 415, 918], 1)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, [11, 12, 14, 14, 16, 16], 1)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, [101, 45, 8518, 103, 104, 505, 102, 101], 4)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, [100, 101, 103], 2)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, [123, 21516, 789, 111, 789], 4)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, [100, 8518, 103, 104, 102, 8518], 1)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, [-2, 4, 6, 8, 12, 15], 1)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, [11, 12, 14, 14, 16, 455], 1)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, [6, 100, 100, 102, 102, 104, 6, 100], 0)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, [100, -123, 102, 103, 103], 2)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, [11, 12, 21517, 14, 16, 455], 1)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, [120, 414, 214, 8518, -12, 21517, 2123, 918], 0)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, [11, 12, 14, 14, 16, 16, 12], 1)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, [11, 1891, 12, 103, 1892, 15, 17], 5)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, [120, 122, 414, 214, -324, 8518, 21517, 2123, 918, 8518, 414], 0)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, [15, 11, 12, 103, 14, 12, 15], 4)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, [11, -12, 93, -125, 121, 109, -123, 11], 5)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, [120, 122, 414, 214, 415, 45, 357, 8518, 21517, 2123, 122, 918, 2123, 21517, 918, 21517], 1)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, [100, 102, 103, 104, 111, 104], 2)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, [63, 24, 84, 75, -56, 214, 12], 1)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, [-2, 15, 75, -56, 214, 14], 2)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, [100, 101, 505, 83], 2)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, [11, -12, 93, -125, 121, 109, -123, 11, 109], 6)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, [100, 101, 505, 83, 102, 102], 2)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [33], 1)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, [-3, 123, 789, 111, 789, 111, 109, 789], 7)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, [-324, 457, 1111, 7113, 1111], 3)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, [33, 33], 2)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, [121, 120, 121, 122, 214, 357, 8518, 21517, 2123, 918, 358, 357, 358], 4)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, [456], 0)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, [101, 102, 101], 2)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, [100, 101, 102, 103, 21517, 102], 2)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, [11, -12, 93, 121, 109, 93, 11, -12, 93, -12, 11], 8)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, [120, 122, 414, 214, 8518, 21517, 2123, 918, 2123], 0)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, [121, 120, 121, 122, 214, 357, 8518, 21517, 2123, 358, 357, 358], 4)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, [11, -125, 14, 14, 16, 16], 1)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, [63, -55, 84, 83, 75, -56, 13, 12, 64, -55, 63], 2)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, [120, 122, 414, 214, 357, 8518, 21517, 2123], 1)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, [100, 101, 102, 100, 99, 102], 2)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, [-122, 456, 789, 456, -122, 456], 1)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, [100, 101, 102, 103, 788, 104, 102], 2)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, [-324, 456, 1111, 7113, 1111, 1111], 4)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, [100, 99, 100, 101, 102, 100, 99], 3)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, [102, 102, 103, 104, 10, 100, 102, 102], 1)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, [-123, 456, 457, 111, 1111], 2)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, [101, 8518, 103, 102, 102], 2)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, [789, 93, -125, 121, 109, 111, -125, 11], 6)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, [120, 122, 414, 214, -324, 415, 21517, 2123, 918, 8518], 0)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, [63, -55, 84, 83, 75, -56, 13, 12, -55, 63, 63], 2)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, [11, 12, 13, 14, 16, 16], 2)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, [120, 121, 122, 357, 8518, 21517, 100, 919, 8518], 3)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, [505, 8, -3, 45, 21, -2, 121, 357, 1892, -2], 3)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, [-122, 46, 456, 789, 456, 789], 2)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, [11, 12, 14, 15, 16], 2)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, [-123, 11, 456, 789, 111], 3)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [120, 121, 122, 357, 8518, 21517, 920, 100, 919, 8518], 3)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, [-12, 93, -125, 109], 2)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, [-324, 1111, 7113], 2)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, [15, 11, 14, 103, 14, 12, 16], 3)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, [122, 505, 84, 789, -3, 111], 3)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, [11, 1891, 12, 103, 1892, 17], 4)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, [-123, 456, 21, 1111, 111, 1111], 3)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, [11, -12, 93, 121, 109, 93, 11, -12, 93, -12, 121, 11], 9)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, [11, 12, 104, 14, 14, 16, 16], 1)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, [100, 102, 103, 103, -3, 103], 3)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, [100, 101, 505, 83, 101], 3)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, [33, -2, -3, 45, 21, -2, 121, 357, 1892, -2, -2], 3)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, [101, 45, 13, 103, 104, 505, 102, 101], 5)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, [12, 103, 14, 15, 16], 2)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, [120, 121, 214, 357, 8518, 21517, 2123, 918, 2123, 21517], 2)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, [120, 122, 414, 121, 214, 357, 8518, 21517, 2123, 415, 918], 2)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, [-12, 93, 109, 358, 109], 3)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, [120, 122, 414, 214, 218, 8518, 21517, 2123, 918, 120], 0)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [120, 21, 414, 214, 21516, 357, 8518, 21517, 2123, 918, 2123], 1)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, [-123, 11, 12, 456, 789, 111], 3)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, [24, -57, 84, 75, -56, 24, -56], 1)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, [11, 13, 14, 15, 16, 11, 15], 5)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, [-2, 4, 8, 10, 12], 0)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, [789, 102], 1)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, [24, 21517, 84, 75, -56, 214, 13, -56], 2)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, [102, 505, 789, 102, 102, 789], 3)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, [100, 213, 102, 103], 1)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, [120, 122, 414, 214, 357, 8518, 21517, 918, 2123, 21517, 21517], 1)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, [122, 102], 0)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, [-2, 4, 6, 8, 10, 12, 15, 10], 1)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, [12, 13, 15, 16, 15], 3)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, [11, 1891, 12, 103, 1892, 15, 17, 103], 6)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, [122, 102, 122], 0)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, [-123, 456, 357, -124, 789, 456, -123], 2)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, [-2, 15, 74, -56, 214, 14], 1)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, [14, 11, 12, 103, 14, 12, 16, 14], 2)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, [120, 122, 414, 122, 109, 615, 8518, 21517, 2123, 918], 1)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, [120, 21, 414, 214, 21516, 357, 8517, 21517, 2123, 918, 2123], 1)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, [124, 789, 111, 789, 108, 789], 4)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, [123, 505, 789, -3, 111, -3, 789], 5)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, [11, 1891, 12, -123, 103, 1892, 15, 17, 103], 6)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, [357, 21518, 120, 122, 414, 213, 357, 8518, 21517, 2123, 918, 2123, 21517, 2123, 213], 2)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, [11, 14, 14, 103, 12], 2)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, [357, 120, 122, 414, 213, 357, 8518, 21517, 2123, 918, 2123, 21517, 2123], 2)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, [-324, 4, 8, 11, 12, 6, 11], 2)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, [15, 11, 14, 103, 14, 12, 455, 16, 103], 4)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, [121, 120, 121, 122, 214, 357, 8518, 21517, 2123, 918, 21517], 3)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, [-12, 93, -126, 8517, -13, 109, 109], 3)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, [120, 121, 122, 214, 357, 8518, 21518, 21517, 100, 918], 2)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, [121, 122, 8518, 21517, 100, 919], 2)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, [-123, 456, 789, 111, 111, 111, 456], 4)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, [120, 122, 414, 122, 109, 8518, 615, 8518, 21517, 2123, 918], 1)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, [63, -55, 121, 83, 75, -55, 13, 12, -55, 63, 63], 3)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, [120, 121, 214, 357, 8518, 21517, 2123, 121, 918, 2123, 21517], 3)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, [120, 121, 122, 214, 357, 8518, 2123, 918, 21517], 2)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, [123, 789, 111, 789, 789, 111, 109, 789], 8)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, [789, 123, 789, 789, 111], 5)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, [120, 121, 122, 214, 357, 8518, 8518, 21517, 918], 2)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, [120, 122, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 21517, 357], 2)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, [12, 1892, 16, 1892], 0)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, [100, 101, 102, 100, 99, 102, 100], 2)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, [-2, 4, -324, 6, 8, 10, 12, 15, 6], 1)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, [12, 103, 1892, 15, 15, 1892, 1892], 3)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, [83, 102, 103, 104, 100, 102], 1)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, [-123, 11, 456, 789, 111, -123], 3)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, [-2, 4, 6, 8, 14, 10, 123, 103, 15, 10, 63, 8], 3)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, [-2, 4, 6, 8, 12, 15, 12], 1)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, [10, 4, 8, 10, 12], 0)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, [101, 8518, 103, 104, 102, 8518], 2)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, [120, 122, 414, 214, -324, 415, 21517, 2123, 918, 8518, 21517], 0)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, [33, 615, 45, 21, 109, 121, 357, 1892], 4)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, [120, 122, 214, 218, 8518, 21517, 2123, 918, 2123, 122, 2123], 0)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, [100, 120, 121, 122, 214, 357, 8518, 21517, 918], 2)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, [120, 122, 414, 213, 357, 8518, 21517, 2123, 918, 2123, 21517, 2123], 1)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, [-2, 4, -324, 6, 7, 10, 12, 15, 6], 1)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, [63, -55, 84, 83, 75, -56, 214, 13, 63], 2)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, [63, 24, 84, -57, -56, 24], 0)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, [120, 121, 122, 122, 214, 74, 357, 8518, 21518, 21517, 100, 918], 2)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, [1892, 121, 122, 214, 357, 21517, 8518, 21517, 100, 918], 2)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, [63, -55, 84, 83, 75, -55, 13, 84, 12, -55], 2)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, [63, -55, 84, 83, 75, -56, 13, 13, -55], 3)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, [1891, 109, 12, 103, 1892, 15, 17, 103], 6)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, [11, 93, 104, -55, 14, 16, 16], 2)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, [12, 415, 789, 14, 13, 15, 16, 13], 4)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, [615, 4, 5, 14], 0)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, [120, 122, 8519, 414, 214, -324, 8518, 21517, 2123, 918, 8518], 0)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, [-55, 84, 83, 12, 75, -56, 13, 12, -55, 63], 2)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, [11, -12, 93, 121, 109, 93, 11, -12, 93, -12, 121, 121], 9)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, [120, 121, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 21517, 918], 2)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, [15, 11, 14, 103, 14, 45, 455, 16, 103], 4)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, [33, 8, -4, 45, 21, -2, 121, 357, 1892, -2], 3)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, [120, 93, 414, 214, -324, 415, 21517, 918, 8518], 1)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, [100, 102, 103, 104, 102, 8518], 1)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, [123, 505, 122, 504, 789, 789, 111, 789, 504, 789, 122], 7)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, [-2, 4, 8, 14, 10, -324, 123, 103, 16, 10], 2)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, [101, 8518, 103, 102, 101], 3)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, [12, 1892, 15, 16, 1891, 1892], 2)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, [100, 102, 102, 103, 100, 102, 102, 102], 1)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, [-2, 4, 6, 8, 14, 10, 1892, 103, 15, 10, 103], 3)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, [-324, 4, 8, 11, 12, 6, 11, 12, 11], 3)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, [505, 8, -3, 504, 45, 21, -2, 121, 357, 1892, 21517], 3)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, [100, 102, 103], 1)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, [120, 122, 214, 8518, 21517, 2123, 918, 2123], 0)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, [11, -12, 93, -125, 10, 121, 109, 93, 11, 10], 6)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, [120, 122, 122, 214, 357, 8518, 21517, 2123, 918], 1)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, [100, 101, 102, -2, -122, 104, 103], 2)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, [101, 102, 102], 1)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, [11, -13, 93, 121, 109, 93, 11, -12, 93, -12, 121], 8)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, [-123, 456, 789, 111, 111, 456, 111], 4)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, [63, 24, 84, 75, 17, -56, 214, 13], 3)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, [99, 100, 101, 102, 103, 102, 21517], 3)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, [7, -125, 46, 1111, 109, -125], 2)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, [121, 120, 121, 122, 214, 358, 8518, 21517, 2123, 358, 357, 358], 3)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, [-2, 4, -324, 6, 8, 11, 12], 1)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, [-122, 456, 789, 456, 456, -122], 1)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, [-11, -12, 93, -125, 790, 1111, 109], 3)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, [100, 8518, 102, 103, 104, 102, 8518, 8518], 1)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, [788, 4, 6, 8, 14, 10, 12, 103, 15], 2)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, [120, 121, 122, 122, 214, 74, 357, 8518, 21518, 21517, 100, 918, 121], 3)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, [120, 122, 414, 214, 357, 8519, 21517, 918, 2123, 21517, 8518], 1)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, [63, -55, 84, 83, 75, -56, 214, 13, 214], 2)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, [100, 101, 918, 103], 2)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, [24, -57, 84, 75, 24, -56], 1)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, [-324, 4, 8, 11, 6, 11], 2)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, [123, 7, -125, 46, 1111, 109], 3)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, [63, -55, 84, 83, 75, -56, 13, 12, -55, 63, 63, 83], 2)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, [120, 122, 414, 214, 2122, 615, 8518, 21517, 2123, 918], 0)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, [63, -55, 84, 83, 75, -56, 13], 2)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, [124, 505, 122, 504, 789, 111, 789, 504, 789], 5)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, [100, 101, 101, 103, 104, 103], 4)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, [4, 122, 414, 122, 109, 615, 8518, 21517, 2123, 918], 1)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, [-2, 4, -324, 6, 8, 10, 11, 12, 15], 2)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, [12, 103, 14, 15, 16, 14], 2)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, [-2, 15, 75, -56, 214, -124, 14], 2)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, [102], 0)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, [120, 122, 122, 214, 74, 357, 8518, 21518, 21517, 100, 918, 121], 2)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, [789, 123, 789, 213, 111], 4)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, [-2, 4, -324, 6, 8, 11, 12, 11], 2)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, [919, 120, 122, 414, 109, 8518, 615, 8518, 21517, 2123, 918], 2)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, [63, -55, 121, 83, 75, -55, 13, 12, -55, 63, 63, 63], 3)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, [11, 12, 103, 63, 1892, 15, 15, 14, 16], 4)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, [120, 414, 214, 8518, 21517, 2123, 918, 414], 0)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, [120, 122, 414, 214, -324, 415, -13, 21517, 918, 8518, 21517, 414], 0)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, [456, 789, 456, 2123, 17, 456], 2)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, [-324, 1111, 7113, 63], 2)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, [-324, 456, 11, 7112, 1111], 2)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, [-122, 101, 102, 101, -122], 2)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, [100, 101, 7112, 21, 103, 21517, 102, 100], 2)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, [11, -12, 6, 121, 109, 93, 11, -12, 93, -12], 6)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, [-12, 93, 109, 108, 358, 109], 3)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, [24, -55, 84, 83, 75, -56, 13, 12, -55, 63, 63, 83], 2)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, [616, 4, 5, 14], 0)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, [104, 456, -123, 93, 456, 92, 110, 456], 1)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, [-122, 101, 102, 101, 7112], 2)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, [120, 214, 8518, 21517, 8, 918, 2123], 0)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, [99, 124, 101, 102, 103, 102, 21517], 3)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, [102, 102, 103, 104, 10, 100, 102, 102, 104], 1)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, [615, 4, 4, 5, 14], 0)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, [-2, 4, 6, 8, 10, 12, 1111, 15, 3, 10], 2)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [120, 414, 214, 357, 8519, 21517, 918, 2123, 21517, 8518], 1)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, [120, 122, 121, 214, 357, 8518, 21517, 2123, 415, 918], 2)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, [506, 102, 505, 789, 102, 123, 505, -13, 789], 5)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, [-2, 4, -324, 6, 6, 10, 12, 15, 6], 1)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [120, 121, 122, 214, 414, 8518, 21517, 2123, 918, 414], 1)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, [-123, 456, 357, 789, 456, -123], 2)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, [123, 505, 504, 789], 3)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, [789, 93, -125, 121, 109, 100, 111, -125, 11], 6)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, [102, 103, 104, 100, 102], 1)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, [-2, 4, 6, 8, 14, 10, 1892, 11, 103, 15, 10, 103], 4)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, [-123, 456, 789, 111, 111, 110, 456, 111, 789], 5)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, [46, 788, 4, 6, 8, 14, 10, 12, 103, 15], 2)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, [102, 505, 789, -13, 102, 102], 2)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, [-121, 101, 102, 101, 7112], 2)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, [-55, 84, 83, 75, -56, 13, 12, -56, 84, 63], 2)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, [789, 93, -125, 121, 109, 10, -125, 11, 121], 6)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, [-11, 93, -125, 790, 1111, 109, 1111], 4)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, [120, 122, 414, 357, 8518, 21517, 2123, 918], 1)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, [-122, 456, 92, 789, 456], 1)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, [120, 214, 357, 8518, 21517, 2123, 918, 2123, 21517], 1)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, [93, -126, 8517, -13, 109, 109], 3)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, [615, 4, 5, 14, 4], 0)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, [121, 505, 121, 214, 358, 8518, 21517, 2123, 358, 357, 358], 4)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, [11, -12, 93, 121, 109, 93, 11, 93, -12, 2123, 121, 11, 121, 93], 11)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, [11, -12, 93, 121, 109, 93, 11, -12, 93, -12, 121, 11, 93, 11], 11)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, [-2, 4, -324, 6, 8, 13, 12, 15, -324], 2)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, [11, -12, 93, 121, 109, 1111, 93, 11, -12, 93, -12, -12], 8)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, [100, 8518, 102, 103, 104, 102, 105, 64, 8518, 8518], 2)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, [63, 24, 84, 84, 75, -56, 214, 13], 2)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, [12, 415, 789, 13, -122, 15, 16], 3)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, [12, 103, 1892, 15, 15, 1892, 1892, 1892], 3)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, [-12, 93, -125, 121, 109, 10, -125, 11, 10], 4)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, [505, 8, -3, -13, 21, -2, 121, 357, 1892, -2], 3)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, [6, 100, 100, 102, 102, 104, 6, 100, 102], 0)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [63, -55, 121, 83, 75, -55, 13, 12, 63, 63, 63], 3)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, [120, 121, 122, 357, 8518, 21517, 100, 918, 121], 3)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, [120, 121, 122, 214, 357, 8518, 8518, 21517, 100, 918, 122], 2)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, [789, 123, 789, 789, 111, 789], 6)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, [-324, 1111, 17, 7113, 63, 7113], 4)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, [63, -55, 84, 83, 75, -56, 13, 123, 12, -55, 63, 63, 83], 3)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, [120, 122, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 357], 2)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, [120, 122, 414, 214, -324, 415, 21517, 918, 8518], 0)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, [505, 789, 102, 123, 505, -13, 789], 5)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, [789, 456, -123, 456, 789], 2)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, [120, 121, 414, 214, 357, 8518, 21517, 2123, 918, 2123, 21517, 918, 918], 2)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, [-122, 456, 789, 456, 456, -122, 456], 1)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, [8518, 103, 104, 102, 8518], 1)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, [-122, -123, 456, 789, 456], 1)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, [-2, 4, -324, 6, 8, 99, 12, 15, -324, 15], 3)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, [-2, 4, -324, 8, 99, 12, 15, -324, 15], 3)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, [789, 93, -125, 121, 109, 100, 111, -125, 11, 109], 7)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, [11, -12, 93, -125, 121, 615, 93, 11, -12], 5)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, [121, 120, 121, 122, 214, 357, 8518, 21517, 2123, 357, 8518], 4)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, [121, 505, 121, 214, 358, 21517, -121, 358, 357, 358, 358], 4)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, [123, 21517, 789, 12, 111, 789, 111, 21517], 5)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, [-2, 4, -1, 6, 8, 14, 10, 12, 15], 1)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, [120, 122, 101, 214, -324, 415, 21517, 2123, 918, 8518], 1)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, [100, 101, 102, 104, 102, 102, 102], 1)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, [104, 456, 93, 456, 111, 92, 456], 2)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, [-122, 456, 92, 789, 456, 456], 1)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, [120, 122, 414, 214, 21517, 415, 45, 357, 8518, 21517, 2123, 122, 918, 2123, 21517, 918, 21517, 45], 1)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, [120, 414, 214, 8518, 21517, 2123, 918, 920], 0)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, [15, 11, 12, 103, 14, 12, 16, 14], 3)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, [120, 122, 414, 109, 615, 8519, 21517, 2123, 918, 122], 1)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, [120, 122, 414, 214, -324, 2122, -13, 21517, 918, 8518, 21517, 414], 0)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, [93, -126, 8517, -13, 109], 2)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, [789, 92, -125, 121, 109, 10, -125, 11, 121], 5)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, [99, 100, 102, 102, 103, -56, 102, 21517], 2)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, [789, 92, -125, 121, 109, 10, -125, 11, 121, 109], 6)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, [100, 101, 21517, 102, 103, 21517], 2)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, [120, 105, 122, 414, 109, 615, 8519, 21517, 2123, 918, 122], 2)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, [100, 101, 102, 103, 102, 102, 102], 2)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, [-123, 11, 109, 789, 111, 11], 5)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, [455, 505, 122, 504, 789, 789, 111, 789, 112, 504, 122], 5)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, [12, 14, 16, 455], 0)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, [120, 122, 414, 214, 415, 357, 8518, 21517, 2123, 122, 2123, 21517, 8517, 918, 2123], 1)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, [788, 4, 8, 14, 10, 12, 103], 1)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, [63, -55, 84, 83, 75, 14, -56, 214, 13, 214], 2)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, [21517, 789, 12, 111, 111, 21517], 3)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, [-123, 456, 357, 789, 456, 109], 3)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, [789, 93, -125, 121, 109, 10, -125, 11, 11], 6)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, [-2, 4, 6, 100, 14, 10, 1892, 103, 15, 10, 103], 3)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, [100, 3, 102, 103, 103], 2)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, [63, -55, 84, 83, 75, -56, 13, 13, 16, -55, 84], 3)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, [120, 414, 214, 8518, 21517, 2122, 918, 414], 0)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, [4, 6, 8, 14, 10, 123, 103, 15, 10, 63, 8], 3)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, [11, 12, 13, 14, 15, 16, 16, 14], 3)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, [-12, 93, -125, -125, 11, 121, 109, 10, 11, 11], 6)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, [121, 122, 122, 214, 357, 8518, 21518, 21517, 100, 918], 2)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, [615, 4, 3, 5, 14], 0)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, [21517, 789, 12, 111, 111, 21517, 789], 4)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, [63, -55, 83, 75, -56, 13, 13], 3)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [100, 101, 21517, -4, 102, 103, 21517], 2)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, [456, 789, 457, 75, 2123, 17, 456], 3)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, [-324, 1111, 358, 63], 1)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, [121, 504, 121, 122, 214, 357, 8518, 21517, 2123, 918, 358, 357, 358, 357, 214], 5)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, [120, 93, 414, 214, -324, 415, 918, 8518], 1)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, [83, 120, 122, 414, 214, 357, 8518, 21517, 918, 2123, 21517, 21517], 1)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, [21516, 100, 101, 102, 103, 21517, 104, 104], 2)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, [506, 102, 505, 104, 789, 102, 123, 505, -13, 789], 5)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, [102, 8518, 103, 104, 102, 918, 8518], 1)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, [63, -55, 84, 83, 75, -56, 13, 12, 63, 63], 2)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, [-2, 4, 6, 100, 14, 10, 1892, 103, 15, 15, 10, 103], 4)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, [-324, 110, 8, 11, 12, 6, 11, 12, 11], 3)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, [789, 93, -125, 122, 109, 100, 111, -125, 11], 5)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, [64, 24, 112, 84, -121, 75, -56, 214, 13], 2)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [615, 4, 6, 5, 505, 12, 6, 12, 6, 6, 12], 1)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [24, -55, 84, 83, 75, -56, 13, 12, -55, 63, 63, 83, 13], 3)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 91, 92, 93, 94, 95, 96, 97, 98, 99], 15)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, [0], 0)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, [11], 1)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [-1], 0)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [-11], 0)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, [20, 30, 40], 0)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, [21, 31, 41], 1)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, [19, 29, 39], 2)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, [110, 130, 150], 0)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, [111, 131, 151], 3)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, [33, 1111, 7113], 3)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, [63, 24, 84, 75, -56, 75, 13], 3)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, [63, 24, 15, 84, 75, -56, 13], 3)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, [63, 15, 84, 75, -56, 13], 3)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, [-324, 456, 1111, 120], 1)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, [63, 24, 15, 103, 84, 75, -56, -12], 3)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, [123, 505, 789, 111, 111], 5)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, [-324, 456, 1111], 1)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, [11, 12, 13, 14, 15, 16, 11], 4)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, [63, 24, 84, 75, -56, 10], 1)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, [-123, 456, 789, 112], 1)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, [-124, 789, 112], 1)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, [-123, 456, 789, 24, 112], 1)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, [33, 5, -2, -3, 45, 6, 109, 121, 357, 1892, 6], 4)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, [33, -2, -3, 45, 21, 109, 121, 357], 4)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, [12, 13, 14, 15, 16, 11], 3)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, [-124, 789, 113, 112], 2)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, [456, 1111, 120], 1)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, [63, 76, 24, 84, 75, -56, 10], 1)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, [63, 24, 84, 75, -56, 13, 84], 2)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 2123, -12, 918], 1)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, [32, -2, -3, 45, 21, 109, 121, 357], 3)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, [-123, 456, 789, 111, -123, -123], 2)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, [63, 15, 84, 75, 16, -56, 13], 3)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, [33, 7113], 2)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, [32, 76, 24, 84, 75, -56, 10, 75], 2)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, [33, -2, -3, 45, 21, 109, 122, 357, 1892], 3)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, [11, -12, 93, -125, -125, 109], 3)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, [33, 5, -2, 14, -3, 45, 6, 109, 121, 357, 1892, 6], 4)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, [11, 12, 13, 14, 15, 16, 12], 3)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, [32, 76, 24, 84, 75, -56, 10, 75, 84], 2)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, [63, 24, 84, 75, 45, 76, 75, 13, 75], 4)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, [63, 15, 84, 75, -56, 21, 13, 15], 4)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, [75, 112, 112], 1)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, [-124, 789, 113, 112, 112, 789], 3)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, [63, 24, 84, 615, 75, -56, 13], 2)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, [32, -2, -3, 45, 20, 21, 109, 121, 357], 3)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, [-123, 456, 788, 111, -123], 1)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, [63, 76, 24, 84, 75, -56, 10, 505, -56], 2)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, [63, 76, 24, 84, 75, -56, 10, -56, 10], 1)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, [-124, 789, 113, 615, 14, 112], 2)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, [24, 84, 75, -56, 10, 10, -56], 1)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, [63, 24, 84, 74, -56, 13, 84], 1)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, [32, 76, 24, 75, -56, 10, 75, 84], 2)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, [24, 84, 75, 10, 10, -56, 24], 1)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, [63, 24, 84, 75, 45, 76, 75, 13, 74], 3)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, [11, -12, 93, -125, 100, 109], 3)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, [63, 15, 84, 75, 75, -56], 3)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, [456, 789, 120], 1)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, [24, 15, 84, 75, -56, 13], 3)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, [63, 76, 24, 84, 75, -56, 10, 76], 1)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, [63, 15, 84, 75, -56, 13, -56], 3)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, [63, 15, 84, 75, 21, 13, 15], 4)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 918, 615], 0)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, [-124, 789, 113, 14, 112], 2)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, [21517, 100, 101, 102, 103, 104], 2)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, [-124, 789, 113, 615, 112], 2)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, [24, 15, 84, 20, -56, 13, 24, -56], 2)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, [32, 76, 24, 84, 75, 10, 75], 2)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, [24, 83, 84, 75, 10, 10, -56, 24], 1)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, [24, 84, 75, -56, 10, 24, 10, -56, 24], 1)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, [76, 32, 76, 24, 84, 75, 10, 1111, 75], 3)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 918, 6, 615], 0)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, [100, 101, 24, 103, 104], 2)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, [100, -124, 456, 101, 102, 103, 104], 2)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, [120, 122, 414, 21517, 615, 122, 615, 218, 8518, 21517, 2123, 918, 6, 615], 0)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, [11, -12, 93, -124, 214, 109], 3)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, [33, 5, -2, -3, 45, 6, 121, 357, 1892, 6], 3)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, [63, 24, 75, -56, 13, 84], 2)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, [-124, 789, 615, 14], 1)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, [120, 122, 93, 414, 214, 615, 33, 218, 8518, 21517, -12, 918], 2)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, [120, 122, 414, 8518, 214, 615, 218, 8518, 21517, 213, 918], 0)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, [63, 15, 84, 75, 16, 14, -56, 13], 3)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, [-123, 456, 789, 112, -123, -123], 1)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, [120, 122, 414, 214, 615, 615, 218, 74, 21517, 2123, 918, 6, 615], 0)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, [-12, 76, 24, 84, 75, 11, -56, 10, -56, 10], 2)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, [63, 15, 84, 75, 85, 13, -56], 3)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, [24, 84, 75, 23, -56, 10, 24, 10, -56, 8518, 24], 1)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, [100, 101, 24, 103, 104, 103], 3)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, [33, 1110, 7113], 2)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, [24, 84, 615, 75, -56], 1)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, [33, 5, -2, 14, -3, 45, 109, 121, 357, 1892, 6], 4)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, [32, 76, 76, 24, 84, 75, 10, 75], 2)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, [-124, 113, 615, 112], 1)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, [120, 122, 414, 21517, 615, 122, 615, 218, 8518, 21517, 2123, 918, 6, 615, 615, 2123], 0)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, [456, 111], 1)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, [120, 122, 414, 214, 615, 615, 218, 8518, 121, 2123, 918, 6, 615], 1)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, [33, 5, 5, -2, 14, -3, 45, 6, 109, 20, 121, 357, 1892, 6], 4)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 7, 6, 615], 0)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, [63, 24, 76, 15, 84, 75, -56, 13, 75], 4)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, [120, 456, -123, 788, 111, -122], 1)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, [120, 5, 93, 414, 214, 615, 33, 218, 8518, 21517, -12, 918], 2)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, [63, 24, 75, 45, 76, 75, 13, 74], 3)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, [33, -3, -12, -3, 45, 21, 109, 121, 357, 1892], 4)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, [100, 101, 24, 103, 100], 2)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, [11, 12, 15, 16], 2)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, [24, 84, 75, -56, 10, 24, 84, 10, -56, 24], 1)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, [32, -2, -2, -3, 45, 21, 109, 121, 357], 3)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, [32, -2, -2, -3, 45, 21, 109, 121, 357, 109], 4)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, [32, -2, -2, -3, -324, 45, 21, 109, 121, 357, 109], 4)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, [24, 84, 75, -56, 10, 24, 10, 24], 1)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, [120, 122, 414, 214, 615, 615, 218, 8518, 121, 2123, 918, 6, 615, 6], 1)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, [63, 24, 75, -56, 7113, 13, 84], 3)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, [120, 122, 414, 8518, 120, 214, 615, 218, 8518, 21517, 213], 0)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, [63, 24, 84, 85, 615, 75, -56, 13, 615], 2)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, [33, -2, -3, 21, 109, 123, 1892], 3)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 918, 6, 111, 615], 1)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, [63, 24, 75, -12, -56, 13, 84], 2)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, [63, 15, 84, 75, 85, -56, 75], 3)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, [-124, 789, 113, 112, 112, 122, 789], 3)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, [63, 15, -125, 75, -56, 21, 13, 15], 4)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, [63, 24, 84, -12, 615, 75, -56, 13, 615], 2)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, [24, 84, 75, -56, 10, 10, -56, -56], 1)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, [24, 84, 75, -56, 21, 24, 84, 10, -56, 24], 1)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, [84, 75, -56, 10, 24, 10, -56, 24], 1)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, [32, 76, 113, -56, 10, 75, 84], 2)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, [11, 12, 13, 14, 15, 16, 101, 12], 4)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, [-324, -122, 456, 1111, 120], 1)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, [-12, 77, 24, 84, 75, 11, -56, 10, -56, 10, 76], 3)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, [120, 122, 414, 214, 615, 615, 218, 74, 21517, 2123, 918, 6, 615, 918], 0)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, [-324, 119, 456, 120], 1)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, [84, 63, 24, 84, 75, -56, 75, 13], 3)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, [63, 7113, 121, 84, 615, 75, -56, 122], 3)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, [-123, -324, 456, 789, 112, -123, -123], 1)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, [24, 84, -56, 10, 24, 10, 9, -56, 24, 24], 0)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, [63, 24, 75, 76, 75, 13, 74], 3)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, [63, 85, 76, 24, 84, 75, -56, 10], 1)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, [-324, 1111, 1110, 1111, 7113, 1111], 4)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, [32, 76, 24, 84, 75, -56, 10, 24, 75, 7113, 84], 3)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 103, 2123, -12, 918, 414], 2)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, [33, -3, 45, 21, 109, 121, 357, 1892, 45], 4)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, [75, 112], 1)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, [33, 5, -2, -3, 45, 6, 109, 121, 357, 6], 4)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, [63, 15, 84, 12, 75, -56, 13], 3)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, [32, 76, 24, 84, 75, 113, 75], 3)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, [-324, 456, 10, 1111, 7113, 7113], 3)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, [-124, 789, 113, 14, 112, 789], 3)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, [33, 15, 5, -2, -3, 45, 6, 109, 121, 357, 1892, 6, -2], 5)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [63, 75, -56, 13, 84], 2)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, [32, 76, 24, 84, 75, -56, 10, 24, 75, 7113, 83, 84, 76], 3)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 918, 615, 615], 0)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, [24, 84, 75, -56, 10, 24, 9, 24], 1)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, [-124, 789, 113, 615, 14, 112, 113], 3)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, [63, 24, 84, 75, -56, 76, 10], 1)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, [63, 24, 104, 75, 45, 76, 75, 13, 74], 3)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, [24, 84, 75, -56, 10, 10, 24, 24], 1)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, [63, 76, 24, 84, 32, 104, -56, 10], 0)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, [63, 24, 104, 75, 45, 76, 75, 13, 75], 4)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, [616, 63, 24, 84, 615, 75, -56, 13, 615], 2)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, [24, 84, 75, -56, 10, 10, -56, -3], 1)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, [-56, -123, 456, 75, 112], 1)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, [63, -123, 75, -56, 13, 84], 2)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, [-123, 456, 790, 111], 1)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 2123, 614, -12, 918], 1)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, [-124, 113, 112, 112, 122, 789], 2)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, [-324, -122, 101, 1111, 120], 2)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, [32, 83, 24, 75, -56, 10, 75, 84], 2)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, [-124, 113, 112, 112, 122, 789, 113], 3)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, [85, 75, -56, 9, 24, -56, 24, -56], 1)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, [33, 5, -2, -3, 45, 33, 6, 109, 121, 357, 1892, 6, 121], 6)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, [100, 101, 24, 100], 1)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, [15, 75, -56, 21, 13, 15, -56], 4)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, [15, 84, 75, 8518, -56], 2)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, [-124, 113, 112, 615, 112], 1)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, [32, -2, -3, 45, 20, 21, 109, 121, 357, -2], 3)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, [-124, 113, 789, 112, 112, 122, 789], 3)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, [84, 63, 24, 84, 75, -56, 75, 13, 63], 3)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, [32, -3, 109, 45, 20, 21, 63, 357], 2)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, [33, 5, -2, -3, 45, 6, 109, 122, 357, 6], 3)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, [24, 84, 75, -56, 10, 10, 24, 24, 75], 2)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, [32, -2, -3, 45, 21, 109, 218, 357], 2)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, [20, 76, 24, 84, 75, -56, 10, -56, 64, 10], 1)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, [101, 1110, 7113], 2)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 2123, 614, -12], 1)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, [10, 12, 14, 13, 14, 15, 16], 2)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, [-124, 113, 112, 112, 122, 789, 113, 112], 3)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, [32, 83, 24, 75, -56, -56, 75, 84], 2)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, [33, -3, 45, 21, 109, 121, 357, 1892, 45, 45], 4)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, [24, 15, 84, -56], 1)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, [616, 63, 24, 84, 615, 75, -56, 13, 615, 615], 2)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, [63, 24, 75, 76, 75, 77, 13, 74, 75], 5)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, [63, 84, 75, -56, 75, 13], 3)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, [120, 122, 613, 414, 214, 615, 33, 218, 8518, 21517, 2123, 614, -12], 1)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, [24, 14, 75, -56, 10, 10, 24, 24], 1)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, [84, 75, -56, 21, 24, 84, 10, -56, 24], 1)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, [100, -324, -122, 456, 218, 1111, 120], 1)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, [120, 122, 414, 8518, 214, 615, 218, 8518, 21517, 213], 0)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, [24, 104, 75, 45, 76, 75, 13], 3)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, [11, 21517, -12, 93, -125, 121, 109], 4)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, [-324, 456, 10, 1111, 7113, 7113, 7113, 7113], 5)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, [15, 84, 75, 21, 13, 15], 4)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, [63, 15, 84, 11, 23, 14, -56], 2)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, [456, 455, 1111, 456], 1)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, [63, 15, 505, 23, 14, -56], 2)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, [33, -3, -12, -3, 45, 21, 108, 121, 357, 1892, 213], 3)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, [24, 84, 615, 75, -56, -56, -56], 1)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, [15, 63, 15, 505, 23, 14, -56], 3)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, [-324, 1111, 1110, 1111, 613, 7113, 8], 3)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, [24, 84, 75, -56], 1)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, [455, 15, 84, 75, 21, 13], 3)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, [75, 33, 5, -2, -3, 614, 6, 109, 121, 357, 6], 5)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, [615, 616, 63, -56, 24, 84, 615, 75, -56, 13, 615, 614], 2)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, [21517, 103, 100, 101, 102, 103, 104], 3)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, [63, 15, 84, 75, -56, 14, -56, 84], 2)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, [-324, -122, 456, 63, 120], 0)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, [33, 5, -2, 21, -3, 45, 6, 121, 357, 1892, 6, 45], 3)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 918, 6, 111, 615, 6], 1)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, [33, -12, -3, 45, 21, 109, 121, 357, 1892], 4)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, [24, 84, 75, 21517], 1)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, [32, -3, -12, -3, 45, 21, 121, 357, 1892], 2)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, [-124, 790, 789, 113, 14, 112], 2)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, [-124, 789, 112, 112], 1)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, [-324, -122, 101, 1111, 120, 101], 3)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, [63, 15, 84, 11, -56], 2)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, [-123, 456, 790, -56, 111], 1)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, [15, 75, -56, 24, 13, 15, -56], 4)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, [33, 456], 1)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, [-124, 113, 112, 112, 122, 789, 789, 789], 4)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, [33, 1111, 7113, 1111], 4)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, [1110, 7113], 1)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, [120, 122, 214, 615, 33, 218, 8518, 21517, 2123, 614, -12, 918], 1)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, [120, 122, 414, 21517, 615, 122, 2122, 615, 218, 8518, 21517, 2123, 918, 6, 615], 0)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, [108, 63, 121, 84, 75, -56, 122], 2)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, [32, 76, 24, 84, 75, 11, 75], 3)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, [15, 84, -57, 8518, -56], 1)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, [24, -57, 84, 75, -56, -56], 1)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, [21517, 103, 100, 101, 102, 103, 104, 21517], 3)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, [63, 85, 76, 24, 24, 84, 75, -56, 10], 1)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, [63, 24, 84, 615, 75, -56, 614, 13, 13], 3)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, [24, 84, 75, -56, 10, 10, 24, 24, 75, 24], 2)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, [10, 12, 14, 13, 7113, 15, 16], 3)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, [24, 84, 108, -56, 10, 10, -56], 0)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, [33, 5, -2, -3, 45, 6, 121, 357, 1892, 6, -3], 3)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, [-123, 456, 789, 111, -123, -123, -123], 2)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, [-124, 789, 113, 113], 3)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, [11, 12, 13, 14, 15, 16, 101, 12, 12], 4)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, [456, 1111, 7113, 1111], 3)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, [11, 13, 12, 13, 14, 12, 16, 12], 3)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, [33, 5, -2, -3, 45, 33, 6, 109, 121, 357, 1892, 6, 121, -2], 6)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, [-124, 789], 1)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, [790, -124, 789], 1)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, [15, 75, 75, -56, 21, 13, 15, -56], 5)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, [24, 15, 84, 20, -56, 12, 24, -56], 1)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, [120, 122, 93, 414, 214, 615, 33, 218, 8518, 21517, -12, 918, 214], 2)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, [120, 122, 615, 33, 218, 8518, 21517, 2123, 614, 918], 1)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, [-324, 456, 10, 7113, 7113, 7113, 7113], 4)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, [63, 76, -56, 13, 84], 1)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [63, 24, 84, -12, 614, 615, 75, -56, 13, 615], 2)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, [-124, 789, 113, 616, 14, 112], 2)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, [63, 24, 84, 615, -56, 10], 0)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, [-3, -123, 456, -124, 789, 112], 1)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, [33, 5, -2, -3, 45, 6, 109, 122, 32, 6], 2)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, [11, 76, 93, -124, 214, 109], 3)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, [-324, 456, 10, 1111, 7113, 7113, 7113, 7113, 7113], 6)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, [32, -2, -2, -3, 45, 21, 109, 121, 357, -2], 3)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, [62, 15, 505, 23, 14, -56, 23, -56], 2)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, [120, 122, 414, 21517, 615, 122, 615, 218, 8518, 21517, 2123, 790, 6, 615, 615], 0)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, [-124, 789, 113, 615, 14, 112, 113, 789], 4)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, [-124, 789, 113, 615, 14, 120, 789, 113, 789, 789], 6)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, [113, -123, 456, 790, -56, 111], 2)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, [63, 24, 75, -12, 77, -56, 13, 84], 3)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, [120, 122, 414, 214, 5, 615, 615, 218, 74, 21517, 2123, 918, 6, 615], 0)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, [110, -123, 456, 788, 111, -123], 1)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, [32, 76, 113, 10, 75, 84], 2)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, [120, 122, 414, 21517, 615, 122, 2122, 615, 218, 8518, 21517, 918, 6, 615], 0)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, [24, 23, -57, -57, 84, -56, -56], 0)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, [32, 83, 24, -56, -56, 75, 84], 1)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, [-124, 113, 615, 113, 112], 2)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, [-324, 456, 10, 1111, 7113, 7113, 7113, 10], 4)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 2123, 121, 614, -12, 918], 2)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, [32, 24, 84, 75, 113], 2)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, [-123, 456, 789, 24, 112, 112], 1)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, [63, 24, 85, 84, 25, -2, 75, -56, 13], 2)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, [63, 15, 84, 75, 21, 14, 15], 3)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [456, 1111, 7113, 1111, 1111], 4)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, [-123, 788, 111, -123], 1)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [120, 122, 615, 33, 218, 8518, 21517, 2123, 614, 918, 218], 1)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [63, 24, 84, 75, -56, 10, 76], 1)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, [24, 84, 75, -55, 10, 24, 10, -57, 24], 1)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, [-123, 111], 1)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, [24, 108, -56, 10, 10, -56, 10], 0)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, [33, 15, 5, -2, 62, 45, 6, 109, 121, 1892, 6, -2], 4)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, [790, 24, 23, -57, -56, 84, -56, -56], 0)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, [63, 75, -56, 13, 84, 84], 2)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, [24, 84, 75, -56, 10, 10, -56, 74], 1)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, [-123, 456, 789, 24, 112, -123], 1)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, [32, 83, 24, -56, 10, 75, 84], 1)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, [16, 32, 76, 24, 84, 75, -56, 10, 75, 84], 2)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, [33, 5, 5, -2, 14, -3, 45, 6, 109, 20, 121, 357, 1892, 6, 5], 4)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, [63, 24, 75, -12, 77, -56, 13], 3)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, [32, 76, 24, 84, 75, 10], 1)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, [24, 84, 75, -56, 10, 24, 84, 615, 10, -56, 24], 1)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, [33, -2, -3, 45, 4, 21, 109, 121, 357], 4)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, [120, 122, 93, 414, 214, 615, 33, 218, 20, 8518, 21517, -12, 918, 33], 3)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, [63, 24, 84, 75, -56, 10, 10, 63], 1)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, [11, 9, -12, 93, -125, 121, 109], 4)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, [-124, 789, 113, 615, 14, 112, 113, 112], 3)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, [24, 84, 75, -56, 10, 10, 24], 1)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, [63, 85, 76, 24, 24, 84, 75, -56, 10, 84], 1)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, [790, 24, 23, -56, 84, -56, -56], 0)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, [16, 32, 76, 24, 84, 75, -56, 75, 84], 2)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, [505, 789, 111, 505], 4)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, [-124, 113, 789, 113, 14], 3)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, [63, 15, 84, 75, 85, 13], 3)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, [33, 5, -2, -3, 76, 45, 6, 109, 121, 357, 1892, 6], 4)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, [-123, 456, 789, 112, -123, 112], 1)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, [63, 76, 13, 84], 1)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, [-124, 114, 789, 113, 615, 14, 112], 2)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 2123, 918, 6, 111, 6], 1)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, [32, 83, 24, -55, -56, -56, 75, 84], 1)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, [120, 122, 214, 615, 615, 218, 8518, 21517, 2123, 918, 615], 0)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, [32, 24, 84, 112], 0)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, [63, 15, 84, 75, 75, -57], 3)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, [63, 24, 84, 75, -56, 76, 10, 10, 24], 1)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, [4, 6, 8, 12, 15], 1)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, [63, 15, 11, 23, 14, -56], 2)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, [63, 24, 75, 45, 76, 75, 13, 74, 76], 3)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, [15, -56, 75, -56, 21, 1892, 15, -56, -56], 3)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, [21517, 103, 100, 101, 102, 103, 104, 21517, 103], 4)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, [120, 122, 414, 8518, 215, 615, 218, 8518, 21517, 213], 0)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, [63, 84, 75, 85, -56, 75, 77], 3)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, [63, 24, 84, 615, 75, -56, 614, 75, 13, 614], 3)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 103, 2123, -12, 918, 414, 615], 2)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, [616, 63, 24, 84, 615, 75, -56, 13, 615, 615, 24], 2)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, [123, 505, 789, 111, 111, 505], 6)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, [10, 12, 14, 13, 7113, 15, 16, 12], 3)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, [11, 12, 13, 12, 14, 15, 16, 11], 4)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, [63, 15, 84, 93, 16, -56, 13], 3)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, [120, 456, 101, 788, -122], 1)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, [32, -2, -3, 45, 21, 109, 121, 357, -3], 3)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, [32, -2, -3, 45, 21, 109, 218, 357, -2], 2)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, [84, -56, 75, -56, 10, 24, 10, -56, 24], 1)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, [122, 108, 63, 121, 123, 84, 75, -56, 122], 3)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, [63, 24, 85, 84, 25, 75, -56, 13], 2)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, [615, 616, 63, -56, 24, 84, 84, 615, 76, -56, 13, 615, 614], 1)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, [15, 75, -56, 21, 32, 15, -56, 75], 4)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, [63, 24, 76, 75, 77, 13, 74, 75], 4)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, [63, 15, 84, 75, -56, 21, 13, 64, 15, 13, 13, 13], 7)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, [120, 122, 414, 214, 615, 615, 218, 8518, 21517, 1111, 918, 615, 615], 1)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, [-123, 456, 789, 111, -123, -122, -123, 789], 3)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, [63, 24, 84, 75, -56, 10, 10], 1)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, [21517, 103, 100, 101, 102, 103, 6, 21517, 103], 4)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, [63, 24, 84, 75, 45, 76, 75, 74], 2)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, [31, 76, 24, 84, 75, -56, 10, 74], 2)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, [11, 12, 13, 12, 918, 15, 16, 11], 4)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, [-56, 456, 75, 112], 1)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, [33, -3, 357, 21, 109, 121, 357, 1892, 45], 5)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, [11, 615, 93, 214, 109, 109], 4)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, [63, -56, 13, 84], 1)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, [12, 15, 16], 1)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, [63, 76, 24, 63, 84, 75, -56, 10, 10], 1)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, [32, 24, 84, 75, 11, 75], 3)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, [100, 101, 24, 103, 103], 3)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, [32, 76, 84, 75, -56, 10, 24, 75, 7113, 84, 32], 3)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, [11, -12, 93, -125, -125, 109, -125], 3)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, [63, 84, 75, -56, 10, 76], 1)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, [120, 122, 414, 21517, 615, 122, 2122, 615, 218, 21517, 2123, 918, 6, 616], 0)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, [-123, 456, 789, 112, -123], 1)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, [4, -2, -3, 45, 6, 121, 357, 1892, 6, -3, 6], 2)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, [31, 84, 75, -56, 64, 74], 2)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, [100, 15, 101, 102, 5, 103, 104], 3)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, [614, 62, 101, 24, 100, 100], 1)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, [33, 5, -2, -3, 455, 45, 6, 109, 121, 357, 1892, 6], 4)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, [33, 5, -2, -3, 6, 1892, 121, 357, 1892, 6], 3)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, [24, 83, 84, 75, 10, -56, 24], 1)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, [100, 24, 103, 103], 2)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, [84, -56, 75, -56, 10, 24, 10, -56, 24, 10], 1)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, [24, 84, -56, 10, 24, 10, 9, -56, 11, 24, 24], 1)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, [26, -324, 1111, 7113], 2)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, [-124, 789, 112, 112, -124], 1)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, [789, -124, 789, 112], 2)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, [-324, -122, 101, -324, 1111, 120, 101], 3)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, [120, 122, 414, 214, 615, 33, 218, 8518, 21517, 64, 614, -12], 1)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, [63, 24, 84, -12, 614, 615, 75, -56, 83, 13, 615], 2)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, [-325, -324, 101, 1111, 120], 2)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, [84, 63, 14, 24, 84, 75, -56, 75, 13, 63, 24], 3)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, [-324, 456, 10, 7113, 7113, 7113, 4], 3)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, [62, 15, 84, 75, 75, -57], 3)
    puts "ok 992 HEP_OK_TOKEN"
  end
end
