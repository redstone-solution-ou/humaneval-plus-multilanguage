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

static void test_check(int c, std::int64_t n, const std::pair<std::int64_t, std::int64_t>& expected) {
    const std::pair<std::int64_t, std::int64_t> result = even_odd_palindrome(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got (" << result.first << ", " << result.second
                  << "), expected (" << expected.first << ", " << expected.second << ")\n";
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 123LL, {8LL, 13LL});
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 12LL, {4LL, 6LL});
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 3LL, {1LL, 2LL});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 63LL, {6LL, 8LL});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 25LL, {5LL, 6LL});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 19LL, {4LL, 6LL});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 9LL, {4LL, 5LL});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 1LL, {0LL, 1LL});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 1000LL, {48LL, 60LL});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 500LL, {28LL, 30LL});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 777LL, {38LL, 48LL});
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 10LL, {4LL, 5LL});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 15LL, {4LL, 6LL});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 27LL, {5LL, 6LL});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 35LL, {5LL, 7LL});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 50LL, {6LL, 7LL});
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 89LL, {8LL, 9LL});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 201LL, {8LL, 20LL});
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 51LL, {6LL, 7LL});
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 11LL, {4LL, 6LL});
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 26LL, {5LL, 6LL});
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 778LL, {38LL, 48LL});
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 88LL, {8LL, 9LL});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 202LL, {9LL, 20LL});
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 28LL, {5LL, 6LL});
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 200LL, {8LL, 20LL});
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 31LL, {5LL, 6LL});
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 30LL, {5LL, 6LL});
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 999LL, {48LL, 60LL});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 32LL, {5LL, 6LL});
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 36LL, {5LL, 7LL});
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 87LL, {7LL, 9LL});
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 779LL, {38LL, 48LL});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 998LL, {48LL, 59LL});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 203LL, {9LL, 20LL});
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 86LL, {7LL, 9LL});
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 33LL, {5LL, 7LL});
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 14LL, {4LL, 6LL});
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 29LL, {5LL, 6LL});
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 34LL, {5LL, 7LL});
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 24LL, {5LL, 6LL});
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 204LL, {9LL, 20LL});
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 13LL, {4LL, 6LL});
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 23LL, {5LL, 6LL});
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 780LL, {38LL, 48LL});
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 85LL, {7LL, 9LL});
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 781LL, {38LL, 48LL});
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 206LL, {9LL, 20LL});
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 16LL, {4LL, 6LL});
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 499LL, {28LL, 30LL});
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 84LL, {7LL, 9LL});
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 207LL, {9LL, 20LL});
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 17LL, {4LL, 6LL});
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 205LL, {9LL, 20LL});
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 997LL, {48LL, 59LL});
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 199LL, {8LL, 20LL});
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 498LL, {28LL, 30LL});
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 37LL, {5LL, 7LL});
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 776LL, {38LL, 47LL});
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 775LL, {38LL, 47LL});
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 22LL, {5LL, 6LL});
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 52LL, {6LL, 7LL});
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 83LL, {7LL, 9LL});
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 774LL, {38LL, 47LL});
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 782LL, {38LL, 48LL});
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 78LL, {7LL, 9LL});
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 21LL, {4LL, 6LL});
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 208LL, {9LL, 20LL});
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 773LL, {38LL, 47LL});
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 98LL, {8LL, 9LL});
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 209LL, {9LL, 20LL});
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 497LL, {28LL, 30LL});
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 772LL, {38LL, 47LL});
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 996LL, {48LL, 59LL});
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 18LL, {4LL, 6LL});
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 8LL, {4LL, 4LL});
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 53LL, {6LL, 7LL});
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 7LL, {3LL, 4LL});
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 38LL, {5LL, 7LL});
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 79LL, {7LL, 9LL});
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 90LL, {8LL, 9LL});
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 20LL, {4LL, 6LL});
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 771LL, {38LL, 47LL});
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 97LL, {8LL, 9LL});
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 82LL, {7LL, 9LL});
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 6LL, {3LL, 3LL});
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 496LL, {28LL, 30LL});
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 770LL, {38LL, 47LL});
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 77LL, {7LL, 9LL});
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 62LL, {6LL, 8LL});
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 91LL, {8LL, 9LL});
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 783LL, {38LL, 48LL});
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 502LL, {28LL, 30LL});
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 61LL, {6LL, 8LL});
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 210LL, {9LL, 20LL});
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 92LL, {8LL, 9LL});
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 60LL, {6LL, 8LL});
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 93LL, {8LL, 9LL});
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 503LL, {28LL, 30LL});
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 501LL, {28LL, 30LL});
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 76LL, {7LL, 8LL});
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 75LL, {7LL, 8LL});
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 59LL, {6LL, 8LL});
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 888LL, {47LL, 50LL});
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 555LL, {28LL, 36LL});
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 400LL, {18LL, 30LL});
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 978LL, {48LL, 57LL});
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 505LL, {28LL, 31LL});
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 506LL, {28LL, 31LL});
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 401LL, {18LL, 30LL});
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 979LL, {48LL, 58LL});
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 504LL, {28LL, 30LL});
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 96LL, {8LL, 9LL});
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 556LL, {28LL, 36LL});
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 887LL, {46LL, 50LL});
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 507LL, {28LL, 31LL});
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 889LL, {47LL, 50LL});
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 508LL, {28LL, 31LL});
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 554LL, {28LL, 35LL});
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 977LL, {48LL, 57LL});
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 402LL, {18LL, 30LL});
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 399LL, {18LL, 30LL});
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 553LL, {28LL, 35LL});
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 95LL, {8LL, 9LL});
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 890LL, {47LL, 50LL});
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 398LL, {18LL, 30LL});
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 509LL, {28LL, 31LL});
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 886LL, {46LL, 50LL});
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 99LL, {8LL, 10LL});
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 510LL, {28LL, 31LL});
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 511LL, {28LL, 31LL});
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 891LL, {47LL, 50LL});
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 94LL, {8LL, 9LL});
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 552LL, {28LL, 35LL});
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 551LL, {28LL, 35LL});
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 550LL, {28LL, 35LL});
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 397LL, {18LL, 30LL});
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 885LL, {46LL, 50LL});
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 980LL, {48LL, 58LL});
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 396LL, {18LL, 30LL});
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 884LL, {46LL, 50LL});
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 100LL, {8LL, 10LL});
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 512LL, {28LL, 31LL});
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 994LL, {48LL, 59LL});
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 995LL, {48LL, 59LL});
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 57LL, {6LL, 8LL});
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 395LL, {18LL, 30LL});
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 892LL, {47LL, 50LL});
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 557LL, {28LL, 36LL});
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 982LL, {48LL, 58LL});
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 993LL, {48LL, 59LL});
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 80LL, {7LL, 9LL});
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 883LL, {46LL, 50LL});
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, 981LL, {48LL, 58LL});
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 983LL, {48LL, 58LL});
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 58LL, {6LL, 8LL});
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 984LL, {48LL, 58LL});
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 403LL, {18LL, 30LL});
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 404LL, {19LL, 30LL});
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 5LL, {2LL, 3LL});
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, 976LL, {48LL, 57LL});
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, 974LL, {48LL, 57LL});
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, 405LL, {19LL, 30LL});
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 985LL, {48LL, 58LL});
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, 4LL, {2LL, 2LL});
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, 973LL, {48LL, 57LL});
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, 975LL, {48LL, 57LL});
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, 893LL, {47LL, 50LL});
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, 39LL, {5LL, 7LL});
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, 494LL, {28LL, 30LL});
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, 986LL, {48LL, 58LL});
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, 101LL, {8LL, 11LL});
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
