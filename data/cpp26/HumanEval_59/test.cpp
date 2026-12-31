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
    const std::int64_t result = largest_prime_factor(n);
    if (result != expected) {
        std::cerr << "case " << c << ": largest_prime_factor(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 15LL, 5LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 27LL, 3LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 63LL, 7LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 330LL, 11LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 13195LL, 29LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 100LL, 5LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 256LL, 2LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 500LL, 5LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 873LL, 97LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 9999LL, 101LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 121LL, 11LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 1764LL, 7LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 4096LL, 2LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 243LL, 3LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 1024LL, 2LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 4097LL, 241LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 1765LL, 353LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 120LL, 5LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 501LL, 167LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 4095LL, 13LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 10000LL, 5LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 255LL, 17LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 1025LL, 41LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 4094LL, 89LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 242LL, 11LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 1763LL, 43LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 254LL, 127LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 9998LL, 4999LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 872LL, 109LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 9997LL, 769LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 502LL, 251LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 119LL, 17LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 9996LL, 17LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 874LL, 23LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 253LL, 23LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 252LL, 7LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 1762LL, 881LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 122LL, 61LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 4098LL, 683LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 871LL, 67LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 1023LL, 31LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 9995LL, 1999LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 870LL, 29LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 99LL, 11LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 98LL, 7LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 118LL, 59LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 1761LL, 587LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 117LL, 13LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 123LL, 41LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 10001LL, 137LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 87LL, 29LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 92LL, 23LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 869LL, 79LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 1766LL, 883LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 93LL, 31LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 875LL, 7LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 244LL, 61LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 9994LL, 263LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 1767LL, 31LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 1760LL, 11LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 124LL, 31LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 245LL, 7LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 116LL, 29LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 9LL, 3LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 88LL, 11LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 10LL, 5LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 86LL, 43LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 246LL, 41LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 85LL, 17LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 115LL, 23LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 247LL, 19LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 1022LL, 73LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 91LL, 13LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 248LL, 31LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 125LL, 5LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 94LL, 47LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 10002LL, 1667LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 249LL, 83LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 1768LL, 17LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 876LL, 73LL);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 38LL, 19LL);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 868LL, 31LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 1020LL, 17LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 8LL, 2LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 1026LL, 19LL);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 90LL, 5LL);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 866LL, 433LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 39LL, 13LL);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 867LL, 17LL);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 9993LL, 3331LL);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 1027LL, 79LL);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 9992LL, 1249LL);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 1029LL, 7LL);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 1028LL, 257LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 40LL, 5LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 18LL, 3LL);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 60LL, 5LL);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 49LL, 7LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 95LL, 19LL);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 48LL, 3LL);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 114LL, 19LL);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 96LL, 3LL);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 72LL, 3LL);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 1030LL, 103LL);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 9991LL, 103LL);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 13433LL, 101LL);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 456745LL, 547LL);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 568623LL, 17231LL);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 32767LL, 151LL);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 4LL, 2LL);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 6LL, 3LL);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 12LL, 3LL);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 21LL, 7LL);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 13432LL, 73LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 13434LL, 2239LL);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 22LL, 11LL);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 32766LL, 127LL);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 13435LL, 2687LL);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 20LL, 5LL);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 456744LL, 19031LL);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 568622LL, 284311LL);
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 81LL, 3LL);
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 456743LL, 919LL);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 456742LL, 1597LL);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 13431LL, 37LL);
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 32765LL, 6553LL);
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 80LL, 5LL);
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 456741LL, 2671LL);
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 456746LL, 113LL);
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 32764LL, 8191LL);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 32763LL, 163LL);
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 568621LL, 6389LL);
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 82LL, 41LL);
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 568624LL, 5077LL);
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 32768LL, 2LL);
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 13430LL, 79LL);
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 456740LL, 557LL);
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 13429LL, 1033LL);
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 456739LL, 401LL);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 32762LL, 16381LL);
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 32769LL, 331LL);
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 456747LL, 152249LL);
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 14LL, 7LL);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 32761LL, 181LL);
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 32770LL, 113LL);
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 568620LL, 13LL);
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 24LL, 3LL);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 52LL, 13LL);
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 568625LL, 4549LL);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 51LL, 17LL);
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 456738LL, 76123LL);
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 30LL, 5LL);
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 50LL, 5LL);
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, 32760LL, 13LL);
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 13428LL, 373LL);
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 13427LL, 463LL);
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 1000000LL, 5LL);
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 16LL, 2LL);
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 25LL, 5LL);
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 13436LL, 3359LL);
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, 456749LL, 5503LL);
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, 13437LL, 1493LL);
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, 26LL, 13LL);
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 456748LL, 1283LL);
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, 568626LL, 94771LL);
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, 13438LL, 6719LL);
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, 13439LL, 151LL);
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, 456750LL, 29LL);
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, 456751LL, 691LL);
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, 456752LL, 28547LL);
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, 28LL, 7LL);
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, 32759LL, 47LL);
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, 84LL, 7LL);
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, 456753LL, 13841LL);
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, 65LL, 13LL);
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, 64LL, 2LL);
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
