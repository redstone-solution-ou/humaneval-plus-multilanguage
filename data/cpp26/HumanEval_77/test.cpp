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

static void test_check(int c, std::int64_t a, bool expected) {
    const bool result = is_cube(a);
    if (result != expected) {
        std::println(stderr, "case {}: is_cube({}) returned {}, expected {}", c, a, result, expected);
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 1LL, true);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 2LL, false);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, -1LL, true);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 64LL, true);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 180LL, false);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 1000LL, true);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 0LL, true);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 1729LL, false);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 1728LL, true);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, -8LL, true);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 27LL, true);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 125LL, true);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 729LL, true);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 512LL, true);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, -27LL, true);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, -64LL, true);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 1000000LL, true);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, -1000000LL, true);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 120LL, false);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 57LL, false);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, -63LL, false);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 510LL, false);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 728LL, false);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 999999LL, false);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, -999999LL, false);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 55LL, false);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 123LL, false);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 56LL, false);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 26LL, false);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, -1000001LL, false);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 730LL, false);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, -7LL, false);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 119LL, false);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, -28LL, false);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 126LL, false);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, -6LL, false);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, -62LL, false);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 58LL, false);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, -5LL, false);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 727LL, false);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, -26LL, false);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, -39LL, false);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, -1000002LL, false);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, -46LL, false);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 999998LL, false);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 726LL, false);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 731LL, false);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 54LL, false);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 725LL, false);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, -29LL, false);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 59LL, false);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, -47LL, false);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 31LL, false);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 25LL, false);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 509LL, false);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 124LL, false);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, -40LL, false);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 511LL, false);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 99LL, false);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 45LL, false);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, -45LL, false);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, -999997LL, false);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 121LL, false);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, -48LL, false);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 4LL, false);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 732LL, false);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, -726LL, false);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 1111LL, false);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 1331LL, true);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, -13824LL, true);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 1000000000LL, true);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, -1000000000LL, true);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 987654321LL, false);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, -987654321LL, false);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, -13825LL, false);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, -987654320LL, false);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, -987654319LL, false);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, -13823LL, false);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, -727LL, false);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, -729LL, true);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, -1000000001LL, false);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 1332LL, false);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 3LL, false);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, -25LL, false);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 987654322LL, false);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, -725LL, false);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 5LL, false);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 1112LL, false);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 6LL, false);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, -1000000002LL, false);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 7LL, false);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, -68LL, false);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 999999999LL, false);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, -728LL, false);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, -24LL, false);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, -724LL, false);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, -13822LL, false);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, -987654322LL, false);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 1110LL, false);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 8LL, true);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, -69LL, false);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, -70LL, false);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, -723LL, false);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, -730LL, false);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 999999998LL, false);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, -23LL, false);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 10LL, false);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, -13821LL, false);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 1113LL, false);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 122LL, false);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, -987654318LL, false);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 1330LL, false);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, -1000000003LL, false);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, -1000000004LL, false);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, -71LL, false);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 9LL, false);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 81LL, false);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, -22LL, false);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 999999997LL, false);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, -21LL, false);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, -987654317LL, false);
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, -75LL, false);
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 999999996LL, false);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, -73LL, false);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, -13826LL, false);
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, -2LL, false);
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, -13820LL, false);
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 82LL, false);
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 987654320LL, false);
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 1109LL, false);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 28LL, false);
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, -41LL, false);
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 46LL, false);
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, -1000LL, true);
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(136, -1729LL, false);
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, -2147483648LL, false);
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 2147483647LL, false);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 9223372036854775807LL, false);
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, (-9223372036854775807LL - 1), true);
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 1000000001LL, false);
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 127LL, false);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 1108LL, false);
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 1333LL, false);
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 130LL, false);
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 128LL, false);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 129LL, false);
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 1107LL, false);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 1334LL, false);
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
    test_check(150, 32LL, false);
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 1336LL, false);
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(152, 1000000002LL, false);
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, -18LL, false);
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 1000000003LL, false);
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 30LL, false);
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, -19LL, false);
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 117LL, false);
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 69LL, false);
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 118LL, false);
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, 1000000004LL, false);
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, -999999998LL, false);
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, -94LL, false);
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 29LL, false);
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
