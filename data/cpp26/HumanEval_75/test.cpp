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

static void test_check(int c, std::int64_t a, bool expected) {
    const bool result = is_multiply_prime(a);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << std::boolalpha << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 5LL, false);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 30LL, true);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 8LL, true);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 10LL, false);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 33LL, false);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 49LL, false);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 77LL, false);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 91LL, false);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 99LL, true);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 6LL, false);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 90LL, false);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 98LL, true);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 25LL, false);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 21LL, false);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 48LL, false);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 20LL, true);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 22LL, false);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 32LL, false);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 26LL, false);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 78LL, true);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 19LL, false);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 47LL, false);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 31LL, false);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 29LL, false);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, -98LL, false);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, -37LL, false);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, -38LL, false);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 28LL, true);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 18LL, true);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 23LL, false);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, -92LL, false);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, -2LL, false);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 57LL, false);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, -99LL, false);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 58LL, false);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 56LL, false);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, -1LL, false);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 92LL, true);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 1LL, false);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, -80LL, false);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 34LL, false);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, -75LL, false);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, -100LL, false);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, -95LL, false);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 16LL, false);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, -94LL, false);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 17LL, false);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 59LL, false);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, -7LL, false);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 93LL, false);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, -82LL, false);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, -15LL, false);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, -81LL, false);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, -96LL, false);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, -74LL, false);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 2LL, false);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 3LL, false);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 7LL, false);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 97LL, false);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 42LL, true);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, -101LL, false);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 43LL, false);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 44LL, true);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 45LL, true);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, -56LL, false);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 60LL, false);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, -55LL, false);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 46LL, false);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 62LL, false);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 55LL, false);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 61LL, false);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 41LL, false);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 40LL, false);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, -57LL, false);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 63LL, true);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, -102LL, false);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 52LL, true);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, -72LL, false);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, -97LL, false);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 94LL, false);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 12LL, true);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 89LL, false);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 53LL, false);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 0LL, false);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 64LL, false);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, -58LL, false);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 65LL, false);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, -71LL, false);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 95LL, false);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 35LL, false);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, -70LL, false);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 96LL, false);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, -59LL, false);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 15LL, false);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, -33LL, false);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    std::cout << "OK\n";
    return 0;
}
