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

static void test_check(int c, std::int64_t n, const std::string& expected) {
    const std::string result = solve(n);
    if (result != expected) {
        std::cerr << "case " << c << ": solve(" << n << ") returned \"" << result
                  << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 1000LL, std::string("1"));
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 150LL, std::string("110"));
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 147LL, std::string("1100"));
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 333LL, std::string("1001"));
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 963LL, std::string("10010"));
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 1LL, std::string("1"));
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 10LL, std::string("1"));
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 101LL, std::string("10"));
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 1111LL, std::string("100"));
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 5000LL, std::string("101"));
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 9999LL, std::string("100100"));
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 819LL, std::string("10010"));
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 15LL, std::string("110"));
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 75LL, std::string("1100"));
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 820LL, std::string("1010"));
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 818LL, std::string("10001"));
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 16LL, std::string("111"));
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 1112LL, std::string("101"));
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 17LL, std::string("1000"));
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 9998LL, std::string("100011"));
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 9997LL, std::string("100010"));
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 821LL, std::string("1011"));
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 2LL, std::string("10"));
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 1110LL, std::string("11"));
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 1113LL, std::string("110"));
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 74LL, std::string("1011"));
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 11LL, std::string("10"));
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 14LL, std::string("101"));
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 10000LL, std::string("1"));
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 100LL, std::string("1"));
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 73LL, std::string("1010"));
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 27LL, std::string("1001"));
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 35LL, std::string("1000"));
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 817LL, std::string("10000"));
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 1114LL, std::string("111"));
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 9996LL, std::string("100001"));
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 1115LL, std::string("1000"));
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 12LL, std::string("11"));
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 18LL, std::string("1001"));
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 816LL, std::string("1111"));
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 13LL, std::string("100"));
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 36LL, std::string("1001"));
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 28LL, std::string("1010"));
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 1109LL, std::string("1011"));
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 96LL, std::string("1111"));
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 97LL, std::string("10000"));
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 5001LL, std::string("110"));
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 76LL, std::string("1101"));
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 1116LL, std::string("1001"));
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 9LL, std::string("1001"));
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 815LL, std::string("1110"));
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 822LL, std::string("1100"));
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 26LL, std::string("1000"));
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 814LL, std::string("1101"));
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 72LL, std::string("1001"));
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 4999LL, std::string("11111"));
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 95LL, std::string("1110"));
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 8LL, std::string("1000"));
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 102LL, std::string("11"));
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 25LL, std::string("111"));
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 3LL, std::string("11"));
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 9995LL, std::string("100000"));
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 1107LL, std::string("1001"));
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 33LL, std::string("110"));
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 19LL, std::string("1010"));
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 4LL, std::string("100"));
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 1117LL, std::string("1010"));
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 20LL, std::string("10"));
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 1118LL, std::string("1011"));
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 5LL, std::string("101"));
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 24LL, std::string("110"));
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 94LL, std::string("1101"));
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 23LL, std::string("101"));
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 34LL, std::string("111"));
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 77LL, std::string("1110"));
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 812LL, std::string("1011"));
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 4998LL, std::string("11110"));
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 6LL, std::string("110"));
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 84LL, std::string("1100"));
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 4997LL, std::string("11101"));
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 813LL, std::string("1100"));
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 29LL, std::string("1011"));
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 103LL, std::string("100"));
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 98LL, std::string("10001"));
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 78LL, std::string("1111"));
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 37LL, std::string("1010"));
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 83LL, std::string("1011"));
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 93LL, std::string("1100"));
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 21LL, std::string("11"));
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 1108LL, std::string("1010"));
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 1119LL, std::string("1100"));
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 31LL, std::string("100"));
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 1120LL, std::string("100"));
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 9994LL, std::string("11111"));
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 85LL, std::string("1101"));
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 79LL, std::string("10000"));
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 7LL, std::string("111"));
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 30LL, std::string("11"));
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 71LL, std::string("1000"));
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 9993LL, std::string("11110"));
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 32LL, std::string("101"));
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 52LL, std::string("111"));
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 90LL, std::string("1001"));
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 91LL, std::string("1010"));
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 8888LL, std::string("100000"));
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 7777LL, std::string("11100"));
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 6666LL, std::string("11000"));
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 5555LL, std::string("10100"));
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 4444LL, std::string("10000"));
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 3333LL, std::string("1100"));
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 2222LL, std::string("1000"));
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 1010LL, std::string("10"));
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 7776LL, std::string("11011"));
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 8889LL, std::string("100001"));
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 3332LL, std::string("1011"));
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 6667LL, std::string("11001"));
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 6668LL, std::string("11010"));
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 2223LL, std::string("1001"));
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 2224LL, std::string("1010"));
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 22LL, std::string("100"));
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 7779LL, std::string("11110"));
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 3331LL, std::string("1010"));
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 7778LL, std::string("11101"));
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 5554LL, std::string("10011"));
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 6665LL, std::string("10111"));
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 6669LL, std::string("11011"));
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 2221LL, std::string("111"));
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 8887LL, std::string("11111"));
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 5553LL, std::string("10010"));
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 4443LL, std::string("1111"));
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 7780LL, std::string("10110"));
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 57LL, std::string("1100"));
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 5556LL, std::string("10101"));
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 6664LL, std::string("10110"));
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 56LL, std::string("1011"));
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 5557LL, std::string("10110"));
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 5552LL, std::string("10001"));
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 3334LL, std::string("1101"));
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 6670LL, std::string("10011"));
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 4445LL, std::string("10001"));
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 2219LL, std::string("1110"));
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 2225LL, std::string("1011"));
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 60LL, std::string("110"));
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 5551LL, std::string("10000"));
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 8886LL, std::string("11110"));
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 1009LL, std::string("1010"));
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 2220LL, std::string("110"));
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 1011LL, std::string("11"));
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 3330LL, std::string("1001"));
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 55LL, std::string("1010"));
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 2218LL, std::string("1101"));
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 5550LL, std::string("1111"));
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 58LL, std::string("1101"));
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, 1012LL, std::string("100"));
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 3329LL, std::string("10001"));
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 59LL, std::string("1110"));
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 7775LL, std::string("11010"));
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 6671LL, std::string("10100"));
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 6672LL, std::string("10101"));
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 2227LL, std::string("1101"));
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, 8885LL, std::string("11101"));
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, 70LL, std::string("111"));
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, 1007LL, std::string("1000"));
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 54LL, std::string("1001"));
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, 1008LL, std::string("1001"));
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, 2228LL, std::string("1110"));
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, 2226LL, std::string("1100"));
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, 5547LL, std::string("10101"));
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, 4442LL, std::string("1110"));
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, 2230LL, std::string("111"));
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, 2231LL, std::string("1000"));
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, 1013LL, std::string("101"));
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, 5548LL, std::string("10110"));
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, 7782LL, std::string("11000"));
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, 44LL, std::string("1000"));
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, 7783LL, std::string("11001"));
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, 3328LL, std::string("10000"));
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, 2232LL, std::string("1001"));
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, 2233LL, std::string("1010"));
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, 6673LL, std::string("10110"));
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, 53LL, std::string("1000"));
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, 5549LL, std::string("10111"));
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(182, 2234LL, std::string("1011"));
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, 69LL, std::string("1111"));
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, 6663LL, std::string("10101"));
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, 7774LL, std::string("11001"));
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, 7773LL, std::string("11000"));
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, 7772LL, std::string("10111"));
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, 3335LL, std::string("1110"));
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(189, 7771LL, std::string("10110"));
    std::cout << "ok 189 HEP_OK_TOKEN" << std::endl;
    test_check(190, 8884LL, std::string("11100"));
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, 1014LL, std::string("110"));
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, 3336LL, std::string("1111"));
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, 3337LL, std::string("10000"));
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(194, 4441LL, std::string("1101"));
    std::cout << "ok 194 HEP_OK_TOKEN" << std::endl;
    test_check(195, 8883LL, std::string("11011"));
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, 5558LL, std::string("10111"));
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(197, 3327LL, std::string("1111"));
    std::cout << "ok 197 HEP_OK_TOKEN" << std::endl;
    test_check(198, 65LL, std::string("1011"));
    std::cout << "ok 198 HEP_OK_TOKEN" << std::endl;
    test_check(199, 66LL, std::string("1100"));
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0004() {
    test_check(200, 63LL, std::string("1001"));
    std::cout << "ok 200 HEP_OK_TOKEN" << std::endl;
    test_check(201, 7770LL, std::string("10101"));
    std::cout << "ok 201 HEP_OK_TOKEN" << std::endl;
    test_check(202, 5559LL, std::string("11000"));
    std::cout << "ok 202 HEP_OK_TOKEN" << std::endl;
    test_check(203, 5560LL, std::string("10000"));
    std::cout << "ok 203 HEP_OK_TOKEN" << std::endl;
    test_check(204, 7769LL, std::string("11101"));
    std::cout << "ok 204 HEP_OK_TOKEN" << std::endl;
    test_check(205, 5561LL, std::string("10001"));
    std::cout << "ok 205 HEP_OK_TOKEN" << std::endl;
    test_check(206, 8890LL, std::string("11001"));
    std::cout << "ok 206 HEP_OK_TOKEN" << std::endl;
    test_check(207, 3338LL, std::string("10001"));
    std::cout << "ok 207 HEP_OK_TOKEN" << std::endl;
    test_check(208, 8882LL, std::string("11010"));
    std::cout << "ok 208 HEP_OK_TOKEN" << std::endl;
    test_check(209, 8891LL, std::string("11010"));
    std::cout << "ok 209 HEP_OK_TOKEN" << std::endl;
    test_check(210, 7768LL, std::string("11100"));
    std::cout << "ok 210 HEP_OK_TOKEN" << std::endl;
    test_check(211, 62LL, std::string("1000"));
    std::cout << "ok 211 HEP_OK_TOKEN" << std::endl;
    test_check(212, 5562LL, std::string("10010"));
    std::cout << "ok 212 HEP_OK_TOKEN" << std::endl;
    test_check(213, 8881LL, std::string("11001"));
    std::cout << "ok 213 HEP_OK_TOKEN" << std::endl;
    test_check(214, 64LL, std::string("1010"));
    std::cout << "ok 214 HEP_OK_TOKEN" << std::endl;
    test_check(215, 7767LL, std::string("11011"));
    std::cout << "ok 215 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    hep_chunk_0004();
    std::cout << "OK\n";
    return 0;
}
