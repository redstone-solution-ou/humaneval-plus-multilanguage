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

static std::string test_show(const std::vector<std::tuple<std::int64_t, std::int64_t>>& items)
{
    std::string out = "{";
    for (bool first = true; const auto& [row, col] : items) {
        if (!first) {
            out += ", ";
        }
        first = false;
        out += std::format("{{{}, {}}}", row, col);
    }
    out += "}";
    return out;
}

static void test_check(int c,
                       const std::vector<std::vector<std::int64_t>>& lst,
                       std::int64_t x,
                       const std::vector<std::tuple<std::int64_t, std::int64_t>>& expected)
{
    const std::vector<std::tuple<std::int64_t, std::int64_t>> result = get_row(lst, x);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 1LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 1LL}});
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 1LL, 3LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 1LL, 4LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 1LL, 5LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 1LL, 6LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{6LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{6LL, 0LL}});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::vector<std::vector<std::int64_t>>{}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{2LL, 2LL}});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 7LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL, 4LL}, std::vector<std::int64_t>{4LL, 8LL, -1LL, 1LL}, std::vector<std::int64_t>{0LL}, std::vector<std::int64_t>{5LL, 5LL, 5LL, -3LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{0LL, 0LL, 0LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}});
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}, std::vector<std::int64_t>{7LL, 8LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::vector<std::vector<std::int64_t>>{}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 3LL, 4LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 7LL}, std::vector<std::int64_t>{7LL, 8LL, 9LL, 10LL, 11LL}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL}, std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL}, std::vector<std::int64_t>{3LL, 3LL, 3LL}, std::vector<std::int64_t>{4LL, 4LL}, std::vector<std::int64_t>{5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{4LL, 7LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 6LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}});
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 3LL, 4LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 6LL, 7LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 6LL, 7LL}, std::vector<std::int64_t>{7LL, 8LL, 9LL, 10LL, 11LL}, std::vector<std::int64_t>{2LL, 3LL, 4LL}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 2LL}});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{0LL, 0LL, 0LL}}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}});
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 1LL, 1LL, 1LL}, std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL}, std::vector<std::int64_t>{3LL, 3LL, 3LL}, std::vector<std::int64_t>{4LL, 4LL}, std::vector<std::int64_t>{5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL}, std::vector<std::int64_t>{2LL, 2LL, 2LL, 2LL, 2LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{4LL, 7LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 6LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}});
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{0LL, 1LL, 1LL}, std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 3LL, 4LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 7LL}, std::vector<std::int64_t>{7LL, 8LL, 9LL, 10LL, 11LL}, std::vector<std::int64_t>{7LL, 8LL, 9LL, 10LL, 11LL}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(25, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{0LL, 1LL, 1LL}, std::vector<std::int64_t>{}}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 3LL, 4LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 7LL}, std::vector<std::int64_t>{7LL, 8LL, 9LL, 10LL, 11LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{3LL, 2LL}});
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{-1LL, 0LL, 0LL, 0LL, 0LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{2LL, 3LL}});
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{7LL, 8LL, 7LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(30, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, std::vector<std::int64_t>{0LL, 0LL, 0LL}}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, std::vector<std::int64_t>{0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}});
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}, std::vector<std::int64_t>{3LL, 1LL, 2LL, 3LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL}, std::vector<std::int64_t>{0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, std::vector<std::int64_t>{0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 0LL, 0LL, 0LL, 0LL}, std::vector<std::int64_t>{0LL, 0LL, 0LL}}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{-3LL, 35LL, 54LL, 0LL, -3LL, -92LL, 68LL, 7LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{2LL, 3LL}});
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 3LL, 4LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 7LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}}, 8LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL, 11LL, 3LL}, std::vector<std::int64_t>{1LL, 11LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL, 7LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}, std::vector<std::int64_t>{3LL, 1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}});
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}});
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 3LL, 2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}});
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 11LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 9LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 7LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}});
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}});
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 1LL}});
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 0LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
    test_check(50, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}});
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(52, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 9LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 9LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 2LL}});
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, -98LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 62LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}});
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, -27LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, -27LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 9LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 9LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 3LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 62LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, -27LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 7LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 7LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 9LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 8LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 8LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 49LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL, 0LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}});
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 1LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 34LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, std::vector<std::vector<std::int64_t>>{}, -89LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, std::vector<std::vector<std::int64_t>>{}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}});
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{3LL, 2LL, 2LL}, std::vector<std::int64_t>{1LL, 2LL, 9LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 2LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 8LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}}, -27LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(92, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 62LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, -98LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 34LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, std::vector<std::vector<std::int64_t>>{}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL, 3LL, 5LL, -66LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 11LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 9LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 7LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}});
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 0LL}});
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}}, -27LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
    test_check(100, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 1LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL, 0LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 74LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(103, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 45LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(106, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL, 1LL, 0LL, 1LL, 1LL, 0LL, 1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL, 0LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 6LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}});
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}}, -26LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}});
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 4LL, 5LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 4LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 62LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{-6LL, -38LL, 25LL, 3LL, 45LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, -98LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(114, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{3LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 1LL}});
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, std::vector<std::vector<std::int64_t>>{}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 13LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, -73LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}}, 8LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 44LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}});
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{4LL, 5LL, 6LL}, std::vector<std::int64_t>{7LL, 8LL, 9LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL, 1LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}});
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL}, std::vector<std::int64_t>{1LL, 2LL, 3LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}});
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL, 3LL, 4LL, 5LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}});
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{2LL}, std::vector<std::int64_t>{3LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}});
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(131, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{3LL, 2LL}});
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(133, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 10LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 8LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 6LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}});
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{-59LL, 0LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{-59LL, 0LL}}, 80LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}});
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}}, 80LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(139, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}});
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL, 3LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}, std::vector<std::int64_t>{5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, 4LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, std::vector<std::vector<std::int64_t>>{}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 3LL, 2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}}, -95LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 6LL, 5LL, 3LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
    test_check(150, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 4LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{1LL, 1LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}}, 10LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{3LL, 3LL}});
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{80LL, 2LL, 1LL}, std::vector<std::int64_t>{80LL, 2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{80LL, 2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{80LL, 2LL, 1LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{4LL, 3LL}});
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(158, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, std::vector<std::vector<std::int64_t>>{}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{11LL, 1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL}}, 8LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{2LL, 1LL}}, 11LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 0LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 0LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 0LL, 1LL}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}});
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 3LL, 2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}}, -96LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{-59LL, 0LL}, std::vector<std::int64_t>{-59LL, 0LL}}, 80LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}});
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 2LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 2LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 2LL}, std::vector<std::int64_t>{2LL, 2LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{3LL, 3LL}});
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{11LL, 1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 3LL, 2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{1LL, 2LL}}, 11LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, std::vector<std::vector<std::int64_t>>{}, -96LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{11LL, 1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{-59LL, 11LL, 1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, std::vector<std::vector<std::int64_t>>{}, -59LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}}, 81LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{-59LL, 11LL, 1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 2LL}});
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{11LL, 1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL}, std::vector<std::int64_t>{2LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{3LL, 3LL}});
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(181, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}, std::vector<std::int64_t>{1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 11LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 9LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 7LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 1LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 11LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 9LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 7LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 5LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 3LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 1LL}});
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(182, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{-59LL, 11LL, 1LL}}, 81LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}}, 0LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}}, -28LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}}, -32LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}, std::vector<std::int64_t>{5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, 5LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 10LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 8LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 6LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 10LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 8LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 6LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 4LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 2LL}, std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}});
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(189, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{1LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{2LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{3LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{5LL, 0LL}});
    std::cout << "ok 189 HEP_OK_TOKEN" << std::endl;
    test_check(190, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, -32LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}}, 6LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{4LL, 2LL}});
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 9LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, std::vector<std::vector<std::int64_t>>{}, 79LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(194, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{2LL, 1LL, 3LL}, std::vector<std::int64_t>{1LL, 3LL, 2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL, 1LL}, std::vector<std::int64_t>{1LL}}, -96LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 194 HEP_OK_TOKEN" << std::endl;
    test_check(195, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{-59LL}}, 1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, std::vector<std::vector<std::int64_t>>{}, -58LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(198, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{1LL}}, -1LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 198 HEP_OK_TOKEN" << std::endl;
    test_check(199, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{-59LL, 0LL}, std::vector<std::int64_t>{-59LL, 0LL}, std::vector<std::int64_t>{-59LL, 0LL}}, 80LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
    test_check(200, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{11LL, 1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{2LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{0LL, 0LL}, std::tuple<std::int64_t, std::int64_t>{4LL, 0LL}});
    std::cout << "ok 200 HEP_OK_TOKEN" << std::endl;
    test_check(201, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 201 HEP_OK_TOKEN" << std::endl;
    test_check(202, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL}, std::vector<std::int64_t>{1LL, 1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{std::tuple<std::int64_t, std::int64_t>{3LL, 1LL}});
    std::cout << "ok 202 HEP_OK_TOKEN" << std::endl;
    test_check(203, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{4LL, 3LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 203 HEP_OK_TOKEN" << std::endl;
    test_check(206, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{4LL, 3LL, 2LL, 5LL}, std::vector<std::int64_t>{2LL, 1LL, 6LL}, std::vector<std::int64_t>{2LL, 1LL}, std::vector<std::int64_t>{1LL, 2LL, 2LL, 2LL}, std::vector<std::int64_t>{2LL, 1LL}}, 7LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 206 HEP_OK_TOKEN" << std::endl;
    test_check(207, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{0LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{0LL}, std::vector<std::int64_t>{1LL}}, 2LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 207 HEP_OK_TOKEN" << std::endl;
    test_check(208, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL, 1LL}, std::vector<std::int64_t>{79LL, 2LL}, std::vector<std::int64_t>{1LL, 1LL}}, 3LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 208 HEP_OK_TOKEN" << std::endl;
    test_check(209, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{0LL}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}, std::vector<std::int64_t>{}}, -32LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 209 HEP_OK_TOKEN" << std::endl;
    test_check(210, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}, std::vector<std::int64_t>{1LL}}, 81LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 210 HEP_OK_TOKEN" << std::endl;
    test_check(211, std::vector<std::vector<std::int64_t>>{std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}, std::vector<std::int64_t>{1LL, 0LL}}, 81LL, std::vector<std::tuple<std::int64_t, std::int64_t>>{});
    std::cout << "ok 211 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
