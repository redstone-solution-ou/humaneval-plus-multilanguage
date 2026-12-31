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
    const std::int64_t result = get_max_triples(n);
    if (result != expected) {
        std::cerr << "case " << c << ": get_max_triples(" << n << ") returned "
                  << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 5LL, 1LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 6LL, 4LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 10LL, 36LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 100LL, 53361LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 1LL, 0LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 2LL, 0LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 3LL, 0LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 4LL, 1LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 7LL, 10LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 12LL, 60LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 15LL, 130LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 20LL, 321LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 25LL, 736LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 30LL, 1260LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 29LL, 1089LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 16LL, 175LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 19LL, 306LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 18LL, 240LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 17LL, 185LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 21LL, 399LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 26LL, 764LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 31LL, 1450LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 11LL, 39LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 22LL, 490LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 8LL, 11LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 27LL, 900LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 24LL, 616LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 32LL, 1495LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 28LL, 1053LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 33LL, 1705LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 23LL, 511LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 9LL, 21LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 14LL, 94LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 13LL, 88LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 34LL, 1936LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 35LL, 1991LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 36LL, 2244LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 49LL, 6016LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 37LL, 2520LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 73LL, 20448LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 77LL, 23425LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 50LL, 6136LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 74LL, 20724LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 75LL, 21900LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 76LL, 23125LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 38LL, 2586LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 78LL, 24700LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 48LL, 5520LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 51LL, 6664LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 52LL, 7225LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 98LL, 49136LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 79LL, 26026LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 53LL, 7361LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 72LL, 19320LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 42LL, 3640LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 41LL, 3289LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 99LL, 51216LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 80LL, 26351LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 54LL, 7956LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 40LL, 3211LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 68LL, 15961LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 39LL, 2886LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 81LL, 27729LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 67LL, 15730LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 69LL, 16951LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 43LL, 4018LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 61LL, 11800LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 70LL, 17986LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 65LL, 13881LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 71LL, 18239LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 102LL, 56100LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 101LL, 53889LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 82LL, 29160LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 47LL, 5055LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 46LL, 4950LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 66LL, 14784LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 45LL, 4515LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 57LL, 9405LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 60LL, 11020LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, 58LL, 10108LL);
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, 59LL, 10279LL);
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, 103LL, 58378LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 97LL, 48640LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 56LL, 8739LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, 104LL, 58939LL);
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, 96LL, 46624LL);
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, 44LL, 4109LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, 105LL, 61285LL);
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, 83LL, 29511LL);
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, 95LL, 44671LL);
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, 94LL, 44206LL);
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, 64LL, 13671LL);
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, 84LL, 30996LL);
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, 85LL, 32536LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 63LL, 12810LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, 86LL, 32914LL);
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, 55LL, 8586LL);
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, 87LL, 34510LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, 62LL, 11990LL);
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, 200LL, 431211LL);
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, 199LL, 429066LL);
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, 201LL, 439989LL);
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, 198LL, 420420LL);
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, 202LL, 448900LL);
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, 90LL, 38280LL);
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, 91LL, 40050LL);
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, 92LL, 40485LL);
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, 203LL, 451111LL);
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, 93LL, 42315LL);
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, 197LL, 411905LL);
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, 196LL, 409825LL);
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, 195LL, 401440LL);
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, 194LL, 393184LL);
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, 204LL, 460156LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 88LL, 36163LL);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    std::cout << "OK\n";
    return 0;
}
