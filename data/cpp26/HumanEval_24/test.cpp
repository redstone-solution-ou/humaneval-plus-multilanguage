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

static void test_check(int c, std::int64_t n, std::int64_t expected) {
    const std::int64_t result = largest_divisor(n);
    if (result != expected) {
        std::cerr << "case " << c << ": largest_divisor(" << n << ") returned "
                  << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 3LL, 1LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 7LL, 1LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 10LL, 5LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 100LL, 50LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 49LL, 7LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 2LL, 1LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 27LL, 9LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 101LL, 1LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 235LL, 47LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 500LL, 250LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 999LL, 333LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 1000LL, 500LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 36LL, 18LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 72LL, 36LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 81LL, 27LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 499LL, 1LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 234LL, 117LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 73LL, 1LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 998LL, 499LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 35LL, 7LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 22LL, 11LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 23LL, 1LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 1001LL, 143LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 74LL, 37LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 236LL, 118LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 82LL, 41LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 75LL, 25LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 99LL, 33LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 76LL, 38LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 77LL, 11LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 24LL, 12LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 28LL, 14LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 80LL, 40LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 238LL, 119LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 29LL, 1LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 237LL, 79LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 56LL, 28LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 57LL, 19LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 997LL, 1LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 30LL, 15LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 4LL, 2LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 102LL, 51LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 37LL, 1LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 233LL, 1LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 103LL, 1LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 78LL, 39LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 55LL, 11LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 5LL, 1LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 58LL, 29LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 21LL, 7LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 83LL, 1LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 25LL, 5LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 1003LL, 59LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 996LL, 498LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 11LL, 1LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 501LL, 167LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 34LL, 17LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 232LL, 116LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 995LL, 199LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 231LL, 77LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 33LL, 11LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 79LL, 1LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 502LL, 251LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 1004LL, 502LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 54LL, 27LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 1005LL, 335LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 1002LL, 501LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 20LL, 10LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 230LL, 115LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 98LL, 49LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 32LL, 16LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 31LL, 1LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 53LL, 1LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 65LL, 13LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 59LL, 1LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 38LL, 19LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 52LL, 26LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 19LL, 1LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 97LL, 1LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 64LL, 32LL);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 12LL, 6LL);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 51LL, 17LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 1006LL, 503LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 39LL, 13LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 40LL, 20LL);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 60LL, 30LL);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 61LL, 1LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 6LL, 3LL);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 96LL, 48LL);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 63LL, 21LL);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 26LL, 13LL);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 104LL, 52LL);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 239LL, 1LL);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 41LL, 1LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 88LL, 44LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 42LL, 21LL);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 84LL, 42LL);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 503LL, 1LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 43LL, 1LL);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 62LL, 31LL);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 18LL, 9LL);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 127LL, 1LL);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 1321LL, 1LL);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 500027LL, 45457LL);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 732312LL, 366156LL);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 1234567LL, 9721LL);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 732313LL, 23623LL);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 126LL, 63LL);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 500028LL, 250014LL);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 1322LL, 661LL);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 732314LL, 366157LL);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 1234568LL, 617284LL);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 1320LL, 660LL);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 500029LL, 1LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 95LL, 19LL);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 500030LL, 250015LL);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 732311LL, 1LL);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 1323LL, 441LL);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 1234569LL, 411523LL);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 1234566LL, 617283LL);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 500031LL, 166677LL);
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 50LL, 25LL);
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 732315LL, 244105LL);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 1234570LL, 617285LL);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 732310LL, 366155LL);
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 128LL, 64LL);
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 732309LL, 244103LL);
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 1324LL, 662LL);
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 500026LL, 250013LL);
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 71LL, 1LL);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 732316LL, 366158LL);
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 131LL, 1LL);
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 125LL, 25LL);
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 500025LL, 166675LL);
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 70LL, 35LL);
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 48LL, 24LL);
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 47LL, 1LL);
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 46LL, 23LL);
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 994LL, 497LL);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 69LL, 23LL);
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 124LL, 62LL);
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 1234572LL, 617286LL);
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 1325LL, 265LL);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 500024LL, 250012LL);
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 132LL, 66LL);
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 1234571LL, 94967LL);
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 1319LL, 1LL);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 94LL, 47LL);
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 993LL, 331LL);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 130LL, 65LL);
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 992LL, 496LL);
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 129LL, 43LL);
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 1318LL, 659LL);
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, 732317LL, 38543LL);
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 732318LL, 366159LL);
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 990LL, 495LL);
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 44LL, 22LL);
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 989LL, 43LL);
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 732308LL, 366154LL);
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 732306LL, 366153LL);
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, 732307LL, 15581LL);
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, 732305LL, 146461LL);
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, 732304LL, 366152LL);
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 1234565LL, 246913LL);
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, 732303LL, 244101LL);
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, 8LL, 4LL);
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, 732302LL, 366151LL);
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, 92LL, 46LL);
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, 93LL, 31LL);
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
