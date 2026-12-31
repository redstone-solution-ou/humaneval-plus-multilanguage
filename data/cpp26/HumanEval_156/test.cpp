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

static void test_check(int c, std::int64_t number, const std::string& expected) {
    const std::string result = int_to_mini_roman(number);
    if (result != expected) {
        std::cerr << "case " << c << ": int_to_mini_roman(" << number << ") returned \""
                  << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 19LL, std::string("xix"));
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 152LL, std::string("clii"));
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 251LL, std::string("ccli"));
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 426LL, std::string("cdxxvi"));
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 500LL, std::string("d"));
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 1LL, std::string("i"));
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 4LL, std::string("iv"));
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 43LL, std::string("xliii"));
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 90LL, std::string("xc"));
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 94LL, std::string("xciv"));
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 532LL, std::string("dxxxii"));
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 900LL, std::string("cm"));
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 994LL, std::string("cmxciv"));
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 1000LL, std::string("m"));
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 111LL, std::string("cxi"));
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 888LL, std::string("dccclxxxviii"));
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 2LL, std::string("ii"));
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 10LL, std::string("x"));
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 39LL, std::string("xxxix"));
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 100LL, std::string("c"));
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 399LL, std::string("cccxcix"));
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 871LL, std::string("dccclxxi"));
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 3LL, std::string("iii"));
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 5LL, std::string("v"));
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 37LL, std::string("xxxvii"));
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 870LL, std::string("dccclxx"));
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 38LL, std::string("xxxviii"));
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 889LL, std::string("dccclxxxix"));
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 400LL, std::string("cd"));
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 872LL, std::string("dccclxxii"));
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 110LL, std::string("cx"));
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 6LL, std::string("vi"));
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 8LL, std::string("viii"));
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 7LL, std::string("vii"));
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 101LL, std::string("ci"));
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 109LL, std::string("cix"));
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 40LL, std::string("xl"));
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 36LL, std::string("xxxvi"));
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 41LL, std::string("xli"));
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 35LL, std::string("xxxv"));
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 102LL, std::string("cii"));
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 34LL, std::string("xxxiv"));
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 112LL, std::string("cxii"));
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 113LL, std::string("cxiii"));
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 114LL, std::string("cxiv"));
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 9LL, std::string("ix"));
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 873LL, std::string("dccclxxiii"));
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 874LL, std::string("dccclxxiv"));
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 33LL, std::string("xxxiii"));
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 891LL, std::string("dcccxci"));
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 103LL, std::string("ciii"));
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 42LL, std::string("xlii"));
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 108LL, std::string("cviii"));
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 868LL, std::string("dccclxviii"));
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 11LL, std::string("xi"));
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 869LL, std::string("dccclxix"));
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 99LL, std::string("xcix"));
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 22LL, std::string("xxii"));
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 51LL, std::string("li"));
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 887LL, std::string("dccclxxxvii"));
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 52LL, std::string("lii"));
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 890LL, std::string("dcccxc"));
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 63LL, std::string("lxiii"));
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 12LL, std::string("xii"));
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 62LL, std::string("lxii"));
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 55LL, std::string("lv"));
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 54LL, std::string("liv"));
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 14LL, std::string("xiv"));
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 21LL, std::string("xxi"));
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 45LL, std::string("xlv"));
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 107LL, std::string("cvii"));
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 13LL, std::string("xiii"));
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 20LL, std::string("xx"));
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 398LL, std::string("cccxcviii"));
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 106LL, std::string("cvi"));
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 98LL, std::string("xcviii"));
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 53LL, std::string("liii"));
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 23LL, std::string("xxiii"));
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 115LL, std::string("cxv"));
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 105LL, std::string("cv"));
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 44LL, std::string("xliv"));
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 56LL, std::string("lvi"));
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 32LL, std::string("xxxii"));
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 104LL, std::string("civ"));
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 97LL, std::string("xcvii"));
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 57LL, std::string("lvii"));
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 892LL, std::string("dcccxcii"));
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 31LL, std::string("xxxi"));
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 397LL, std::string("cccxcvii"));
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 886LL, std::string("dccclxxxvi"));
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 875LL, std::string("dccclxxv"));
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 64LL, std::string("lxiv"));
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 30LL, std::string("xxx"));
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 26LL, std::string("xxvi"));
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 50LL, std::string("l"));
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 96LL, std::string("xcvi"));
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 91LL, std::string("xci"));
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 46LL, std::string("xlvi"));
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 867LL, std::string("dccclxvii"));
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 885LL, std::string("dccclxxxv"));
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 866LL, std::string("dccclxvi"));
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 18LL, std::string("xviii"));
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 89LL, std::string("lxxxix"));
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 88LL, std::string("lxxxviii"));
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 883LL, std::string("dccclxxxiii"));
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 15LL, std::string("xv"));
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 884LL, std::string("dccclxxxiv"));
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 29LL, std::string("xxix"));
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 276LL, std::string("cclxxvi"));
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 388LL, std::string("ccclxxxviii"));
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 877LL, std::string("dccclxxvii"));
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 935LL, std::string("cmxxxv"));
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 999LL, std::string("cmxcix"));
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 864LL, std::string("dccclxiv"));
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 923LL, std::string("cmxxiii"));
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 603LL, std::string("dciii"));
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 843LL, std::string("dcccxliii"));
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, 936LL, std::string("cmxxxvi"));
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, 934LL, std::string("cmxxxiv"));
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, 865LL, std::string("dccclxv"));
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, 878LL, std::string("dccclxxviii"));
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, 937LL, std::string("cmxxxvii"));
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, 389LL, std::string("ccclxxxix"));
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 933LL, std::string("cmxxxiii"));
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, 876LL, std::string("dccclxxvi"));
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, 95LL, std::string("xcv"));
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, 932LL, std::string("cmxxxii"));
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, 998LL, std::string("cmxcviii"));
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, 924LL, std::string("cmxxiv"));
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, 997LL, std::string("cmxcvii"));
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, 938LL, std::string("cmxxxviii"));
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, 386LL, std::string("ccclxxxvi"));
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, 925LL, std::string("cmxxv"));
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, 385LL, std::string("ccclxxxv"));
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, 922LL, std::string("cmxxii"));
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, 387LL, std::string("ccclxxxvii"));
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, 602LL, std::string("dcii"));
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, 842LL, std::string("dcccxlii"));
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, 921LL, std::string("cmxxi"));
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, 275LL, std::string("cclxxv"));
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, 863LL, std::string("dccclxiii"));
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, 840LL, std::string("dcccxl"));
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, 277LL, std::string("cclxxvii"));
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, 931LL, std::string("cmxxxi"));
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, 930LL, std::string("cmxxx"));
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, 844LL, std::string("dcccxliv"));
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, 274LL, std::string("cclxxiv"));
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, 927LL, std::string("cmxxvii"));
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, 384LL, std::string("ccclxxxiv"));
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, 928LL, std::string("cmxxviii"));
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, 845LL, std::string("dcccxlv"));
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, 841LL, std::string("dcccxli"));
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, 27LL, std::string("xxvii"));
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, 996LL, std::string("cmxcvi"));
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, 926LL, std::string("cmxxvi"));
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, 28LL, std::string("xxviii"));
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, 604LL, std::string("dciv"));
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, 279LL, std::string("cclxxix"));
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, 601LL, std::string("dci"));
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, 278LL, std::string("cclxxviii"));
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, 273LL, std::string("cclxxiii"));
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, 929LL, std::string("cmxxix"));
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, 272LL, std::string("cclxxii"));
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, 280LL, std::string("cclxxx"));
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, 281LL, std::string("cclxxxi"));
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, 600LL, std::string("dc"));
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, 271LL, std::string("cclxxi"));
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, 605LL, std::string("dcv"));
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, 93LL, std::string("xciii"));
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, 879LL, std::string("dccclxxix"));
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, 24LL, std::string("xxiv"));
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, 995LL, std::string("cmxcv"));
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, 383LL, std::string("ccclxxxiii"));
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, 25LL, std::string("xxv"));
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, 839LL, std::string("dcccxxxix"));
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, 382LL, std::string("ccclxxxii"));
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, 606LL, std::string("dcvi"));
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, 390LL, std::string("cccxc"));
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, 599LL, std::string("dxcix"));
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, 598LL, std::string("dxcviii"));
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, 939LL, std::string("cmxxxix"));
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, 48LL, std::string("xlviii"));
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(182, 391LL, std::string("cccxci"));
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, 78LL, std::string("lxxviii"));
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, 392LL, std::string("cccxcii"));
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, 992LL, std::string("cmxcii"));
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, 79LL, std::string("lxxix"));
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, 76LL, std::string("lxxvi"));
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, 71LL, std::string("lxxi"));
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(189, 862LL, std::string("dccclxii"));
    std::cout << "ok 189 HEP_OK_TOKEN" << std::endl;
    test_check(190, 77LL, std::string("lxxvii"));
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, 861LL, std::string("dccclxi"));
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, 75LL, std::string("lxxv"));
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, 80LL, std::string("lxxx"));
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(194, 993LL, std::string("cmxciii"));
    std::cout << "ok 194 HEP_OK_TOKEN" << std::endl;
    test_check(195, 70LL, std::string("lxx"));
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, 72LL, std::string("lxxii"));
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(197, 61LL, std::string("lxi"));
    std::cout << "ok 197 HEP_OK_TOKEN" << std::endl;
    test_check(198, 282LL, std::string("cclxxxii"));
    std::cout << "ok 198 HEP_OK_TOKEN" << std::endl;
    test_check(199, 81LL, std::string("lxxxi"));
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0004() {
    test_check(200, 69LL, std::string("lxix"));
    std::cout << "ok 200 HEP_OK_TOKEN" << std::endl;
    test_check(201, 73LL, std::string("lxxiii"));
    std::cout << "ok 201 HEP_OK_TOKEN" << std::endl;
    test_check(202, 859LL, std::string("dccclix"));
    std::cout << "ok 202 HEP_OK_TOKEN" << std::endl;
    test_check(203, 74LL, std::string("lxxiv"));
    std::cout << "ok 203 HEP_OK_TOKEN" << std::endl;
    test_check(204, 846LL, std::string("dcccxlvi"));
    std::cout << "ok 204 HEP_OK_TOKEN" << std::endl;
    test_check(205, 393LL, std::string("cccxciii"));
    std::cout << "ok 205 HEP_OK_TOKEN" << std::endl;
    test_check(206, 860LL, std::string("dccclx"));
    std::cout << "ok 206 HEP_OK_TOKEN" << std::endl;
    test_check(207, 920LL, std::string("cmxx"));
    std::cout << "ok 207 HEP_OK_TOKEN" << std::endl;
    test_check(208, 847LL, std::string("dcccxlvii"));
    std::cout << "ok 208 HEP_OK_TOKEN" << std::endl;
    test_check(209, 858LL, std::string("dccclviii"));
    std::cout << "ok 209 HEP_OK_TOKEN" << std::endl;
    test_check(210, 49LL, std::string("xlix"));
    std::cout << "ok 210 HEP_OK_TOKEN" << std::endl;
    test_check(211, 82LL, std::string("lxxxii"));
    std::cout << "ok 211 HEP_OK_TOKEN" << std::endl;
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
