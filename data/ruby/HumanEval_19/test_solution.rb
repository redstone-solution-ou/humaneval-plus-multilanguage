require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, numbers, expected)
    got = sort_numbers(numbers)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "", "")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "three", "three")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "three five nine", "three five nine")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "five zero four seven nine eight", "zero four five seven eight nine")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "six five four three two one zero", "zero one two three four five six")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "four eight two", "two four eight")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "nine", "nine")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "one six two four nine", "one two four six nine")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "two seven eight zero five", "zero two five seven eight")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "nine zero", "zero nine")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "seven three one", "one three seven")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "two two three three four five six", "two two three three four five six")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "zero five four one seven eight two six", "zero one two four five six seven eight")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "nine eight seven six five four three two one zero", "zero one two three four five six seven eight nine")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "two zero nine four five six", "zero two four five six nine")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "nine eight seven six five four one zero", "zero one four five six seven eight nine")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "two zero nine", "zero two nine")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "four eight", "four eight")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "zero five four one seven", "zero one four five seven")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "six", "six")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "two two four five six", "two two four five six")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "zero five four one", "zero one four five")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "zero five seven", "zero five seven")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "four two", "two four")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "four", "four")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "two six", "two six")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "two two five six", "two two five six")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "seven", "seven")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "zero five four zero five four one seven eight two six", "zero zero one two four four five five six seven eight")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "zero five one seven eight two six", "zero one two five six seven eight")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "four four eight two", "two four four eight")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "seven three", "three seven")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "nine eight seven five four three two one zero", "zero one two three four five seven eight nine")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "two four five six", "two four five six")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "zero four one", "zero one four")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "zero seven eight two six", "zero two six seven eight")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "zero five eight two six", "zero two five six eight")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "zero", "zero")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "one six", "one six")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "nine six", "six nine")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "two seven eight five", "two five seven eight")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "two", "two")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "two three three four five six", "two three three four five six")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "zero five four seven", "zero four five seven")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "nine eight seven one zero", "zero one seven eight nine")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "four five six", "four five six")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "two nine", "two nine")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "two two three", "two two three")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "nine eight seven six five two one zero", "zero one two five six seven eight nine")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "zero five six", "zero five six")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "zero five", "zero five")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "zero five two six", "zero two five six")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "zero five four zero four one seven eight two six", "zero zero one two four four five six seven eight")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "four eight two two three", "two two three four eight")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "five four one seven eight two six", "one two four five six seven eight")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "nine seven six five two one zero", "zero one two five six seven nine")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "nine eight seven six zero", "zero six seven eight nine")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "two nine seven six five two one zero", "zero one two two five six seven nine")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "two four six", "two four six")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "nine one zero", "zero one nine")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "four six", "four six")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "zero five four", "zero four five")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "zero two six", "zero two six")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "zero five one", "zero one five")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "nine six five two one zero", "zero one two five six nine")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "two nine eight seven six five four one zero", "zero one two four five six seven eight nine")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "zero four one seven", "zero one four seven")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "two zero nine four zero four one", "zero zero one two four four nine")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "one zero five six", "zero one five six")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "nine seven six five two zero", "zero two five six seven nine")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "two nine eight seven six five four one zero one zero", "zero zero one one two four five six seven eight nine")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "two nine seven six five two one zero five two six", "zero one two two two five five six six seven nine")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "one", "one")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "nine eight seven five four three two one", "one two three four five seven eight nine")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "two seven", "two seven")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "nine eight seven six", "six seven eight nine")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "zero five one seven six", "zero one five six seven")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "nine one zero five four one seven eight two six", "zero one one two four five six seven eight nine")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "zero two", "zero two")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "two four zero four one", "zero one two four four")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "zero five four zero five four one seven", "zero zero one four four five five seven")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "two two four five", "two two four five")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "zero one seven eight two six", "zero one two six seven eight")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "nine two six", "two six nine")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "nine one zero five four one six", "zero one one four five six nine")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "two two seven eight zero five four five six", "zero two two four five five six seven eight")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "two four zero four", "zero two four four")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "two zero six", "zero two six")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "two three", "two three")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "two nine seven six five two one zero four five six", "zero one two two four five five six six seven nine")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "nine six five two three three four five six one zero", "zero one two three three four five five six six nine")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "nine eight one zero", "zero one eight nine")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "two four", "two four")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "four two nine eight seven six five four one zero", "zero one two four four five six seven eight nine")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "two two", "two two")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "nine seven six five two one", "one two five six seven nine")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "one six two nine", "one two six nine")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "zero five four one seven eight six", "zero one four five six seven eight")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "nine seven four six", "four six seven nine")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "five six", "five six")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "two zero nine four one", "zero one two four nine")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "zero five four one eight two six", "zero one two four five six eight")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "nine one zero five four one", "zero one one four five nine")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "one two three four five six seven eight nine", "one two three four five six seven eight nine")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "nine eight seven six five four three two one", "one two three four five six seven eight nine")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "five seven eight six nine four zero two one three", "zero one two three four five six seven eight nine")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "four six nine eight seven one five zero two three", "zero one two three four five six seven eight nine")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "seven one zero five two four eight six nine three", "zero one two three four five six seven eight nine")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "zero one two three four five six seven eight nine", "zero one two three four five six seven eight nine")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "two four six eight zero one three five seven nine", "zero one two three four five six seven eight nine")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "nine seven five three one eight six four two zero", "zero one two three four five six seven eight nine")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "one zero three four two six five seven eight nine", "zero one two three four five six seven eight nine")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "seven five zero four nine eight two six one three", "zero one two three four five six seven eight nine")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "five", "five")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "eight", "eight")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "four six nine eight five zero two three", "zero two three four five six eight nine")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "one two three three", "one two three three")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "two nine eight seven six five four three two one seven nine", "one two two three four five six seven seven eight nine nine")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "zero one two five six seven eight nine", "zero one two five six seven eight nine")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "five four six nine eight seven one five zero two three two one three", "zero one one two two three three four five five six seven eight nine")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "nine eight seven six five four two one", "one two four five six seven eight nine")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "one two one four", "one one two four")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "one one one one one", "one one one one one")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "one two", "one two")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "four four two six nine two zero", "zero two two four four six nine")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "nine eight seven six five two three two one", "one two two three five six seven eight nine")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "nine eight seven two one", "one two seven eight nine")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "one zero three nine", "zero one three nine")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "nine eight", "eight nine")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "seven one zero five three", "zero one three five seven")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "zero two three", "zero two three")
    puts "ok 130 HEP_OK_TOKEN"
  end
end
