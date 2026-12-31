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
    const std::int64_t result = fib(n);
    if (result != expected) {
        std::cerr << "case " << c << ": fib(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 10LL, 55LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 1LL, 1LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 8LL, 21LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 11LL, 89LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 12LL, 144LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 0LL, 0LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 0LL, 0LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 1LL, 1LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 16LL, 987LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 2LL, 1LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 17LL, 1597LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 15LL, 610LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 14LL, 377LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 63LL, 6557470319842LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 64LL, 10610209857723LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 13LL, 233LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 3LL, 2LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 71LL, 308061521170129LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 72LL, 498454011879264LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 70LL, 190392490709135LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 35LL, 9227465LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 62LL, 4052739537881LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 69LL, 117669030460994LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 36LL, 14930352LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 34LL, 5702887LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 61LL, 2504730781961LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 67LL, 44945570212853LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 4LL, 3LL);
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 5LL, 5LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 66LL, 27777890035288LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 65LL, 17167680177565LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 74LL, 1304969544928657LL);
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 73LL, 806515533049393LL);
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 75LL, 2111485077978050LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 44LL, 701408733LL);
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 28LL, 317811LL);
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 18LL, 2584LL);
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 6LL, 8LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 45LL, 1134903170LL);
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 68LL, 72723460248141LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 29LL, 514229LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 7LL, 13LL);
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 27LL, 196418LL);
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 86LL, 420196140727489673LL);
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 60LL, 1548008755920LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    std::cout << "OK\n";
    return 0;
}
