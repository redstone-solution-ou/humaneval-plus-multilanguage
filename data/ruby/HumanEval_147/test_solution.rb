require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, n, expected)
      got = get_max_triples(n)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, 5, 1)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, 6, 4)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, 10, 36)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, 100, 53361)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, 1, 0)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, 2, 0)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, 3, 0)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, 4, 1)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, 7, 10)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, 12, 60)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, 15, 130)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, 20, 321)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, 25, 736)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, 30, 1260)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, 29, 1089)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, 16, 175)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, 19, 306)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, 18, 240)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, 17, 185)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, 21, 399)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, 26, 764)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, 31, 1450)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, 11, 39)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, 22, 490)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, 8, 11)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, 27, 900)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, 24, 616)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, 32, 1495)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, 28, 1053)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, 33, 1705)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, 23, 511)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, 9, 21)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, 14, 94)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, 13, 88)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, 34, 1936)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, 35, 1991)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, 36, 2244)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, 49, 6016)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, 37, 2520)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, 73, 20448)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, 77, 23425)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, 50, 6136)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, 74, 20724)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, 75, 21900)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, 76, 23125)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, 38, 2586)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, 78, 24700)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, 48, 5520)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, 51, 6664)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, 52, 7225)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, 98, 49136)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, 79, 26026)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, 53, 7361)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, 72, 19320)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, 42, 3640)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, 41, 3289)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, 99, 51216)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, 80, 26351)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, 54, 7956)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, 40, 3211)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, 68, 15961)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, 39, 2886)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, 81, 27729)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, 67, 15730)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, 69, 16951)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, 43, 4018)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, 61, 11800)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, 70, 17986)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, 65, 13881)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, 71, 18239)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, 102, 56100)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, 101, 53889)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, 82, 29160)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, 47, 5055)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, 46, 4950)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, 66, 14784)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, 45, 4515)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, 57, 9405)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, 60, 11020)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, 58, 10108)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, 59, 10279)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, 103, 58378)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, 97, 48640)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, 56, 8739)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, 104, 58939)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, 96, 46624)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, 44, 4109)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, 105, 61285)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, 83, 29511)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, 95, 44671)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, 94, 44206)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, 64, 13671)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, 84, 30996)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, 85, 32536)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, 63, 12810)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, 86, 32914)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, 55, 8586)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, 87, 34510)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, 62, 11990)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, 200, 431211)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, 199, 429066)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, 201, 439989)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, 198, 420420)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, 202, 448900)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, 90, 38280)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, 91, 40050)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, 92, 40485)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, 203, 451111)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, 93, 42315)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, 197, 411905)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, 196, 409825)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, 195, 401440)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, 194, 393184)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, 204, 460156)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, 88, 36163)
    puts "ok 114 HEP_OK_TOKEN"
  end
end
