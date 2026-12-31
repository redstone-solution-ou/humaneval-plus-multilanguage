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
    const std::int64_t result = car_race_collision(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 2LL, 4LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 3LL, 9LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 4LL, 16LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 8LL, 64LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 10LL, 100LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 5LL, 25LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 6LL, 36LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 12LL, 144LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 15LL, 225LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 20LL, 400LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 1LL, 1LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 25LL, 625LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 7LL, 49LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 100LL, 10000LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 500LL, 250000LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 24LL, 576LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 101LL, 10201LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 14LL, 196LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 99LL, 9801LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 23LL, 529LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 19LL, 361LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 47LL, 2209LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 48LL, 2304LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 46LL, 2116LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 26LL, 676LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 499LL, 249001LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 27LL, 729LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 98LL, 9604LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 28LL, 784LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 18LL, 324LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 45LL, 2025LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 498LL, 248004LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 13LL, 169LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 102LL, 10404LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 11LL, 121LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 17LL, 289LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 501LL, 251001LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 68LL, 4624LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 21LL, 441LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 30LL, 900LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 10000LL, 100000000LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 987654LL, 975460423716LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 1000LL, 1000000LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 1002LL, 1004004LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 97LL, 9409LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 9999LL, 99980001LL);
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 987653LL, 975458448409LL);
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 22LL, 484LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 29LL, 841LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 10001LL, 100020001LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 16LL, 256LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 31LL, 961LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 9998LL, 99960004LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 89LL, 7921LL);
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 44LL, 1936LL);
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 9997LL, 99940009LL);
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 1003LL, 1006009LL);
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 83LL, 6889LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 43LL, 1849LL);
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 84LL, 7056LL);
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 100000LL, 10000000000LL);
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 1000000000LL, 1000000000000000000LL);
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 59LL, 3481LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 58LL, 3364LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 999LL, 998001LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 987652LL, 975456473104LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, 998LL, 996004LL);
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, 57LL, 3249LL);
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, 997LL, 994009LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, 996LL, 992016LL);
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, 56LL, 3136LL);
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, 9LL, 81LL);
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, 55LL, 3025LL);
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, 92LL, 8464LL);
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, 50LL, 2500LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 42LL, 1764LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 54LL, 2916LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 53LL, 2809LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, 87LL, 7569LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    std::cout << "OK\n";
    return 0;
}
