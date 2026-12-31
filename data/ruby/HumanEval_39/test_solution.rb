require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = prime_fib(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 1, 2)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 2, 3)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 3, 5)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 4, 13)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 5, 89)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 6, 233)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 7, 1597)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 8, 28657)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 9, 514229)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 10, 433494437)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 11, 2971215073)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 12, 99194853094755497)
    puts "ok 11 HEP_OK_TOKEN"
  end
end
