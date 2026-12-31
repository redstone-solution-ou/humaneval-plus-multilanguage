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
    const std::int64_t result = fizz_buzz(n);
    if (result != expected) {
        std::cerr << "case " << c << ": fizz_buzz(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 50LL, 0LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 78LL, 2LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 79LL, 3LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 100LL, 3LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 200LL, 6LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 4000LL, 192LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 10000LL, 639LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 100000LL, 8026LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 1LL, 0LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 10LL, 0LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 20LL, 0LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 30LL, 0LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 70LL, 0LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 71LL, 0LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 72LL, 0LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 73LL, 0LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 74LL, 0LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 75LL, 0LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 31LL, 0LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 69LL, 0LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 9LL, 0LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 77LL, 0LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 76LL, 0LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 8LL, 0LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 2LL, 0LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 21LL, 0LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 68LL, 0LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 22LL, 0LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 29LL, 0LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 23LL, 0LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 32LL, 0LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 3LL, 0LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 11LL, 0LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 33LL, 0LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 19LL, 0LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 86LL, 3LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 7LL, 0LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 12LL, 0LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 4LL, 0LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 28LL, 0LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 6LL, 0LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 60LL, 0LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 85LL, 3LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 5LL, 0LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 80LL, 3LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 61LL, 0LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 59LL, 0LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 62LL, 0LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 63LL, 0LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 84LL, 3LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 18LL, 0LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 27LL, 0LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 81LL, 3LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 64LL, 0LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 26LL, 0LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 83LL, 3LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 82LL, 3LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 13LL, 0LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 66LL, 0LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 24LL, 0LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 34LL, 0LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 43LL, 0LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 42LL, 0LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 14LL, 0LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 65LL, 0LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 67LL, 0LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 94LL, 3LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 25LL, 0LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 51LL, 0LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 17LL, 0LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 52LL, 0LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 41LL, 0LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 40LL, 0LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 16LL, 0LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 58LL, 0LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 15LL, 0LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 555555LL, 43688LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 303LL, 10LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 12345LL, 747LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 2000LL, 95LL);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 9999LL, 639LL);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 123456LL, 9487LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 304LL, 10LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 9998LL, 639LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 12344LL, 747LL);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 302LL, 10LL);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 12346LL, 747LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 12347LL, 747LL);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 12348LL, 747LL);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 12343LL, 747LL);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 123455LL, 9487LL);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 123454LL, 9487LL);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 555554LL, 43688LL);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 123453LL, 9487LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 10001LL, 639LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 301LL, 10LL);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 123457LL, 9487LL);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 12341LL, 747LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 1999LL, 95LL);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 12342LL, 747LL);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 123452LL, 9487LL);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 555556LL, 43688LL);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 9997LL, 638LL);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 92LL, 3LL);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 90LL, 3LL);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 91LL, 3LL);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 123451LL, 9487LL);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 93LL, 3LL);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 12350LL, 747LL);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 555552LL, 43688LL);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 12351LL, 747LL);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 555551LL, 43688LL);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 123458LL, 9487LL);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 9996LL, 638LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 12352LL, 747LL);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 555550LL, 43688LL);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 555557LL, 43688LL);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 12340LL, 747LL);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 10002LL, 639LL);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 555553LL, 43688LL);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 555558LL, 43688LL);
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 44LL, 0LL);
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 12349LL, 747LL);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 555549LL, 43688LL);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 45LL, 0LL);
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 123459LL, 9487LL);
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 12339LL, 747LL);
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 305LL, 10LL);
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 49LL, 0LL);
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 300LL, 10LL);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 555559LL, 43688LL);
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 555560LL, 43688LL);
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 123460LL, 9487LL);
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 95LL, 3LL);
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 1000LL, 47LL);
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 2001LL, 95LL);
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 2002LL, 95LL);
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 2004LL, 95LL);
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 1998LL, 95LL);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 2003LL, 95LL);
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 53LL, 0LL);
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 54LL, 0LL);
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 2005LL, 95LL);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 555561LL, 43688LL);
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 1997LL, 95LL);
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 55LL, 0LL);
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 48LL, 0LL);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 555562LL, 43688LL);
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 1996LL, 95LL);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 47LL, 0LL);
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 306LL, 10LL);
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 307LL, 10LL);
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
