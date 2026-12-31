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
    const std::int64_t result = fib4(n);
    if (result != expected) {
        std::cerr << "case " << c << ": fib4(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 5LL, 4LL);
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 8LL, 28LL);
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 10LL, 104LL);
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 12LL, 386LL);
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 1LL, 0LL);
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 2LL, 2LL);
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 3LL, 0LL);
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 4LL, 2LL);
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 6LL, 8LL);
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 7LL, 14LL);
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 9LL, 54LL);
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 11LL, 200LL);
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 15LL, 2764LL);
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 20LL, 73552LL);
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 19LL, 38158LL);
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 21LL, 141776LL);
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 16LL, 5328LL);
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 17LL, 10270LL);
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 14LL, 1434LL);
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 18LL, 19796LL);
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 22LL, 273282LL);
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 0LL, 0LL);
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 13LL, 744LL);
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 23LL, 526768LL);
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 24LL, 1015378LL);
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 41LL, 71083647136LL);
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 25LL, 1957204LL);
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(28, 26LL, 3772632LL);
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 27LL, 7271982LL);
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(33, 40LL, 36877489824LL);
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(37, 39LL, 19131675294LL);
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(39, 28LL, 14017196LL);
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 29LL, 27019014LL);
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(44, 30LL, 52080824LL);
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(47, 31LL, 100389016LL);
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 32LL, 193506050LL);
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 33LL, 372994904LL);
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
    test_check(50, 34LL, 718970794LL);
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 42LL, 137018135298LL);
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 43LL, 264110947552LL);
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(57, 38LL, 9925323044LL);
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(62, 37LL, 5149158974LL);
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 44LL, 509090219810LL);
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 35LL, 1385860764LL);
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, 45LL, 981302949796LL);
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(68, 36LL, 2671332512LL);
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(74, 50LL, 26112283777288LL);
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, 46LL, 1891522252456LL);
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, 49LL, 13546793363542LL);
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, 51LL, 50333045302120LL);
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(78, 47LL, 3646026369614LL);
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(81, 52LL, 97020064234626LL);
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, 48LL, 7027941791676LL);
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, 53LL, 187012186677576LL);
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(86, 54LL, 360477579991610LL);
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(93, 68LL, 3523669487722032972LL);
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, 67LL, 1828044717908083822LL);
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(97, 55LL, 694842876205932LL);
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(113, 61LL, 35639919326849136LL);
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, 62LL, 68698153303713410LL);
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, 63LL, 132419948094134672LL);
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, 64LL, 255247656741676658LL);
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(122, 66LL, 948371435605898616LL);
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, 65LL, 492005677466373876LL);
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    std::cout << "OK\n";
    return 0;
}
