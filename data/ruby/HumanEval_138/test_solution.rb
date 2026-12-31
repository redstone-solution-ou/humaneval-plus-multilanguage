require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = equal_to_sum_even?(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 4, false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 6, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 8, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 10, true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 11, false)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 12, true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 13, false)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 16, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 20, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 22, true)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 24, true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 30, true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 36, true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 40, true)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 42, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 48, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 50, true)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 28, true)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 41, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 21, false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 39, false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 23, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 25, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 35, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 19, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 49, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 51, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 52, true)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 47, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 37, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 34, true)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, -79, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 29, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 53, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 57, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 56, true)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, -2, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 0, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 2, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 5, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 9, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 15, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 27, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 100, true)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 105, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, -3, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 76, true)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 101, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 98, true)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 3, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 97, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 7, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 1, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 99, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, -50, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 102, true)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, -71, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, -1, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, -72, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, -27, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 104, true)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 96, true)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, -26, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, -39, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, -55, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, -29, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, -66, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 14, true)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, -42, false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 77, false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, -38, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, -30, false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, -25, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, -34, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 78, true)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 103, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, -65, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, -49, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, -18, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, -7, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 75, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, -37, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, -73, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, -51, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 106, true)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 64, true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, -52, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, -8, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, -6, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, -10, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 107, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 26, true)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 18, true)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 108, true)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 109, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 17, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 110, true)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 31, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, -98, false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, -87, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, -5, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, -40, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, -88, false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, -4, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 55, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, -86, false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 32, true)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 54, true)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, -68, false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, -90, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, -91, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, -78, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, -80, false)
    puts "ok 112 HEP_OK_TOKEN"
  end
end
