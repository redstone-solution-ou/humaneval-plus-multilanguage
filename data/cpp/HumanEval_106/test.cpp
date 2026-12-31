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

static std::string test_show(const std::vector<std::int64_t>& values) {
    std::ostringstream out;
    out << "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) out << ", ";
        out << values[i];
    }
    out << "}";
    return out.str();
}

static void test_check(int c, std::int64_t n, const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = f(n);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 5LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL});
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 7LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL});
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 1LL, std::vector<std::int64_t>{1LL});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 3LL, std::vector<std::int64_t>{1LL, 2LL, 6LL});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 0LL, std::vector<std::int64_t>{});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 2LL, std::vector<std::int64_t>{1LL, 2LL});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 4LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 6LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 8LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 10LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(11, 15LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 20LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL, 190LL, 2432902008176640000LL});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 12LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 11LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 9LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL});
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 19LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL, 190LL});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(21, 13LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL});
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 18LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 21LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL, 190LL, 2432902008176640000LL, 231LL});
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(28, 16LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(32, 17LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 14LL, std::vector<std::int64_t>{1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    std::cout << "OK\n";
    return 0;
}
