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

#include <cstdio>

static std::string test_show(const std::vector<std::int64_t>& values) {
    std::string text = "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) text += ", ";
        text += std::to_string(values[i]);
    }
    return text + "}";
}

static void test_check(int c, const std::string& music_string,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = parse_music(music_string);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, std::string(""), std::vector<std::int64_t>{});
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, std::string("o o o o"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 4LL});
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, std::string(".| .| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::string("o| o| .| .| o o o o"), std::vector<std::int64_t>{2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::string("o| .| o| .| o o| o o|"), std::vector<std::int64_t>{2LL, 1LL, 2LL, 1LL, 4LL, 2LL, 4LL, 2LL});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::string("o o| o| o|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::string(".| .| o| o| .|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 1LL});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::string("o| o| o| .| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::string(".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::string(".| .| o| o| .| .| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::string("o| .| .| .| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::string("o| o| o| o| .| .| .| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::string(".| o| .| o| o| .| o| .|"), std::vector<std::int64_t>{1LL, 2LL, 1LL, 2LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::string("o o| o| o| o| o| o| o|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::string(".| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, std::string(".| .| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::string("o| o| o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::string("o| o| o| o| .| .| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL});
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, std::string("o o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, std::string("o| o|"), std::vector<std::int64_t>{2LL, 2LL});
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, std::string(".| .| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL});
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, std::string("o| .| .| .| o| o| .| .| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 1LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::string("o| o| o| o| o| .| .| .| .| o| .| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, std::string("o o| o| o| o|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, std::string("o| o| o| o| o| o"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, std::string("o| o| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 1LL});
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, std::string("o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL});
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::string("o o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::string("o| o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, std::string("o| .| .| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, std::string("o| o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, std::string("o|"), std::vector<std::int64_t>{2LL});
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::string("o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::string("o| o"), std::vector<std::int64_t>{2LL, 4LL});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, std::string("o| .| .| o| o| .| .| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, std::string(".| .| o| o| o| o o o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL});
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, std::string("o| o| o| o"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::string("o o| o"), std::vector<std::int64_t>{4LL, 2LL, 4LL});
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, std::string("o| .| .| .| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 1LL, 2LL});
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, std::string("o o| o| .| .| o| o| o| o| o| .| o o o o o o o o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, std::string("o"), std::vector<std::int64_t>{4LL});
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, std::string("o o"), std::vector<std::int64_t>{4LL, 4LL});
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, std::string("o o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::string(".| .| o| o| o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 4LL});
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, std::string("o o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 4LL});
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, std::string("o| .| .| o| o| .| .| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, std::string("o| .|"), std::vector<std::int64_t>{2LL, 1LL});
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::string("o| .| .| o| o| .| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL, 1LL, 2LL});
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, std::string(".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o| .| .| .| o| o| o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 2LL, 1LL, 1LL, 1LL, 2LL, 2LL, 4LL});
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::string(".| .| o| o| o o o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 4LL, 4LL, 4LL});
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, std::string("o o| o| .| o| o| o| o| o| o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::string("o| o o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, std::string(".| .| o| o| o| o| o| .| o| o| o| o| o| o o o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 2LL, 2LL});
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::string("o o| o| o o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 4LL, 2LL, 4LL});
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::string("o| .| o| .|"), std::vector<std::int64_t>{2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, std::string("o| o o| o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, std::string("o| .| .| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, std::string("o| o| o| o| .| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::string(".| .| o"), std::vector<std::int64_t>{1LL, 1LL, 4LL});
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, std::string("o| o| o| o| o| o| o| .| .| .| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, std::string("o| o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, std::string("o| o| o"), std::vector<std::int64_t>{2LL, 2LL, 4LL});
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, std::string("o| .| o| o| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::string("o| o| o| o o| o| o| o| o| o| o| .| o| .| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 1LL, 2LL, 2LL});
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, std::string(".| .| o| o| o| o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::string("o| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 1LL});
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::string("o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, std::string("o o| o| o o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 4LL, 4LL});
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::string("o| o| o| o| o| o| o| .| .| .| .| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, std::string("o| .| .| .| o| o| o o| o"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 1LL, 2LL, 2LL, 4LL, 2LL, 4LL});
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::string("o| .| .| .| .| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, std::string(".| .| o| o| .| .| o| o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o| .| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 1LL, 1LL, 2LL, 4LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 2LL});
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, std::string("o o| o| .| .| o| o| o| o| o| o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, std::string("o o| .|"), std::vector<std::int64_t>{4LL, 2LL, 1LL});
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, std::string("o o o"), std::vector<std::int64_t>{4LL, 4LL, 4LL});
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, std::string("o o|"), std::vector<std::int64_t>{4LL, 2LL});
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::string(".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o| .| .| .| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 2LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, std::string("o o| o| .| o o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 4LL, 2LL, 2LL, 4LL});
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, std::string("o| o o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL});
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, std::string(".| .| o| o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 4LL});
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, std::string("o| o| o| o| .| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 2LL});
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, std::string("o o| o| o o o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 4LL, 4LL, 4LL});
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, std::string("o| .| .| o| o| .| o"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL, 1LL, 4LL});
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, std::string(".| .| o| o| o| o| .| .| o| o| o| o o o"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL});
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, std::string("o| o| o| o| o| o| o| o| o| .| .| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL});
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, std::string("o o| o| .| o| o| o| o| o| o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, std::string("o| o .| o| .|"), std::vector<std::int64_t>{2LL, 4LL, 1LL, 2LL, 1LL});
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, std::string("o| o| o| o| .| .| .| .| o| .| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, std::string("o .|"), std::vector<std::int64_t>{4LL, 1LL});
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, std::string(".| .| o o"), std::vector<std::int64_t>{1LL, 1LL, 4LL, 4LL});
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, std::string("o| o| o| .| o| .| o| .|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 1LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, std::string("o| o .|"), std::vector<std::int64_t>{2LL, 4LL, 1LL});
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, std::string(".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o| .| .| .| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, std::string("o| .| .| o| o| o|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL, 2LL});
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, std::string(".| .| o| o| o| o| .| .| o| o| o| o| o o| o o o| .| .| .| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, std::string(".| o"), std::vector<std::int64_t>{1LL, 4LL});
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, std::string(".| .| o .|"), std::vector<std::int64_t>{1LL, 1LL, 4LL, 1LL});
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, std::string(".| .| o| o| o|"), std::vector<std::int64_t>{1LL, 1LL, 2LL, 2LL, 2LL});
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, std::string("o| .| .| .| .| o| .| o| .|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 1LL, 1LL, 2LL, 1LL, 2LL, 1LL});
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, std::string("o| o| .| o|"), std::vector<std::int64_t>{2LL, 2LL, 1LL, 2LL});
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, std::string("o| .| .| o| o| o| o| o| .|"), std::vector<std::int64_t>{2LL, 1LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL});
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, std::string("o| o| o| o| o| .| .| .| .| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 2LL, 2LL});
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, std::string("o| o| o| o| o o| o| o| o| o| o| o| .| o| .| o| o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 2LL, 1LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, std::string("o o o o| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, std::string("o| .| o| .| .| o| .| .| o| .| o| .| o| .| o| .| .| o|"), std::vector<std::int64_t>{2LL, 1LL, 2LL, 1LL, 1LL, 2LL, 1LL, 1LL, 2LL, 1LL, 2LL, 1LL, 2LL, 1LL, 2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, std::string("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, std::string(".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, std::string("o o o| o o| o| o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL});
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, std::string("o| o| o| o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, std::string(".| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, std::string(".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL});
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, std::string("o o| o| o| o| o|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, std::string("o| o| o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, std::string(".|"), std::vector<std::int64_t>{1LL});
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, std::string("o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, std::string(".| .| .| .| o o o o o o o| o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, std::string("o| .| o| .| .| o| .| .| o .| o| .| o| .| .| o|"), std::vector<std::int64_t>{2LL, 1LL, 2LL, 1LL, 1LL, 2LL, 1LL, 1LL, 4LL, 1LL, 2LL, 1LL, 2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, std::string("o| o| o| o| o| o| o| o"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 4LL});
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, std::string("o| o| o o| o| o"), std::vector<std::int64_t>{2LL, 2LL, 4LL, 2LL, 2LL, 4LL});
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, std::string("o| o| o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 2LL});
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL});
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, std::string("o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, std::string("o o o| o| .| .|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, std::string("o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, std::string(".| .|"), std::vector<std::int64_t>{1LL, 1LL});
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, std::string("o o| o o| o o| o o| o o| o o| o o| o| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 1LL});
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, std::string("o| o o| o o| o| o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL});
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, std::string("o o o| o| o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 2LL, 2LL});
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o o| o o| o| o| .| .| o| o"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 4LL});
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, std::string("o| o| o o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{2LL, 2LL, 4LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, std::string("o o| o o| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL});
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, std::string("o| o| o o o o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL});
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, std::string("o| .| o| .| .| o| .| .| o| .| o| .| o| .| o| .| .| o"), std::vector<std::int64_t>{2LL, 1LL, 2LL, 1LL, 1LL, 2LL, 1LL, 1LL, 2LL, 1LL, 2LL, 1LL, 2LL, 1LL, 2LL, 1LL, 1LL, 4LL});
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, std::string(".| .| .| .| o o o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, std::string("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, std::string(".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, std::string("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 1LL, 4LL});
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .| o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL});
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, std::string("o| o| o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .| o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o| o o o o o o o| o| o| .| .| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, std::string("o o o| o o| o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, std::string("o o| o| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, std::string("o| o o| o o| o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, std::string("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .| o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, std::string(".| .| .| .| o o o o| o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, std::string("o o o| o o| o"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 2LL, 4LL});
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o| o| o| o| .| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL});
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, std::string("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| o"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL});
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, std::string("o o o| o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 2LL});
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, std::string("o o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 1LL, 1LL});
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, std::string("o o| o| o| o o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, std::string("o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL});
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, std::string("o| o| o o o o o o o o o| o o o o o o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL});
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, std::string("o o| o o| o o| o o| o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, std::string("o| o o| .| .| o|"), std::vector<std::int64_t>{2LL, 4LL, 2LL, 1LL, 1LL, 2LL});
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, std::string("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| o o| o| o| o| o o| o| o| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 2LL, 2LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, std::string("o| o| o o o o o o o o o| o o o| o o| o| o| o| o|"), std::vector<std::int64_t>{2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, std::string("o| o| o| o| o o| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| o|"), std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 2LL});
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, std::string("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, std::string("o o o o o|"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 4LL, 2LL});
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, std::string("o o o o o o o o"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL});
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, std::string("o o o| o| o .| .| .| .| o o| o .| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o| o| o| o| o o o o o o o o o o o o o o o o o o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 2LL, 4LL, 1LL, 1LL, 1LL, 1LL, 4LL, 2LL, 4LL, 1LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL});
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, std::string("o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL});
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, std::string("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, std::string("o o o| o o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 2LL});
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, std::string(".| o o| o o o| .| o o| o o o| o o o| o"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL});
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, std::string("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, std::string("o o o| o"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL});
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, std::string("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o| o o| o| o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, std::string(".| .| .| .| o o o o o o o o| o o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, std::string("o o o| o o"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 4LL});
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, std::string("o o| o o| o| o|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 2LL});
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, std::string(".| o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o o| o o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, std::string("o o| o o| o| o"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL, 4LL});
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, std::string("o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(182, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 4LL});
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, std::string(".| .| .| .| o o o o o o o o| o o o o o| o o| o| o .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o| o o| o o o| o o o o o o o o| o o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 2LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, std::string("o o| o o| o o| o o| o o| o o| o o| o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, std::string(".| .| .| .| o o o o o o o o| o o o o o| o o| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 1LL});
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, std::string("o o| o o| o|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, std::string("o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(189, std::string("o o o| o .| .| .| .| o o o o o o o o| o o o o o o o| o| o"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL});
    std::cout << "ok 189 HEP_OK_TOKEN" << std::endl;
    test_check(190, std::string(".| o o| o o o| .| o o| o o o| .| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, std::string("o o| o o| o"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL});
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, std::string(".| .| .| .| o o o o o o o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 1LL, 1LL});
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, std::string(".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(194, std::string(".| o| o| o .|"), std::vector<std::int64_t>{1LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 194 HEP_OK_TOKEN" << std::endl;
    test_check(195, std::string(".| .| .| .| o o o o o o o o| o o o| o .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 1LL});
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, std::string("o o o o| o|"), std::vector<std::int64_t>{4LL, 4LL, 4LL, 2LL, 2LL});
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(197, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 1LL});
    std::cout << "ok 197 HEP_OK_TOKEN" << std::endl;
    test_check(198, std::string("o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 198 HEP_OK_TOKEN" << std::endl;
    test_check(199, std::string(".| .| .| .| .| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL, 1LL, 1LL});
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0004() {
    test_check(200, std::string("o o| o o| o o| o o| o o| o o| o| o| o o o| o .| .| .| .| o o o o o o o o| o o o o o o o| o| o o| o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 4LL, 4LL, 2LL, 4LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 2LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 200 HEP_OK_TOKEN" << std::endl;
    test_check(201, std::string(".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o o| o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 201 HEP_OK_TOKEN" << std::endl;
    test_check(202, std::string("o o| o|"), std::vector<std::int64_t>{4LL, 2LL, 2LL});
    std::cout << "ok 202 HEP_OK_TOKEN" << std::endl;
    test_check(203, std::string(".| o o| o o o| .| o o| o o o| .| o o o o o o| o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 4LL, 1LL});
    std::cout << "ok 203 HEP_OK_TOKEN" << std::endl;
    test_check(204, std::string("o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 204 HEP_OK_TOKEN" << std::endl;
    test_check(205, std::string("o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 2LL});
    std::cout << "ok 205 HEP_OK_TOKEN" << std::endl;
    test_check(206, std::string(".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 206 HEP_OK_TOKEN" << std::endl;
    test_check(207, std::string(".| .| .| .| o o| o o o o o o| o o o o o| o o| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 2LL, 1LL});
    std::cout << "ok 207 HEP_OK_TOKEN" << std::endl;
    test_check(208, std::string(".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| o o o| o"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 4LL, 4LL, 2LL, 4LL});
    std::cout << "ok 208 HEP_OK_TOKEN" << std::endl;
    test_check(209, std::string(".| .| .| .| o o o o o o o o| o o o o o .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 1LL});
    std::cout << "ok 209 HEP_OK_TOKEN" << std::endl;
    test_check(210, std::string("o o| o o| o o| o o| o o| o o o| o o| o o| o o| o o| o o| o|"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 2LL});
    std::cout << "ok 210 HEP_OK_TOKEN" << std::endl;
    test_check(211, std::string("o| o o"), std::vector<std::int64_t>{2LL, 4LL, 4LL});
    std::cout << "ok 211 HEP_OK_TOKEN" << std::endl;
    test_check(212, std::string(".| .| .| .| o o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 212 HEP_OK_TOKEN" << std::endl;
    test_check(213, std::string("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o"), std::vector<std::int64_t>{4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL});
    std::cout << "ok 213 HEP_OK_TOKEN" << std::endl;
    test_check(214, std::string(".| .| .| .| .| .| .| .| o| o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 4LL, 4LL, 4LL, 4LL, 4LL, 4LL, 2LL, 2LL, 2LL, 1LL, 1LL});
    std::cout << "ok 214 HEP_OK_TOKEN" << std::endl;
    test_check(215, std::string("o o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|"), std::vector<std::int64_t>{4LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 215 HEP_OK_TOKEN" << std::endl;
    test_check(216, std::string(".| o o| o o o| .| o o| o o o o| o .|"), std::vector<std::int64_t>{1LL, 4LL, 2LL, 4LL, 4LL, 2LL, 1LL, 4LL, 2LL, 4LL, 4LL, 4LL, 2LL, 4LL, 1LL});
    std::cout << "ok 216 HEP_OK_TOKEN" << std::endl;
    test_check(217, std::string(".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|"), std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL});
    std::cout << "ok 217 HEP_OK_TOKEN" << std::endl;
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
