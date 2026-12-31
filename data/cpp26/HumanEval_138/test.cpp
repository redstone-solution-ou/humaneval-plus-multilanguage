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

static void test_check(int c, std::int64_t n, bool expected) {
    const bool result = is_equal_to_sum_even(n);
    if (result != expected) {
        std::cerr << "case " << c << ": is_equal_to_sum_even(" << n << ") returned "
                  << (result ? "true" : "false") << ", expected "
                  << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 4LL, false);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 6LL, false);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 8LL, true);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 10LL, true);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 11LL, false);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 12LL, true);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 13LL, false);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 16LL, true);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 20LL, true);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 22LL, true);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 24LL, true);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 30LL, true);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 36LL, true);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 40LL, true);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 42LL, true);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 48LL, true);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 50LL, true);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 28LL, true);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 41LL, false);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 21LL, false);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 39LL, false);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 23LL, false);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 25LL, false);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 35LL, false);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 19LL, false);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 49LL, false);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 51LL, false);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 52LL, true);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 47LL, false);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 37LL, false);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 34LL, true);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, -79LL, false);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 29LL, false);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 53LL, false);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 57LL, false);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 56LL, true);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, -2LL, false);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 0LL, false);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 2LL, false);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 5LL, false);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 9LL, false);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 15LL, false);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 27LL, false);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 100LL, true);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 105LL, false);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, -3LL, false);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 76LL, true);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 101LL, false);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 98LL, true);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 3LL, false);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 97LL, false);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 7LL, false);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 1LL, false);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 99LL, false);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, -50LL, false);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 102LL, true);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, -71LL, false);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, -1LL, false);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, -72LL, false);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, -27LL, false);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 104LL, true);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 96LL, true);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, -26LL, false);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, -39LL, false);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, -55LL, false);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, -29LL, false);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, -66LL, false);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 14LL, true);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, -42LL, false);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 77LL, false);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, -38LL, false);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, -30LL, false);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, -25LL, false);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, -34LL, false);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 78LL, true);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 103LL, false);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, -65LL, false);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, -49LL, false);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, -18LL, false);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, -7LL, false);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 75LL, false);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, -37LL, false);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, -73LL, false);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, -51LL, false);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 106LL, true);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 64LL, true);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, -52LL, false);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, -8LL, false);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, -6LL, false);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, -10LL, false);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 107LL, false);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 26LL, true);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 18LL, true);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 108LL, true);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 109LL, false);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 17LL, false);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 110LL, true);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 31LL, false);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, -98LL, false);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, -87LL, false);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, -5LL, false);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, -40LL, false);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, -88LL, false);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, -4LL, false);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 55LL, false);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, -86LL, false);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 32LL, true);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 54LL, true);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, -68LL, false);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, -90LL, false);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, -91LL, false);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, -78LL, false);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, -80LL, false);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    std::cout << "OK\n";
    return 0;
}
