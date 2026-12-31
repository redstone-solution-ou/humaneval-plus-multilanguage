require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
    got = fibfib(n)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, 2, 1)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 1, 0)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 5, 4)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 8, 24)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 10, 81)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 12, 274)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 14, 927)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 20, 35890)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 0, 0)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 15, 1705)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 23, 223317)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 21, 66012)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 25, 755476)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 13, 504)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 19, 19513)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 57, 222332455004452)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 22, 121415)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 24, 410744)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 56, 120879712950776)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 18, 10609)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 0, 0)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 1, 0)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 58, 408933139743937)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 11, 149)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 26, 1389537)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 60, 1383410902447554)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 4, 2)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 59, 752145307699165)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 16, 3136)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 27, 2555757)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 28, 4700770)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 3, 1)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 17, 5768)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 61, 2544489349890656)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 62, 4680045560037375)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 29, 8646064)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 30, 15902591)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 31, 29249425)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 32, 53798080)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 48, 922906855808)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 47, 501774317241)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 46, 272809183135)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 55, 65720971788709)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 49, 1697490356184)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 50, 3122171529233)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 51, 5742568741225)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 52, 10562230626642)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 53, 19426970897100)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 54, 35731770264967)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 33, 98950096)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 73, 3814116544533214284)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 34, 181997601)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 63, 8607945812375585)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 45, 148323355432)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 72, 2073693258389777176)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 98, 15762679542071167858843489)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 100, 53324762928098149064722658)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 97, 8569995677610263592944752)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 71, 1127444240280152749)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 43, 43844049029)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 9, 44)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 35, 334745777)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 44, 80641778674)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 99, 28992087708416717612934417)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 102, 180396380815100901214157639)
    puts "ok 64 HEP_OK_TOKEN"
  end
end
