#include "solution.cpp"
#include <algorithm>
#include <any>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <optional>
#include <set>
#include <sstream>
#include <string>
#include <string_view>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <variant>
#include <vector>
#include <expected>
#include <format>
#include <print>
#include <ranges>
#include <span>

static void test_check(int c, const std::string& numbers, const std::string& expected) {
    const std::string result = sort_numbers(numbers);
    if (result != expected) {
        std::cerr << "case " << c << ": sort_numbers(\"" << numbers << "\") returned \""
                  << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, std::string(""), std::string(""));
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, std::string("three"), std::string("three"));
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, std::string("three five nine"), std::string("three five nine"));
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::string("five zero four seven nine eight"), std::string("zero four five seven eight nine"));
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::string("six five four three two one zero"), std::string("zero one two three four five six"));
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::string("four eight two"), std::string("two four eight"));
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::string("nine"), std::string("nine"));
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::string("one six two four nine"), std::string("one two four six nine"));
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::string("two seven eight zero five"), std::string("zero two five seven eight"));
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::string("nine zero"), std::string("zero nine"));
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::string("seven three one"), std::string("one three seven"));
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::string("two two three three four five six"), std::string("two two three three four five six"));
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::string("zero five four one seven eight two six"), std::string("zero one two four five six seven eight"));
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::string("nine eight seven six five four three two one zero"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::string("two zero nine four five six"), std::string("zero two four five six nine"));
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, std::string("nine eight seven six five four one zero"), std::string("zero one four five six seven eight nine"));
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::string("two zero nine"), std::string("zero two nine"));
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::string("four eight"), std::string("four eight"));
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, std::string("zero five four one seven"), std::string("zero one four five seven"));
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, std::string("six"), std::string("six"));
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, std::string("two two four five six"), std::string("two two four five six"));
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, std::string("zero five four one"), std::string("zero one four five"));
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::string("zero five seven"), std::string("zero five seven"));
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, std::string("four two"), std::string("two four"));
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, std::string("four"), std::string("four"));
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, std::string("two six"), std::string("two six"));
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, std::string("two two five six"), std::string("two two five six"));
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::string("seven"), std::string("seven"));
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::string("zero five four zero five four one seven eight two six"), std::string("zero zero one two four four five five six seven eight"));
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, std::string("zero five one seven eight two six"), std::string("zero one two five six seven eight"));
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, std::string("four four eight two"), std::string("two four four eight"));
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, std::string("seven three"), std::string("three seven"));
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::string("nine eight seven five four three two one zero"), std::string("zero one two three four five seven eight nine"));
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::string("two four five six"), std::string("two four five six"));
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, std::string("zero four one"), std::string("zero one four"));
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, std::string("zero seven eight two six"), std::string("zero two six seven eight"));
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, std::string("zero five eight two six"), std::string("zero two five six eight"));
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::string("zero"), std::string("zero"));
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, std::string("one six"), std::string("one six"));
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, std::string("nine six"), std::string("six nine"));
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, std::string("two seven eight five"), std::string("two five seven eight"));
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, std::string("two"), std::string("two"));
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, std::string("two three three four five six"), std::string("two three three four five six"));
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::string("zero five four seven"), std::string("zero four five seven"));
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, std::string("nine eight seven one zero"), std::string("zero one seven eight nine"));
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, std::string("four five six"), std::string("four five six"));
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, std::string("two nine"), std::string("two nine"));
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::string("two two three"), std::string("two two three"));
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, std::string("nine eight seven six five two one zero"), std::string("zero one two five six seven eight nine"));
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::string("zero five six"), std::string("zero five six"));
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, std::string("zero five"), std::string("zero five"));
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::string("zero five two six"), std::string("zero two five six"));
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, std::string("zero five four zero four one seven eight two six"), std::string("zero zero one two four four five six seven eight"));
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::string("four eight two two three"), std::string("two two three four eight"));
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::string("five four one seven eight two six"), std::string("one two four five six seven eight"));
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, std::string("nine seven six five two one zero"), std::string("zero one two five six seven nine"));
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, std::string("nine eight seven six zero"), std::string("zero six seven eight nine"));
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, std::string("two nine seven six five two one zero"), std::string("zero one two two five six seven nine"));
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::string("two four six"), std::string("two four six"));
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, std::string("nine one zero"), std::string("zero one nine"));
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, std::string("four six"), std::string("four six"));
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, std::string("zero five four"), std::string("zero four five"));
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, std::string("zero two six"), std::string("zero two six"));
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::string("zero five one"), std::string("zero one five"));
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, std::string("nine six five two one zero"), std::string("zero one two five six nine"));
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::string("two nine eight seven six five four one zero"), std::string("zero one two four five six seven eight nine"));
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::string("zero four one seven"), std::string("zero one four seven"));
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, std::string("two zero nine four zero four one"), std::string("zero zero one two four four nine"));
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::string("one zero five six"), std::string("zero one five six"));
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, std::string("nine seven six five two zero"), std::string("zero two five six seven nine"));
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::string("two nine eight seven six five four one zero one zero"), std::string("zero zero one one two four five six seven eight nine"));
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, std::string("two nine seven six five two one zero five two six"), std::string("zero one two two two five five six six seven nine"));
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, std::string("one"), std::string("one"));
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, std::string("nine eight seven five four three two one"), std::string("one two three four five seven eight nine"));
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, std::string("two seven"), std::string("two seven"));
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, std::string("nine eight seven six"), std::string("six seven eight nine"));
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::string("zero five one seven six"), std::string("zero one five six seven"));
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, std::string("nine one zero five four one seven eight two six"), std::string("zero one one two four five six seven eight nine"));
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, std::string("zero two"), std::string("zero two"));
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, std::string("two four zero four one"), std::string("zero one two four four"));
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, std::string("zero five four zero five four one seven"), std::string("zero zero one four four five five seven"));
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, std::string("two two four five"), std::string("two two four five"));
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, std::string("zero one seven eight two six"), std::string("zero one two six seven eight"));
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, std::string("nine two six"), std::string("two six nine"));
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, std::string("nine one zero five four one six"), std::string("zero one one four five six nine"));
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, std::string("two two seven eight zero five four five six"), std::string("zero two two four five five six seven eight"));
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, std::string("two four zero four"), std::string("zero two four four"));
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, std::string("two zero six"), std::string("zero two six"));
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, std::string("two three"), std::string("two three"));
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, std::string("two nine seven six five two one zero four five six"), std::string("zero one two two four five five six six seven nine"));
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, std::string("nine six five two three three four five six one zero"), std::string("zero one two three three four five five six six nine"));
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, std::string("nine eight one zero"), std::string("zero one eight nine"));
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, std::string("two four"), std::string("two four"));
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, std::string("four two nine eight seven six five four one zero"), std::string("zero one two four four five six seven eight nine"));
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, std::string("two two"), std::string("two two"));
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, std::string("nine seven six five two one"), std::string("one two five six seven nine"));
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, std::string("one six two nine"), std::string("one two six nine"));
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, std::string("zero five four one seven eight six"), std::string("zero one four five six seven eight"));
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, std::string("nine seven four six"), std::string("four six seven nine"));
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, std::string("five six"), std::string("five six"));
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, std::string("two zero nine four one"), std::string("zero one two four nine"));
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, std::string("zero five four one eight two six"), std::string("zero one two four five six eight"));
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, std::string("nine one zero five four one"), std::string("zero one one four five nine"));
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, std::string("one two three four five six seven eight nine"), std::string("one two three four five six seven eight nine"));
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, std::string("nine eight seven six five four three two one"), std::string("one two three four five six seven eight nine"));
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, std::string("five seven eight six nine four zero two one three"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, std::string("four six nine eight seven one five zero two three"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, std::string("seven one zero five two four eight six nine three"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, std::string("zero one two three four five six seven eight nine"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, std::string("two four six eight zero one three five seven nine"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, std::string("nine seven five three one eight six four two zero"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, std::string("one zero three four two six five seven eight nine"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, std::string("seven five zero four nine eight two six one three"), std::string("zero one two three four five six seven eight nine"));
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, std::string("five"), std::string("five"));
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, std::string("eight"), std::string("eight"));
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, std::string("four six nine eight five zero two three"), std::string("zero two three four five six eight nine"));
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, std::string("one two three three"), std::string("one two three three"));
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, std::string("two nine eight seven six five four three two one seven nine"), std::string("one two two three four five six seven seven eight nine nine"));
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, std::string("zero one two five six seven eight nine"), std::string("zero one two five six seven eight nine"));
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, std::string("five four six nine eight seven one five zero two three two one three"), std::string("zero one one two two three three four five five six seven eight nine"));
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, std::string("nine eight seven six five four two one"), std::string("one two four five six seven eight nine"));
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, std::string("one two one four"), std::string("one one two four"));
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, std::string("one one one one one"), std::string("one one one one one"));
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, std::string("one two"), std::string("one two"));
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, std::string("four four two six nine two zero"), std::string("zero two two four four six nine"));
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, std::string("nine eight seven six five two three two one"), std::string("one two two three five six seven eight nine"));
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, std::string("nine eight seven two one"), std::string("one two seven eight nine"));
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, std::string("one zero three nine"), std::string("zero one three nine"));
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, std::string("nine eight"), std::string("eight nine"));
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, std::string("seven one zero five three"), std::string("zero one three five seven"));
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, std::string("zero two three"), std::string("zero two three"));
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    std::cout << "OK\n";
    return 0;
}
