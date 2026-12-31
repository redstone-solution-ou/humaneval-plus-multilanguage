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
    const std::int64_t result = starts_one_ends(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << result << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 1LL, 1LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 2LL, 18LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 3LL, 180LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 4LL, 1800LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 5LL, 18000LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 6LL, 180000LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 10LL, 1800000000LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 12LL, 180000000000LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 15LL, 180000000000000LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(11, 8LL, 18000000LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(16, 14LL, 18000000000000LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(18, 19LL, 1800000000000000000LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 13LL, 1800000000000LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 9LL, 180000000LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(25, 7LL, 1800000LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(28, 16LL, 1800000000000000LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(30, 17LL, 18000000000000000LL);
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(33, 11LL, 18000000000LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    std::cout << "OK\n";
    return 0;
}
