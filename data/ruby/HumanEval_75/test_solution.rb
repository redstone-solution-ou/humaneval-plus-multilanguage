require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, a, expected)
      got = multiply_prime?(a)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, 5, false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 30, true)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 8, true)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 10, false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 33, false)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 49, false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 77, false)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 91, false)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 99, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 6, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 90, false)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 98, true)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 25, false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 21, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 48, false)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 20, true)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 22, false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 32, false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 26, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 78, true)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 19, false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 47, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 31, false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 29, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, -98, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, -37, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, -38, false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 28, true)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 18, true)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 23, false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, -92, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, -2, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 57, false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, -99, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 58, false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 56, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, -1, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 92, true)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 1, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, -80, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 34, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, -75, false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, -100, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, -95, false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 16, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, -94, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 17, false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 59, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, -7, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 93, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, -82, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, -15, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, -81, false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, -96, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, -74, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 2, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 3, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 7, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 97, false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 42, true)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, -101, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 43, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 44, true)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 45, true)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, -56, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 60, false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, -55, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 46, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 62, false)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 55, false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 61, false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 41, false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 40, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, -57, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 63, true)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, -102, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 52, true)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, -72, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, -97, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 94, false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 12, true)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 89, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 53, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 0, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 64, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, -58, false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 65, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, -71, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 95, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 35, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, -70, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 96, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, -59, false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 15, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, -33, false)
    puts "ok 94 HEP_OK_TOKEN"
  end
end
