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

static std::string test_to_string(__int128 value) {
    if (value == 0) {
        return "0";
    }
    const bool negative = value < 0;
    std::string digits;
    while (value != 0) {
        const int digit = static_cast<int>(value % 10);
        digits.push_back(static_cast<char>('0' + (digit < 0 ? -digit : digit)));
        value /= 10;
    }
    if (negative) {
        digits.push_back('-');
    }
    std::ranges::reverse(digits);
    return digits;
}

// The expected value is written in decimal, because C++ has no 128-bit literals.
static void test_check(int c, std::int64_t n, const std::string& expected) {
    const std::string result = test_to_string(fibfib(n));
    if (result != expected) {
        std::cerr << "case " << c << ": fibfib(" << n << ") returned " << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, 2LL, std::string("1"));
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, 1LL, std::string("0"));
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, 5LL, std::string("4"));
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, 8LL, std::string("24"));
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, 10LL, std::string("81"));
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, 12LL, std::string("274"));
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, 14LL, std::string("927"));
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, 20LL, std::string("35890"));
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, 0LL, std::string("0"));
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, 15LL, std::string("1705"));
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, 23LL, std::string("223317"));
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, 21LL, std::string("66012"));
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, 25LL, std::string("755476"));
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, 13LL, std::string("504"));
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, 19LL, std::string("19513"));
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, 57LL, std::string("222332455004452"));
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, 22LL, std::string("121415"));
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, 24LL, std::string("410744"));
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, 56LL, std::string("120879712950776"));
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, 18LL, std::string("10609"));
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, 0LL, std::string("0"));
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, 1LL, std::string("0"));
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, 58LL, std::string("408933139743937"));
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, 11LL, std::string("149"));
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, 26LL, std::string("1389537"));
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, 60LL, std::string("1383410902447554"));
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, 4LL, std::string("2"));
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, 59LL, std::string("752145307699165"));
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, 16LL, std::string("3136"));
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, 27LL, std::string("2555757"));
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, 28LL, std::string("4700770"));
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, 3LL, std::string("1"));
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, 17LL, std::string("5768"));
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, 61LL, std::string("2544489349890656"));
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, 62LL, std::string("4680045560037375"));
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, 29LL, std::string("8646064"));
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, 30LL, std::string("15902591"));
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, 31LL, std::string("29249425"));
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, 32LL, std::string("53798080"));
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, 48LL, std::string("922906855808"));
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, 47LL, std::string("501774317241"));
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, 46LL, std::string("272809183135"));
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, 55LL, std::string("65720971788709"));
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, 49LL, std::string("1697490356184"));
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, 50LL, std::string("3122171529233"));
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, 51LL, std::string("5742568741225"));
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, 52LL, std::string("10562230626642"));
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, 53LL, std::string("19426970897100"));
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, 54LL, std::string("35731770264967"));
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, 33LL, std::string("98950096"));
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, 73LL, std::string("3814116544533214284"));
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, 34LL, std::string("181997601"));
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, 63LL, std::string("8607945812375585"));
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, 45LL, std::string("148323355432"));
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, 72LL, std::string("2073693258389777176"));
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, 98LL, std::string("15762679542071167858843489"));
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, 100LL, std::string("53324762928098149064722658"));
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, 97LL, std::string("8569995677610263592944752"));
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, 71LL, std::string("1127444240280152749"));
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, 43LL, std::string("43844049029"));
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, 9LL, std::string("44"));
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, 35LL, std::string("334745777"));
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, 44LL, std::string("80641778674"));
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, 99LL, std::string("28992087708416717612934417"));
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, 102LL, std::string("180396380815100901214157639"));
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    std::cout << "OK\n";
    return 0;
}
