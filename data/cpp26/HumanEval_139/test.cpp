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
    const std::int64_t result = special_factorial(n);
    if (result != expected) {
        std::cerr << "case " << c << ": special_factorial(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 4LL, 288LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 5LL, 34560LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 7LL, 125411328000LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 1LL, 1LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 2LL, 2LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 3LL, 12LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 6LL, 24883200LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 8LL, 5056584744960000LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    std::cout << "OK\n";
    return 0;
}
