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

static void test_check(int c, std::int64_t n, bool expected) {
    const bool result = is_prime(n);
    if (result != expected) {
        std::cerr << "case " << c << ": is_prime(" << n << ") returned "
                  << (result ? "true" : "false") << ", expected "
                  << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 6LL, false);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 101LL, true);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 11LL, true);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 13441LL, true);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 61LL, true);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 4LL, false);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 1LL, false);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 5LL, true);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 17LL, true);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 85LL, false);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 77LL, false);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 255379LL, false);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, -5LL, false);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 0LL, false);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 2LL, true);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 31LL, true);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 40LL, false);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 103LL, true);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 199LL, true);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 1009LL, true);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 8999LL, true);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 1234567LL, false);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 9000LL, false);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 32LL, false);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 9001LL, true);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, -1LL, false);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 39LL, false);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 1234566LL, false);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, -4LL, false);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 9002LL, false);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, -6LL, false);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 102LL, false);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 200LL, false);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 56LL, false);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 38LL, false);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 37LL, true);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 1010LL, false);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 1234568LL, false);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 1008LL, false);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 33LL, false);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 35LL, false);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 64LL, false);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 63LL, false);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 1234564LL, false);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 34LL, false);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 1011LL, false);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 1234569LL, false);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 197LL, true);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, -3LL, false);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 8998LL, false);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 57LL, false);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 28LL, false);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, -2LL, false);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 3LL, true);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 1234563LL, false);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 36LL, false);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 9003LL, false);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 30LL, false);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 1234570LL, false);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, -29LL, false);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 9004LL, false);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, -7LL, false);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 16LL, false);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 1012LL, false);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 55LL, false);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, -30LL, false);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, -17LL, false);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 7937LL, true);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 34981LL, true);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 42043LL, true);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, -10LL, false);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 10000000029LL, false);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 123456789LL, false);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, -9LL, false);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, -18LL, false);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 10000000028LL, false);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 42042LL, false);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 12LL, false);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 123456790LL, false);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, -16LL, false);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 10000000030LL, false);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, -15LL, false);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 7939LL, false);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 7938LL, false);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 7936LL, false);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 13LL, true);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 7935LL, false);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 23LL, true);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 42044LL, false);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, -11LL, false);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, -14LL, false);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 7934LL, false);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 7933LL, true);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 10000000027LL, false);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 14LL, false);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 34980LL, false);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 24LL, false);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 15LL, false);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 42041LL, false);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, -8LL, false);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 7940LL, false);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 70LL, false);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, -13LL, false);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, -40LL, false);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 18LL, false);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, -12LL, false);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, -47LL, false);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, -49LL, false);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 34979LL, false);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 42040LL, false);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 34978LL, false);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, -41LL, false);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, -42LL, false);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 22LL, false);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 25LL, false);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 10LL, false);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 67LL, true);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, -39LL, false);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 26LL, false);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 62LL, false);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, -48LL, false);
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 66LL, false);
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, -20LL, false);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 7941LL, false);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, -50LL, false);
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, -37LL, false);
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, -21LL, false);
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, -28LL, false);
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, -101LL, false);
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, -255379LL, false);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, -2147483648LL, false);
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 9999991LL, true);
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 7567216125LL, false);
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 34982LL, false);
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 34977LL, false);
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 123456788LL, false);
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 123456791LL, true);
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, -91LL, false);
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 93LL, false);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 10000000031LL, false);
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, -90LL, false);
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 92LL, false);
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 34983LL, false);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, -92LL, false);
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, -89LL, false);
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, -78LL, false);
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 82LL, false);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, -76LL, false);
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 45LL, false);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 10000000032LL, false);
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 42045LL, false);
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 44LL, false);
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 46LL, false);
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, -100LL, false);
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 19LL, true);
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 72LL, false);
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 91LL, false);
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, -38LL, false);
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, -75LL, false);
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
