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

// Reads a 128-bit integer from its decimal digits (C++ has no 128-bit literals).
static __int128 test_int128(const char* text) {
    const bool negative = *text == '-';
    if (negative) {
        ++text;
    }
    __int128 value = 0;
    for (; *text != '\0'; ++text) {
        const int digit = *text - '0';
        value = value * 10 + (negative ? -digit : digit);
    }
    return value;
}

static void test_check(int c, __int128 decimal, const std::string& expected) {
    const std::string result = decimal_to_binary(decimal);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, test_int128("0"), std::string("db0db"));
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, test_int128("32"), std::string("db100000db"));
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, test_int128("103"), std::string("db1100111db"));
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, test_int128("15"), std::string("db1111db"));
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, test_int128("100001"), std::string("db11000011010100001db"));
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, test_int128("255"), std::string("db11111111db"));
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, test_int128("999999999"), std::string("db111011100110101100100111111111db"));
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, test_int128("1000000000000"), std::string("db1110100011010100101001010001000000000000db"));
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, test_int128("7"), std::string("db111db"));
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, test_int128("1023"), std::string("db1111111111db"));
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, test_int128("1"), std::string("db1db"));
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, test_int128("2"), std::string("db10db"));
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, test_int128("3"), std::string("db11db"));
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, test_int128("4"), std::string("db100db"));
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, test_int128("1000000000"), std::string("db111011100110101100101000000000db"));
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, test_int128("6"), std::string("db110db"));
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, test_int128("1000000001"), std::string("db111011100110101100101000000001db"));
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, test_int128("1000000000002"), std::string("db1110100011010100101001010001000000000010db"));
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, test_int128("5"), std::string("db101db"));
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, test_int128("100002"), std::string("db11000011010100010db"));
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, test_int128("100000"), std::string("db11000011010100000db"));
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, test_int128("1022"), std::string("db1111111110db"));
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, test_int128("8"), std::string("db1000db"));
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, test_int128("1000000002"), std::string("db111011100110101100101000000010db"));
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, test_int128("1024"), std::string("db10000000000db"));
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, test_int128("100003"), std::string("db11000011010100011db"));
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, test_int128("1000000000001"), std::string("db1110100011010100101001010001000000000001db"));
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, test_int128("999999998"), std::string("db111011100110101100100111111110db"));
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, test_int128("999999999999"), std::string("db1110100011010100101001010000111111111111db"));
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, test_int128("256"), std::string("db100000000db"));
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, test_int128("257"), std::string("db100000001db"));
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, test_int128("1021"), std::string("db1111111101db"));
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, test_int128("259"), std::string("db100000011db"));
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, test_int128("1000000000003"), std::string("db1110100011010100101001010001000000000011db"));
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, test_int128("1000000004"), std::string("db111011100110101100101000000100db"));
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, test_int128("1000000000004"), std::string("db1110100011010100101001010001000000000100db"));
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, test_int128("1000000000005"), std::string("db1110100011010100101001010001000000000101db"));
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, test_int128("1000000005"), std::string("db111011100110101100101000000101db"));
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, test_int128("9"), std::string("db1001db"));
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, test_int128("1000000000006"), std::string("db1110100011010100101001010001000000000110db"));
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, test_int128("260"), std::string("db100000100db"));
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, test_int128("1000000000007"), std::string("db1110100011010100101001010001000000000111db"));
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, test_int128("100004"), std::string("db11000011010100100db"));
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, test_int128("999999999998"), std::string("db1110100011010100101001010000111111111110db"));
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, test_int128("999999999997"), std::string("db1110100011010100101001010000111111111101db"));
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, test_int128("258"), std::string("db100000010db"));
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, test_int128("1000000000008"), std::string("db1110100011010100101001010001000000001000db"));
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, test_int128("1000000006"), std::string("db111011100110101100101000000110db"));
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, test_int128("45"), std::string("db101101db"));
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, test_int128("100005"), std::string("db11000011010100101db"));
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, test_int128("99999"), std::string("db11000011010011111db"));
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, test_int128("1025"), std::string("db10000000001db"));
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, test_int128("999999997"), std::string("db111011100110101100100111111101db"));
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, test_int128("999999996"), std::string("db111011100110101100100111111100db"));
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, test_int128("1000000003"), std::string("db111011100110101100101000000011db"));
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, test_int128("44"), std::string("db101100db"));
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, test_int128("43"), std::string("db101011db"));
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, test_int128("1000000007"), std::string("db111011100110101100101000000111db"));
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, test_int128("42"), std::string("db101010db"));
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, test_int128("999999995"), std::string("db111011100110101100100111111011db"));
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, test_int128("46"), std::string("db101110db"));
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, test_int128("47"), std::string("db101111db"));
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, test_int128("254"), std::string("db11111110db"));
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, test_int128("10"), std::string("db1010db"));
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, test_int128("999999994"), std::string("db111011100110101100100111111010db"));
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, test_int128("28"), std::string("db11100db"));
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, test_int128("1000000000009"), std::string("db1110100011010100101001010001000000001001db"));
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, test_int128("100007"), std::string("db11000011010100111db"));
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, test_int128("41"), std::string("db101001db"));
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, test_int128("1020"), std::string("db1111111100db"));
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, test_int128("27"), std::string("db11011db"));
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, test_int128("1026"), std::string("db10000000010db"));
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, test_int128("23"), std::string("db10111db"));
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, test_int128("999999999996"), std::string("db1110100011010100101001010000111111111100db"));
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, test_int128("253"), std::string("db11111101db"));
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, test_int128("100006"), std::string("db11000011010100110db"));
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, test_int128("38"), std::string("db100110db"));
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, test_int128("100008"), std::string("db11000011010101000db"));
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, test_int128("39"), std::string("db100111db"));
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, test_int128("100009"), std::string("db11000011010101001db"));
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, test_int128("1027"), std::string("db10000000011db"));
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, test_int128("261"), std::string("db100000101db"));
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, test_int128("26"), std::string("db11010db"));
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, test_int128("1019"), std::string("db1111111011db"));
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, test_int128("1000000008"), std::string("db111011100110101100101000001000db"));
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, test_int128("11"), std::string("db1011db"));
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, test_int128("251"), std::string("db11111011db"));
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, test_int128("1018"), std::string("db1111111010db"));
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, test_int128("48"), std::string("db110000db"));
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, test_int128("22"), std::string("db10110db"));
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, test_int128("99998"), std::string("db11000011010011110db"));
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, test_int128("21"), std::string("db10101db"));
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, test_int128("40"), std::string("db101000db"));
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, test_int128("37"), std::string("db100101db"));
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, test_int128("20"), std::string("db10100db"));
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, test_int128("100011"), std::string("db11000011010101011db"));
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, test_int128("262"), std::string("db100000110db"));
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, test_int128("25"), std::string("db11001db"));
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, test_int128("1028"), std::string("db10000000100db"));
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, test_int128("24"), std::string("db11000db"));
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, test_int128("999999993"), std::string("db111011100110101100100111111001db"));
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, test_int128("274877906943"), std::string("db11111111111111111111111111111111111111db"));
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, test_int128("9223372036854775807"), std::string("db111111111111111111111111111111111111111111111111111111111111111db"));
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, test_int128("10000000000000000000000000000001"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000001db"));
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, test_int128("8892743"), std::string("db100001111011000101000111db"));
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, test_int128("1000"), std::string("db1111101000db"));
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, test_int128("274877906942"), std::string("db11111111111111111111111111111111111110db"));
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, test_int128("10000000000000000000000000000002"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000010db"));
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, test_int128("8892742"), std::string("db100001111011000101000110db"));
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, test_int128("8892740"), std::string("db100001111011000101000100db"));
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, test_int128("8892744"), std::string("db100001111011000101001000db"));
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, test_int128("10000000000000000000000000000003"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000011db"));
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, test_int128("8892745"), std::string("db100001111011000101001001db"));
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, test_int128("8892741"), std::string("db100001111011000101000101db"));
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, test_int128("999"), std::string("db1111100111db"));
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, test_int128("8892739"), std::string("db100001111011000101000011db"));
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, test_int128("274877906941"), std::string("db11111111111111111111111111111111111101db"));
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, test_int128("274877906940"), std::string("db11111111111111111111111111111111111100db"));
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, test_int128("998"), std::string("db1111100110db"));
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, test_int128("9223372036854775806"), std::string("db111111111111111111111111111111111111111111111111111111111111110db"));
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, test_int128("10000000000000000000000000000000"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000000db"));
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, test_int128("274877906939"), std::string("db11111111111111111111111111111111111011db"));
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, test_int128("1001"), std::string("db1111101001db"));
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, test_int128("1002"), std::string("db1111101010db"));
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, test_int128("9223372036854775808"), std::string("db1000000000000000000000000000000000000000000000000000000000000000db"));
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, test_int128("274877906938"), std::string("db11111111111111111111111111111111111010db"));
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, test_int128("8892737"), std::string("db100001111011000101000001db"));
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, test_int128("8892746"), std::string("db100001111011000101001010db"));
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, test_int128("8892747"), std::string("db100001111011000101001011db"));
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, test_int128("274877906944"), std::string("db100000000000000000000000000000000000000db"));
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, test_int128("1003"), std::string("db1111101011db"));
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, test_int128("9223372036854775805"), std::string("db111111111111111111111111111111111111111111111111111111111111101db"));
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, test_int128("252"), std::string("db11111100db"));
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, test_int128("8892748"), std::string("db100001111011000101001100db"));
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, test_int128("997"), std::string("db1111100101db"));
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, test_int128("274877906937"), std::string("db11111111111111111111111111111111111001db"));
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, test_int128("8892736"), std::string("db100001111011000101000000db"));
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, test_int128("274877906945"), std::string("db100000000000000000000000000000000000001db"));
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, test_int128("9223372036854775809"), std::string("db1000000000000000000000000000000000000000000000000000000000000001db"));
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, test_int128("274877906936"), std::string("db11111111111111111111111111111111111000db"));
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, test_int128("274877906946"), std::string("db100000000000000000000000000000000000010db"));
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, test_int128("8892735"), std::string("db100001111011000100111111db"));
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, test_int128("8892738"), std::string("db100001111011000101000010db"));
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, test_int128("1004"), std::string("db1111101100db"));
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, test_int128("10000000000000000000000000000004"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000100db"));
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, test_int128("996"), std::string("db1111100100db"));
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, test_int128("10000000000000000000000000000005"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000101db"));
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, test_int128("8892750"), std::string("db100001111011000101001110db"));
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, test_int128("8892749"), std::string("db100001111011000101001101db"));
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, test_int128("1006"), std::string("db1111101110db"));
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, test_int128("8892751"), std::string("db100001111011000101001111db"));
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, test_int128("99"), std::string("db1100011db"));
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, test_int128("98"), std::string("db1100010db"));
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, test_int128("9999999999999999999999999999999"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111111db"));
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, test_int128("92"), std::string("db1011100db"));
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, test_int128("1005"), std::string("db1111101101db"));
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, test_int128("9999999999999999999999999999998"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111110db"));
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, test_int128("8892752"), std::string("db100001111011000101010000db"));
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, test_int128("1007"), std::string("db1111101111db"));
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, test_int128("9223372036854775804"), std::string("db111111111111111111111111111111111111111111111111111111111111100db"));
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, test_int128("995"), std::string("db1111100011db"));
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, test_int128("16"), std::string("db10000db"));
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, test_int128("263"), std::string("db100000111db"));
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, test_int128("53"), std::string("db110101db"));
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, test_int128("30"), std::string("db11110db"));
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, test_int128("274877906947"), std::string("db100000000000000000000000000000000000011db"));
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, test_int128("29"), std::string("db11101db"));
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, test_int128("9223372036854775810"), std::string("db1000000000000000000000000000000000000000000000000000000000000010db"));
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, test_int128("67"), std::string("db1000011db"));
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, test_int128("66"), std::string("db1000010db"));
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, test_int128("9223372036854775811"), std::string("db1000000000000000000000000000000000000000000000000000000000000011db"));
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, test_int128("9999999999999999999999999999997"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111101db"));
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, test_int128("63"), std::string("db111111db"));
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, test_int128("9999999999999999999999999999996"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111100db"));
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, test_int128("81"), std::string("db1010001db"));
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, test_int128("82"), std::string("db1010010db"));
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, test_int128("80"), std::string("db1010000db"));
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, test_int128("68"), std::string("db1000100db"));
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, test_int128("9223372036854775812"), std::string("db1000000000000000000000000000000000000000000000000000000000000100db"));
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, test_int128("31"), std::string("db11111db"));
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, test_int128("83"), std::string("db1010011db"));
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, test_int128("79"), std::string("db1001111db"));
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(182, test_int128("62"), std::string("db111110db"));
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, test_int128("61"), std::string("db111101db"));
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, test_int128("84"), std::string("db1010100db"));
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, test_int128("65"), std::string("db1000001db"));
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, test_int128("60"), std::string("db111100db"));
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, test_int128("9223372036854775813"), std::string("db1000000000000000000000000000000000000000000000000000000000000101db"));
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, test_int128("250"), std::string("db11111010db"));
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(189, test_int128("249"), std::string("db11111001db"));
    std::cout << "ok 189 HEP_OK_TOKEN" << std::endl;
    test_check(190, test_int128("9999999999999999999999999999995"), std::string("db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111011db"));
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, test_int128("85"), std::string("db1010101db"));
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, test_int128("89"), std::string("db1011001db"));
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, test_int128("9223372036854775814"), std::string("db1000000000000000000000000000000000000000000000000000000000000110db"));
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(194, test_int128("49"), std::string("db110001db"));
    std::cout << "ok 194 HEP_OK_TOKEN" << std::endl;
    test_check(195, test_int128("78"), std::string("db1001110db"));
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, test_int128("50"), std::string("db110010db"));
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(197, test_int128("88"), std::string("db1011000db"));
    std::cout << "ok 197 HEP_OK_TOKEN" << std::endl;
    test_check(198, test_int128("33"), std::string("db100001db"));
    std::cout << "ok 198 HEP_OK_TOKEN" << std::endl;
    test_check(199, test_int128("90"), std::string("db1011010db"));
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
