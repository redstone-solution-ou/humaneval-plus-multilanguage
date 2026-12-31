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
    const std::int64_t result = sum_to_n(n);
    if (result != expected) {
        std::cerr << "case " << c << ": sum_to_n(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 1LL, 1LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 6LL, 21LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 11LL, 66LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 30LL, 465LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 100LL, 5050LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 2LL, 3LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 3LL, 6LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 4LL, 10LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 7LL, 28LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 15LL, 120LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 20LL, 210LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 25LL, 325LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 50LL, 1275LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 75LL, 2850LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 1000LL, 500500LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 14LL, 105LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 5LL, 15LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 16LL, 136LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 26LL, 351LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 92LL, 4278LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 19LL, 190LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 93LL, 4371LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 94LL, 4465LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 999LL, 499500LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 51LL, 1326LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 17LL, 153LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 21LL, 231LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 22LL, 253LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 8LL, 36LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 74LL, 2775LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 52LL, 1378LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 23LL, 276LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 91LL, 4186LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 76LL, 2926LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 24LL, 300LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 90LL, 4095LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 18LL, 171LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 13LL, 91LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 27LL, 378LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 998LL, 498501LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 55LL, 1540LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 65LL, 2145LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 66LL, 2211LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 73LL, 2701LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 89LL, 4005LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 56LL, 1596LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 57LL, 1653LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 997LL, 497503LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 996LL, 496506LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 77LL, 3003LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 28LL, 406LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 87LL, 3828LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 88LL, 3916LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 72LL, 2628LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 54LL, 1485LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 53LL, 1431LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 86LL, 3741LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 85LL, 3655LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 78LL, 3081LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 67LL, 2278LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 29LL, 435LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 58LL, 1711LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 79LL, 3160LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 995LL, 495510LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 49LL, 1225LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 71LL, 2556LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 994LL, 494515LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 59LL, 1770LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 37LL, 703LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 80LL, 3240LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 48LL, 1176LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 47LL, 1128LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 38LL, 741LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 64LL, 2080LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 60LL, 1830LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 992LL, 492528LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 40LL, 820LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 993LL, 493521LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 81LL, 3321LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 12LL, 78LL);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 84LL, 3570LL);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 39LL, 780LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 9LL, 45LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 63LL, 2016LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 10LL, 55LL);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 83LL, 3486LL);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 62LL, 1953LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 991LL, 491536LL);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 61LL, 1891LL);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 36LL, 666LL);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 45LL, 1035LL);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 35LL, 630LL);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 68LL, 2346LL);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 990LL, 490545LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 1001LL, 501501LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 69LL, 2415LL);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 95LL, 4560LL);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 34LL, 595LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 70LL, 2485LL);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 96LL, 4656LL);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 1000000LL, 500000500000LL);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 500000LL, 125000250000LL);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 532178LL, 141606977931LL);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 215LL, 23220LL);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 217LL, 23653LL);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 214LL, 23005LL);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 216LL, 23436LL);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 499998LL, 124999250001LL);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 532179LL, 141607510110LL);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 499995LL, 124997750010LL);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 213LL, 22791LL);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 499997LL, 124998750003LL);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 499999LL, 124999750000LL);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 43LL, 946LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 212LL, 22578LL);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 532177LL, 141606445753LL);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 499996LL, 124998250006LL);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 999999LL, 499999500000LL);
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 500001LL, 125000750001LL);
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 499994LL, 124997250015LL);
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 1000001LL, 500001500001LL);
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 532180LL, 141608042290LL);
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 999998LL, 499998500001LL);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 44LL, 990LL);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 532181LL, 141608574471LL);
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 500002LL, 125001250003LL);
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 42LL, 903LL);
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 1000002LL, 500002500003LL);
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 999997LL, 499997500003LL);
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 218LL, 23871LL);
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 532182LL, 141609106653LL);
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 1000003LL, 500003500006LL);
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 46LL, 1081LL);
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 1000004LL, 500004500010LL);
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 41LL, 861LL);
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 211LL, 22366LL);
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 999996LL, 499996500006LL);
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 532176LL, 141605913576LL);
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 219LL, 24090LL);
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 220LL, 24310LL);
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 500003LL, 125001750006LL);
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 532183LL, 141609638836LL);
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 499993LL, 124996750021LL);
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 532184LL, 141610171020LL);
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 532175LL, 141605381400LL);
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 500004LL, 125002250010LL);
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 1002LL, 502503LL);
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 532174LL, 141604849225LL);
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 210LL, 22155LL);
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 209LL, 21945LL);
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 499992LL, 124996250028LL);
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 532173LL, 141604317051LL);
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 1003LL, 503506LL);
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, 532185LL, 141610703205LL);
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 221LL, 24531LL);
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 82LL, 3403LL);
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 1000005LL, 500005500015LL);
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 1000006LL, 500006500021LL);
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 1004LL, 504510LL);
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 1005LL, 505515LL);
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
