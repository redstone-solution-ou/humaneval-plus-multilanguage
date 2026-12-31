require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
      got = fib(n)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, 10, 55)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 1, 1)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 8, 21)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 11, 89)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 12, 144)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 0, 0)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 0, 0)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 1, 1)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 16, 987)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 2, 1)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 17, 1597)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 15, 610)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 14, 377)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 63, 6557470319842)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 64, 10610209857723)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 13, 233)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 3, 2)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 71, 308061521170129)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 72, 498454011879264)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 70, 190392490709135)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 35, 9227465)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 62, 4052739537881)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 69, 117669030460994)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 36, 14930352)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 34, 5702887)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 61, 2504730781961)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 67, 44945570212853)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 4, 3)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 5, 5)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 66, 27777890035288)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 65, 17167680177565)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 74, 1304969544928657)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 73, 806515533049393)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 75, 2111485077978050)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 44, 701408733)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 28, 317811)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 18, 2584)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 6, 8)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 45, 1134903170)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 68, 72723460248141)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 29, 514229)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 7, 13)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 27, 196418)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 86, 420196140727489673)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 60, 1548008755920)
    puts "ok 44 HEP_OK_TOKEN"
  end
end
