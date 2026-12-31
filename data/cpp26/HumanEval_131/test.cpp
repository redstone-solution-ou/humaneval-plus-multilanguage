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
    const std::int64_t result = digits(n);
    if (result != expected) {
        std::cerr << "case " << c << ": digits(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 5LL, 5LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 54LL, 5LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 120LL, 1LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 5014LL, 5LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 98765LL, 315LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 5576543LL, 2625LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 2468LL, 0LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 951LL, 45LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 246LL, 0LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 135797531LL, 99225LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 888LL, 0LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 182135LL, 15LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 703LL, 21LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 999LL, 729LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 111LL, 1LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 1001LL, 1LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 3LL, 3LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 952LL, 45LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 889LL, 9LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 998LL, 81LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 2LL, 0LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 182136LL, 3LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 25LL, 5LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 701LL, 7LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 4LL, 0LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 24LL, 0LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 997LL, 567LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 247LL, 7LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 6LL, 0LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 953LL, 135LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 135797532LL, 99225LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 7LL, 7LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 248LL, 0LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 23LL, 3LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 996LL, 81LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 135797533LL, 297675LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 995LL, 405LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 994LL, 81LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 891LL, 9LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 26LL, 0LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 8LL, 0LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 112LL, 1LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 22LL, 0LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 950LL, 45LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 702LL, 7LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 1000LL, 1LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 704LL, 7LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 182137LL, 21LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 893LL, 27LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 993LL, 243LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 135797534LL, 99225LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 135797535LL, 496125LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 245LL, 5LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 249LL, 9LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 9LL, 9LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 244LL, 0LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 890LL, 9LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 47LL, 7LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 992LL, 81LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 700LL, 7LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 135797530LL, 99225LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 705LL, 35LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 243LL, 3LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 27LL, 7LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 182134LL, 3LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 887LL, 7LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 46LL, 0LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 894LL, 9LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 699LL, 81LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 45LL, 5LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 707LL, 49LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 892LL, 9LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 182138LL, 3LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 182139LL, 27LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 1002LL, 1LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 113LL, 3LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 1LL, 1LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 88LL, 0LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 706LL, 7LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 250LL, 5LL);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 110LL, 1LL);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 949LL, 81LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 698LL, 9LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 242LL, 0LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 11LL, 1LL);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 135797529LL, 297675LL);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 1003LL, 3LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 109LL, 9LL);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 135797536LL, 99225LL);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 182133LL, 9LL);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 43LL, 3LL);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 135797538LL, 99225LL);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 241LL, 1LL);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 71LL, 7LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 114LL, 1LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 28LL, 0LL);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 135797539LL, 893025LL);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 10LL, 1LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 89LL, 9LL);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 954LL, 45LL);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 240LL, 0LL);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 44LL, 0LL);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 886LL, 0LL);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 115LL, 5LL);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 70LL, 7LL);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 991LL, 81LL);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(111, 13579LL, 945LL);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 123456789LL, 945LL);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 945LL, 45LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(117, 123456788LL, 105LL);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 123456787LL, 735LL);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 944LL, 9LL);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(129, 943LL, 27LL);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(138, 942LL, 9LL);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(142, 941LL, 9LL);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(146, 123456786LL, 105LL);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(148, 13578LL, 105LL);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(155, 53LL, 15LL);
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 940LL, 9LL);
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 52LL, 5LL);
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(161, 946LL, 9LL);
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, 73LL, 21LL);
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 947LL, 63LL);
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(165, 55LL, 25LL);
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(168, 16LL, 1LL);
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, 69LL, 9LL);
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, 15LL, 5LL);
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, 13577LL, 735LL);
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(174, 30LL, 3LL);
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(176, 74LL, 7LL);
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, 64LL, 0LL);
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(180, 72LL, 7LL);
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, 17LL, 7LL);
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(183, 14LL, 1LL);
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, 51LL, 5LL);
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, 95LL, 45LL);
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, 94LL, 9LL);
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, 123456785LL, 525LL);
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, 57LL, 35LL);
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(190, 32LL, 3LL);
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, 65LL, 5LL);
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, 62LL, 0LL);
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, 68LL, 0LL);
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(195, 123456784LL, 105LL);
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, 18LL, 1LL);
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(197, 33LL, 9LL);
    std::cout << "ok 197 HEP_OK_TOKEN" << std::endl;
    test_check(199, 96LL, 9LL);
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
    test_check(200, 76LL, 7LL);
    std::cout << "ok 200 HEP_OK_TOKEN" << std::endl;
    test_check(202, 948LL, 9LL);
    std::cout << "ok 202 HEP_OK_TOKEN" << std::endl;
    test_check(203, 75LL, 35LL);
    std::cout << "ok 203 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(204, 13580LL, 15LL);
    std::cout << "ok 204 HEP_OK_TOKEN" << std::endl;
    test_check(205, 13LL, 3LL);
    std::cout << "ok 205 HEP_OK_TOKEN" << std::endl;
    test_check(207, 123456783LL, 315LL);
    std::cout << "ok 207 HEP_OK_TOKEN" << std::endl;
    test_check(209, 100LL, 1LL);
    std::cout << "ok 209 HEP_OK_TOKEN" << std::endl;
    test_check(211, 22222222222LL, 0LL);
    std::cout << "ok 211 HEP_OK_TOKEN" << std::endl;
    test_check(212, 333333333333LL, 531441LL);
    std::cout << "ok 212 HEP_OK_TOKEN" << std::endl;
    test_check(213, 13581LL, 15LL);
    std::cout << "ok 213 HEP_OK_TOKEN" << std::endl;
    test_check(214, 123456790LL, 945LL);
    std::cout << "ok 214 HEP_OK_TOKEN" << std::endl;
    test_check(217, 13576LL, 105LL);
    std::cout << "ok 217 HEP_OK_TOKEN" << std::endl;
    test_check(220, 13582LL, 15LL);
    std::cout << "ok 220 HEP_OK_TOKEN" << std::endl;
    test_check(222, 123456791LL, 945LL);
    std::cout << "ok 222 HEP_OK_TOKEN" << std::endl;
    test_check(225, 13583LL, 45LL);
    std::cout << "ok 225 HEP_OK_TOKEN" << std::endl;
    test_check(227, 21LL, 1LL);
    std::cout << "ok 227 HEP_OK_TOKEN" << std::endl;
    test_check(228, 49LL, 9LL);
    std::cout << "ok 228 HEP_OK_TOKEN" << std::endl;
    test_check(229, 20LL, 0LL);
    std::cout << "ok 229 HEP_OK_TOKEN" << std::endl;
    test_check(230, 13585LL, 75LL);
    std::cout << "ok 230 HEP_OK_TOKEN" << std::endl;
    test_check(231, 123456792LL, 945LL);
    std::cout << "ok 231 HEP_OK_TOKEN" << std::endl;
    test_check(233, 99LL, 81LL);
    std::cout << "ok 233 HEP_OK_TOKEN" << std::endl;
    test_check(234, 48LL, 0LL);
    std::cout << "ok 234 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
