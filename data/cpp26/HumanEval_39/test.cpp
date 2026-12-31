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
    const std::int64_t result = prime_fib(n);
    if (result != expected) {
        std::cerr << "case " << c << ": prime_fib(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 1LL, 2LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 2LL, 3LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 3LL, 5LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 4LL, 13LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 5LL, 89LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 6LL, 233LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 7LL, 1597LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 8LL, 28657LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 9LL, 514229LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 10LL, 433494437LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 11LL, 2971215073LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 12LL, 99194853094755497LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    std::cout << "OK\n";
    return 0;
}
