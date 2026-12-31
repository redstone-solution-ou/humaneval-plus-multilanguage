require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
      got = car_race_collision(n)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, 2, 4)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 3, 9)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 4, 16)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 8, 64)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 10, 100)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 5, 25)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 6, 36)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 12, 144)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 15, 225)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 20, 400)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 1, 1)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 25, 625)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 7, 49)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 100, 10000)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 500, 250000)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 24, 576)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 101, 10201)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 14, 196)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 99, 9801)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 23, 529)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 19, 361)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 47, 2209)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 48, 2304)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 46, 2116)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 26, 676)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 499, 249001)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 27, 729)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 98, 9604)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 28, 784)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 18, 324)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 45, 2025)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 498, 248004)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 13, 169)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 102, 10404)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 11, 121)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 17, 289)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 501, 251001)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 68, 4624)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 21, 441)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 30, 900)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 10000, 100000000)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 987654, 975460423716)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 1000, 1000000)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 1002, 1004004)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 97, 9409)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 9999, 99980001)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 987653, 975458448409)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 22, 484)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 29, 841)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 10001, 100020001)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 16, 256)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 31, 961)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 9998, 99960004)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 89, 7921)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 44, 1936)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 9997, 99940009)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 1003, 1006009)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 83, 6889)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 43, 1849)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 84, 7056)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 100000, 10000000000)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 1000000000, 1000000000000000000)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 59, 3481)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 58, 3364)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 999, 998001)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 987652, 975456473104)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 998, 996004)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 57, 3249)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 997, 994009)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 996, 992016)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 56, 3136)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 9, 81)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 55, 3025)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 92, 8464)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 50, 2500)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 42, 1764)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 54, 2916)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 53, 2809)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 87, 7569)
    puts "ok 78 HEP_OK_TOKEN"
  end
end
