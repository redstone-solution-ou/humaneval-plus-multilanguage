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

static std::string test_show(const std::vector<std::string>& values) {
    std::string out = "[";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += '"';
        out += values[i];
        out += '"';
    }
    out += "]";
    return out;
}

static void test_check(int c, const std::vector<std::string>& strings, const std::string& prefix,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = filter_by_prefix(strings, prefix);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, std::vector<std::string>{}, std::string("john"), std::vector<std::string>{});
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, std::vector<std::string>{std::string("xxx"), std::string("asd"), std::string("xxy"), std::string("john doe"), std::string("xxxAAA"), std::string("xxx")}, std::string("xxx"), std::vector<std::string>{std::string("xxx"), std::string("xxxAAA"), std::string("xxx")});
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, std::vector<std::string>{}, std::string(""), std::vector<std::string>{});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::vector<std::string>{std::string("abc"), std::string("abcd"), std::string("abcde")}, std::string("abc"), std::vector<std::string>{std::string("abc"), std::string("abcd"), std::string("abcde")});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::vector<std::string>{std::string("xyz"), std::string("efg"), std::string("hij")}, std::string("a"), std::vector<std::string>{});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::vector<std::string>{std::string("cat"), std::string("dog"), std::string("bat")}, std::string("elephant"), std::vector<std::string>{});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("orange"), std::string("apricot"), std::string("kiwi")}, std::string("ap"), std::vector<std::string>{std::string("apple"), std::string("apricot")});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc"), std::string("ba"), std::string("bb"), std::string("bc")}, std::string("a"), std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc")});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::vector<std::string>{std::string("zzz"), std::string("zzz"), std::string("zzz")}, std::string("z"), std::vector<std::string>{std::string("zzz"), std::string("zzz"), std::string("zzz")});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("house")}, std::string("h"), std::vector<std::string>{std::string("hello"), std::string("house")});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::vector<std::string>{std::string("apple"), std::string("orange"), std::string("banana")}, std::string("b"), std::vector<std::string>{std::string("banana")});
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::vector<std::string>{std::string("python"), std::string("java"), std::string("javascript"), std::string("c++")}, std::string("java"), std::vector<std::string>{std::string("java"), std::string("javascript")});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("heworldlo"), std::string("house")}, std::string("h"), std::vector<std::string>{std::string("hello"), std::string("heworldlo"), std::string("house")});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::vector<std::string>{std::string("cat"), std::string("dog")}, std::string("apricot"), std::vector<std::string>{});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("heworldlo"), std::string("house")}, std::string("hh"), std::vector<std::string>{});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::vector<std::string>{std::string("world"), std::string("heworldlo"), std::string("house")}, std::string("h"), std::vector<std::string>{std::string("heworldlo"), std::string("house")});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("orange"), std::string("apricot"), std::string("kiwi")}, std::string("a"), std::vector<std::string>{std::string("apple"), std::string("apricot")});
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("house")}, std::string(""), std::vector<std::string>{std::string("hello"), std::string("world"), std::string("house")});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(24, std::vector<std::string>{std::string("hello"), std::string("world")}, std::string(""), std::vector<std::string>{std::string("hello"), std::string("world")});
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("house")}, std::string("hh"), std::vector<std::string>{});
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::vector<std::string>{std::string("apple"), std::string("orange"), std::string("hello")}, std::string("bananab"), std::vector<std::string>{});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::vector<std::string>{std::string("xyz"), std::string("efg"), std::string("hij"), std::string("hij")}, std::string("aaaajavascript"), std::vector<std::string>{});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::vector<std::string>{std::string("apple"), std::string("orange"), std::string("banana")}, std::string("heworldlo"), std::vector<std::string>{});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc"), std::string("ba"), std::string("bb"), std::string("bc")}, std::string("banana"), std::vector<std::string>{});
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::vector<std::string>{std::string("apple"), std::string("orange"), std::string("baanana")}, std::string("z"), std::vector<std::string>{});
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::vector<std::string>{std::string("world"), std::string("hello"), std::string("world"), std::string("house")}, std::string(""), std::vector<std::string>{std::string("world"), std::string("hello"), std::string("world"), std::string("house")});
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::vector<std::string>{std::string("world"), std::string("hello"), std::string("world")}, std::string(""), std::vector<std::string>{std::string("world"), std::string("hello"), std::string("world")});
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
    test_check(50, std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc"), std::string("ba"), std::string("bb"), std::string("aa"), std::string("bc")}, std::string("banana"), std::vector<std::string>{});
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::vector<std::string>{std::string("hello"), std::string("heworldlo"), std::string("house")}, std::string("h"), std::vector<std::string>{std::string("hello"), std::string("heworldlo"), std::string("house")});
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::vector<std::string>{std::string("python"), std::string("java"), std::string("javascript"), std::string("c++")}, std::string("javakiwwi"), std::vector<std::string>{});
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::vector<std::string>{std::string("world"), std::string("house")}, std::string("h"), std::vector<std::string>{std::string("house")});
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::vector<std::string>{std::string("hello"), std::string("worlwd"), std::string("worldwd"), std::string("world")}, std::string("orange"), std::vector<std::string>{});
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::vector<std::string>{std::string("boaprictotbb"), std::string("a"), std::string("ab"), std::string("abc"), std::string("ba"), std::string("bb"), std::string("aa"), std::string("bc")}, std::string("banana"), std::vector<std::string>{});
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::vector<std::string>{std::string("hello"), std::string("world")}, std::string("apriccot"), std::vector<std::string>{});
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::vector<std::string>{std::string("hello"), std::string("bc"), std::string("world")}, std::string(""), std::vector<std::string>{std::string("hello"), std::string("bc"), std::string("world")});
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::vector<std::string>{std::string("hello"), std::string("aworlwdbcdworld")}, std::string("apriccot"), std::vector<std::string>{});
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::vector<std::string>{std::string("apple"), std::string("orange"), std::string("aboapricot"), std::string("banana")}, std::string(""), std::vector<std::string>{std::string("apple"), std::string("orange"), std::string("aboapricot"), std::string("banana")});
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::vector<std::string>{std::string("hello"), std::string("wdorld"), std::string("house")}, std::string(""), std::vector<std::string>{std::string("hello"), std::string("wdorld"), std::string("house")});
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(92, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("heworldlo")}, std::string("h"), std::vector<std::string>{std::string("hello"), std::string("heworldlo")});
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(100, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("alligator"), std::string("maple"), std::string("mops")}, std::string("a"), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("alligator")});
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, std::vector<std::string>{std::string("batman")}, std::string("superman"), std::vector<std::string>{});
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266")}, std::string("\347\224\265"), std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235")});
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bu"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")});
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage")}, std::string("fi"), std::vector<std::string>{std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film")});
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1")});
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string(""), std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")});
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("grape"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("e"), std::vector<std::string>{std::string("elderberry")});
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("c"), std::vector<std::string>{std::string("coffee"), std::string("cocoa")});
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(112, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("bulldog")}, std::string("buu"), std::vector<std::string>{});
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(113, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string(""), std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")});
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("alphabet"), std::string("abc1"), std::string("1abc")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("alphabet"), std::string("abc1")});
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string(""), std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde")});
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(117, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("applpe"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("e"), std::vector<std::string>{std::string("elderberry")});
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("\347\224\265")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1")});
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266"), std::string("\347\224\265\345\275\261")}, std::string("\347\224\265"), std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\347\224\265\345\275\261")});
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(121, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("cfidelity"), std::vector<std::string>{});
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1"), std::string("abc_")});
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(124, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("burdock"), std::string("\347\224\265\345\275\261")}, std::string(""), std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("burdock"), std::string("\347\224\265\345\275\261")});
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1")});
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("applpe"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon"), std::string("durian")}, std::string("e"), std::vector<std::string>{std::string("elderberry")});
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(128, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bu"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")});
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(130, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("ASDFGH"), std::vector<std::string>{std::string("ASDFGH")});
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampABCersand"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bu"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")});
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string("ampABCersand"), std::vector<std::string>{});
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("fiburgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("butter")}, std::string("bu"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("butter")});
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(136, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("apple"), std::vector<std::string>{});
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, std::vector<std::string>{std::string("A SD FGH"), std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("ASDFGH")}, std::string("faceless"), std::vector<std::string>{});
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(140, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, std::vector<std::string>{std::string(""), std::string(" "), std::string("\nelderberry"), std::string("\t\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string(""), std::vector<std::string>{std::string(""), std::string(" "), std::string("\nelderberry"), std::string("\t\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")});
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(144, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("bulldog"), std::string("burdock")}, std::string("buu"), std::vector<std::string>{});
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("ABC"), std::vector<std::string>{});
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(150, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("cfacetious"), std::vector<std::string>{});
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(153, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265"), std::string("abc_")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("application123"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("fiburgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("butter")}, std::string("cfidelity"), std::vector<std::string>{});
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("maple"), std::string("mops")}, std::string("a"), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("applQWERTYUIOPe"), std::string("alligator")});
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, std::vector<std::string>{std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1"), std::string("abc_")});
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string(" ")}, std::string(""), std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string(" ")});
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(160, std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string(" "), std::string("\t")}, std::string(""), std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string(" "), std::string("\t")});
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(168, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265"), std::string("budget"), std::string("abc_")}, std::string("facade"), std::vector<std::string>{});
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("AASDFGH"), std::vector<std::string>{});
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string("buds"), std::vector<std::string>{});
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc"), std::string("ab1c")}, std::string("QWERTYUIOP"), std::vector<std::string>{});
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(173, std::vector<std::string>{std::string("123"), std::string("aabc1"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("a"), std::vector<std::string>{std::string("aabc1"), std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1")});
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(175, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("teea"), std::string("\347\224\265")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1")});
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(179, std::vector<std::string>{std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1cabc"), std::string("abc"), std::string("ab1c")}, std::string("QWERTYUIOflabbergastedP"), std::vector<std::string>{});
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(182, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh")}, std::string("ASDFGH"), std::vector<std::string>{std::string("ASDFGH")});
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("abbatman"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string("a\347\224\265\347\224\265\350\257\235mpABCersand"), std::vector<std::string>{});
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(185, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage")}, std::string("f"), std::vector<std::string>{std::string("fgh"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage")});
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(191, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forgive"), std::string("foliage"), std::string("foothills")}, std::string("f"), std::vector<std::string>{std::string("fgh"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forgive"), std::string("foliage"), std::string("foothills")});
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("maple"), std::string("mops")}, std::string(""), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("maple"), std::string("mops")});
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("amy"), std::vector<std::string>{});
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(201, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("abbatman"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string("abbatman")}, std::string("a\347\224\265\347\224\265\350\257\235mpABCersand"), std::vector<std::string>{});
    std::cout << "ok 201 HEP_OK_TOKEN" << std::endl;
    test_check(203, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwefacetious"), std::vector<std::string>{});
    std::cout << "ok 203 HEP_OK_TOKEN" << std::endl;
    test_check(204, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("application123"), std::string("amaze"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 204 HEP_OK_TOKEN" << std::endl;
    test_check(208, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("wwine"), std::string("cocoa"), std::string("cocoa")}, std::string("film"), std::vector<std::string>{});
    std::cout << "ok 208 HEP_OK_TOKEN" << std::endl;
    test_check(211, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1cabc"), std::string("abc"), std::string("ab1c")}, std::string("QWERTYUIOflabberrgastedP"), std::vector<std::string>{});
    std::cout << "ok 211 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(214, std::vector<std::string>{std::string(""), std::string(" "), std::string("\nelderberry"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string("s fgh"), std::vector<std::string>{});
    std::cout << "ok 214 HEP_OK_TOKEN" << std::endl;
    test_check(221, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("ABC")}, std::string("amazoamputeen"), std::vector<std::string>{});
    std::cout << "ok 221 HEP_OK_TOKEN" << std::endl;
    test_check(225, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("b"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")});
    std::cout << "ok 225 HEP_OK_TOKEN" << std::endl;
    test_check(227, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("application123"), std::string("amaze"), std::string("ab1c"), std::string("_amaple_bc"), std::string("filmabc_"), std::string("abc1"), std::string("tea")}, std::string("aabuu"), std::vector<std::string>{});
    std::cout << "ok 227 HEP_OK_TOKEN" << std::endl;
    test_check(231, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("qwerty")}, std::string("AASDFGH"), std::vector<std::string>{});
    std::cout << "ok 231 HEP_OK_TOKEN" << std::endl;
    test_check(236, std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string("ampoule"), std::vector<std::string>{});
    std::cout << "ok 236 HEP_OK_TOKEN" << std::endl;
    test_check(239, std::vector<std::string>{std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("1cabc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 239 HEP_OK_TOKEN" << std::endl;
    test_check(242, std::vector<std::string>{std::string("Joyride"), std::string("batman")}, std::string("superman"), std::vector<std::string>{});
    std::cout << "ok 242 HEP_OK_TOKEN" << std::endl;
    test_check(246, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("wwine"), std::string("cocoa"), std::string("cocoa")}, std::string("fillm"), std::vector<std::string>{});
    std::cout << "ok 246 HEP_OK_TOKEN" << std::endl;
    test_check(247, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty")});
    std::cout << "ok 247 HEP_OK_TOKEN" << std::endl;
    test_check(249, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("ABC"), std::string("ABC")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 249 HEP_OK_TOKEN" << std::endl;
    test_check(258, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("application123"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("aaa"), std::vector<std::string>{});
    std::cout << "ok 258 HEP_OK_TOKEN" << std::endl;
    test_check(261, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("as fgh"), std::string("asdforwardfgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 261 HEP_OK_TOKEN" << std::endl;
    test_check(262, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("\347\224\265")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("abc1")});
    std::cout << "ok 262 HEP_OK_TOKEN" << std::endl;
    test_check(263, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("alligator"), std::string("foot\t\thiills"), std::string("mops")}, std::string("a"), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("alligator")});
    std::cout << "ok 263 HEP_OK_TOKEN" << std::endl;
    test_check(264, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("jinx"), std::vector<std::string>{});
    std::cout << "ok 264 HEP_OK_TOKEN" << std::endl;
    test_check(265, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage"), std::string("faceless")}, std::string(""), std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage"), std::string("faceless")});
    std::cout << "ok 265 HEP_OK_TOKEN" << std::endl;
    test_check(274, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("burgcherryher"), std::vector<std::string>{});
    std::cout << "ok 274 HEP_OK_TOKEN" << std::endl;
    test_check(278, std::vector<std::string>{std::string("water"), std::string("tea"), std::string("beer"), std::string("wwine"), std::string("cocoa"), std::string("cocoa"), std::string("wwine")}, std::string("fillm"), std::vector<std::string>{});
    std::cout << "ok 278 HEP_OK_TOKEN" << std::endl;
    test_check(280, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("abbatman"), std::string("ab"), std::string("foolish"), std::string("abc"), std::string("abcde")}, std::string("a\347\224\265\347\224\265\350\257\235mprABCersand"), std::vector<std::string>{});
    std::cout << "ok 280 HEP_OK_TOKEN" << std::endl;
    test_check(281, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("ebeer"), std::string("wwine"), std::string("cocoa"), std::string("cocoa")}, std::string("fillm"), std::vector<std::string>{});
    std::cout << "ok 281 HEP_OK_TOKEN" << std::endl;
    test_check(282, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("build")}, std::string("bfootf\t\thiills"), std::vector<std::string>{});
    std::cout << "ok 282 HEP_OK_TOKEN" << std::endl;
    test_check(286, std::vector<std::string>{std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("foothills"), std::vector<std::string>{});
    std::cout << "ok 286 HEP_OK_TOKEN" << std::endl;
    test_check(292, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("\n"), std::string("ASD FGH"), std::string("ASD FGH")}, std::string("qwefacetious"), std::vector<std::string>{});
    std::cout << "ok 292 HEP_OK_TOKEN" << std::endl;
    test_check(294, std::vector<std::string>{std::string("batman"), std::string("batman")}, std::string("superman"), std::vector<std::string>{});
    std::cout << "ok 294 HEP_OK_TOKEN" << std::endl;
    test_check(297, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("fgh"), std::string("tea"), std::string("\347\224\265"), std::string("abc_")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 297 HEP_OK_TOKEN" << std::endl;
    test_check(298, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampABCersand"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("buttter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("buforgive"), std::vector<std::string>{});
    std::cout << "ok 298 HEP_OK_TOKEN" << std::endl;
    test_check(300, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("fgh"), std::string("tea"), std::string("\347\224\265"), std::string("1cabc")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 300 HEP_OK_TOKEN" << std::endl;
    test_check(302, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("QWERTYUIOP"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwwe"), std::vector<std::string>{});
    std::cout << "ok 302 HEP_OK_TOKEN" << std::endl;
    test_check(304, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("alligator"), std::string("1bcabc"), std::string("mops")}, std::string(""), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("alligator"), std::string("1bcabc"), std::string("mops")});
    std::cout << "ok 304 HEP_OK_TOKEN" << std::endl;
    test_check(306, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("businsess"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bu"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("businsess"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")});
    std::cout << "ok 306 HEP_OK_TOKEN" << std::endl;
    test_check(325, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa"), std::string("coffee")}, std::string("cfidelity"), std::vector<std::string>{});
    std::cout << "ok 325 HEP_OK_TOKEN" << std::endl;
    test_check(329, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("1cabc"), std::string("abc"), std::string("ab1c")}, std::string("QWERTYUIOflabbergastedP"), std::vector<std::string>{});
    std::cout << "ok 329 HEP_OK_TOKEN" << std::endl;
    test_check(330, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("qwerty"), std::string("ASD FGH")}, std::string("b"), std::vector<std::string>{});
    std::cout << "ok 330 HEP_OK_TOKEN" << std::endl;
    test_check(334, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("as fgh"), std::string("asdforwardfgh"), std::string("ASD FGH")}, std::string("qwqe"), std::vector<std::string>{});
    std::cout << "ok 334 HEP_OK_TOKEN" << std::endl;
    test_check(340, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("businsess"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("ffaceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bu"), std::vector<std::string>{std::string("butter"), std::string("budget"), std::string("businsess"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")});
    std::cout << "ok 340 HEP_OK_TOKEN" << std::endl;
    test_check(346, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("1bcabc"), std::string("mops")}, std::string("ccocoa"), std::vector<std::string>{});
    std::cout << "ok 346 HEP_OK_TOKEN" << std::endl;
    test_check(349, std::vector<std::string>{std::string("A SD FGH"), std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("ASDFGH")}, std::string("faceleamazess"), std::vector<std::string>{});
    std::cout << "ok 349 HEP_OK_TOKEN" << std::endl;
    test_check(352, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("abbatman"), std::string("ab"), std::string("abc"), std::string("bur"), std::string("_a_bca"), std::string("abcde"), std::string("a")}, std::string("a\347\224\265\347\224\265\350\257\235mpABCersand"), std::vector<std::string>{});
    std::cout << "ok 352 HEP_OK_TOKEN" << std::endl;
    test_check(355, std::vector<std::string>{std::string(""), std::string(" "), std::string("\nelderberry"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string("a")}, std::string("s fgh"), std::vector<std::string>{});
    std::cout << "ok 355 HEP_OK_TOKEN" << std::endl;
    test_check(357, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("bulldog")}, std::string("amazoamputeen"), std::vector<std::string>{});
    std::cout << "ok 357 HEP_OK_TOKEN" << std::endl;
    test_check(364, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("burdock"), std::string("\347\224\265\345\275\261")}, std::string("fabric"), std::vector<std::string>{});
    std::cout << "ok 364 HEP_OK_TOKEN" << std::endl;
    test_check(365, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("ASDFGebeerH"), std::vector<std::string>{});
    std::cout << "ok 365 HEP_OK_TOKEN" << std::endl;
    test_check(368, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 368 HEP_OK_TOKEN" << std::endl;
    test_check(369, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("facadee"), std::vector<std::string>{});
    std::cout << "ok 369 HEP_OK_TOKEN" << std::endl;
    test_check(372, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string("\t")}, std::string("ampABCersand"), std::vector<std::string>{});
    std::cout << "ok 372 HEP_OK_TOKEN" << std::endl;
    test_check(373, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("abbatman"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string("")}, std::string("a\347\224\265\347\224\265\350\257\235mpABCersand"), std::vector<std::string>{});
    std::cout << "ok 373 HEP_OK_TOKEN" << std::endl;
    test_check(380, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string("\n")}, std::string("ampABCersafaand"), std::vector<std::string>{});
    std::cout << "ok 380 HEP_OK_TOKEN" << std::endl;
    test_check(392, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("qwerty"), std::string("ASD FGH")}, std::string("bubu"), std::vector<std::string>{});
    std::cout << "ok 392 HEP_OK_TOKEN" << std::endl;
    test_check(398, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock"), std::string("build")}, std::string("bfootf\t\thiills"), std::vector<std::string>{});
    std::cout << "ok 398 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(408, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("maple"), std::string("applQWERTUYUIOPe"), std::string("mops"), std::string("maple")}, std::string("a"), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("applQWERTUYUIOPe")});
    std::cout << "ok 408 HEP_OK_TOKEN" << std::endl;
    test_check(411, std::vector<std::string>{std::string(""), std::string(" "), std::string("\n"), std::string("\t"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde")}, std::string("fgrKilofmkwieterh"), std::vector<std::string>{});
    std::cout << "ok 411 HEP_OK_TOKEN" << std::endl;
    test_check(415, std::vector<std::string>{std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("1cabc"), std::string("abc_"), std::string("A"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 415 HEP_OK_TOKEN" << std::endl;
    test_check(420, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("ebeer"), std::string("wwine"), std::string("cocoa"), std::string("cocoa")}, std::string("qwwqe"), std::vector<std::string>{});
    std::cout << "ok 420 HEP_OK_TOKEN" << std::endl;
    test_check(426, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("cfacetiousfavicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage"), std::string("faceless")}, std::string(""), std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("cfacetiousfavicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forward"), std::string("forgive"), std::string("foliage"), std::string("faceless")});
    std::cout << "ok 426 HEP_OK_TOKEN" << std::endl;
    test_check(442, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa"), std::string("cocoa")}, std::string("coffee"), std::vector<std::string>{std::string("coffee")});
    std::cout << "ok 442 HEP_OK_TOKEN" << std::endl;
    test_check(453, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string(""), std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")});
    std::cout << "ok 453 HEP_OK_TOKEN" << std::endl;
    test_check(455, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("as fgh"), std::string("asdforwardfgh"), std::string("ASD FGH")}, std::string("fiduciary"), std::vector<std::string>{});
    std::cout << "ok 455 HEP_OK_TOKEN" << std::endl;
    test_check(457, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("abc")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 457 HEP_OK_TOKEN" << std::endl;
    test_check(458, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("application123"), std::string("ab1c"), std::string("_a_bc"), std::string("abcab"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 458 HEP_OK_TOKEN" << std::endl;
    test_check(463, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("fgh"), std::string("m"), std::string("\347\224\265"), std::string("abc_")}, std::string("akiwi"), std::vector<std::string>{});
    std::cout << "ok 463 HEP_OK_TOKEN" << std::endl;
    test_check(468, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("cocoa"), std::string("coffee")}, std::string("abcfidelityc1"), std::vector<std::string>{});
    std::cout << "ok 468 HEP_OK_TOKEN" << std::endl;
    test_check(483, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("applpe"), std::string("honeydew"), std::string("jujube"), std::string("ABC"), std::string("kiwi"), std::string("lemon"), std::string("durian")}, std::string("fantajinxsy"), std::vector<std::string>{});
    std::cout << "ok 483 HEP_OK_TOKEN" << std::endl;
    test_check(484, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forgive"), std::string("foliage"), std::string("foothills")}, std::string("ff"), std::vector<std::string>{});
    std::cout << "ok 484 HEP_OK_TOKEN" << std::endl;
    test_check(487, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc__"), std::string("1cabc"), std::string("abc"), std::string("ab1c"), std::string("abc"), std::string("ABC")}, std::string("QWERTYUIOflabbergastedP"), std::vector<std::string>{});
    std::cout << "ok 487 HEP_OK_TOKEN" << std::endl;
    test_check(491, std::vector<std::string>{std::string("qforwardwwe"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("bbullby"), std::string("1abc"), std::string("abc_"), std::string("abc_")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 491 HEP_OK_TOKEN" << std::endl;
    test_check(497, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_a_bc"), std::string("abc_"), std::string("abc1"), std::string("tea"), std::string("\347\224\265")}, std::string("ampAaBCersand"), std::vector<std::string>{});
    std::cout << "ok 497 HEP_OK_TOKEN" << std::endl;
    test_check(508, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("asdfgh"), std::string("as fgh"), std::string("asdforwardfgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 508 HEP_OK_TOKEN" << std::endl;
    test_check(509, std::vector<std::string>{std::string("amy"), std::string("pams"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("maple"), std::string("applQWERTUYUIOPe"), std::string("mops"), std::string("maple")}, std::string("a"), std::vector<std::string>{std::string("amy"), std::string("applQWERTYUIOPe"), std::string("alligator"), std::string("applQWERTUYUIOPe")});
    std::cout << "ok 509 HEP_OK_TOKEN" << std::endl;
    test_check(523, std::vector<std::string>{std::string("123"), std::string("aabc1"), std::string("abc"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("aabc1")}, std::string("qeaabcab"), std::vector<std::string>{});
    std::cout << "ok 523 HEP_OK_TOKEN" << std::endl;
    test_check(527, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("ffacelessb"), std::vector<std::string>{});
    std::cout << "ok 527 HEP_OK_TOKEN" << std::endl;
    test_check(528, std::vector<std::string>{std::string("apple"), std::string("buforgivecherry"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("grape"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("e"), std::vector<std::string>{std::string("elderberry")});
    std::cout << "ok 528 HEP_OK_TOKEN" << std::endl;
    test_check(532, std::vector<std::string>{std::string("fgh"), std::string("Kilometer"), std::string("Gigabyte"), std::string("Kiwi"), std::string("jinx"), std::string("jujitsu"), std::string("Joyride"), std::string("foothills"), std::string("filter"), std::string("fiduciary"), std::string("fidelity"), std::string("film"), std::string("fault"), std::string("fantasy"), std::string("fanfare"), std::string("favicon"), std::string("fabric"), std::string("facetious"), std::string("facade"), std::string("faceless"), std::string("flabbergasted"), std::string("foolish"), std::string("forgive"), std::string("foliage"), std::string("foothills")}, std::string("ABC"), std::vector<std::string>{});
    std::cout << "ok 532 HEP_OK_TOKEN" << std::endl;
    test_check(536, std::vector<std::string>{std::string(""), std::string("\n"), std::string("\t"), std::string("a"), std::string("abbatman"), std::string("ab"), std::string("abc"), std::string("bur"), std::string("_a_bca"), std::string("abcde"), std::string("a")}, std::string("ebeer"), std::vector<std::string>{});
    std::cout << "ok 536 HEP_OK_TOKEN" << std::endl;
    test_check(547, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("businsess"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("faceless"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("b\nelderberry"), std::vector<std::string>{});
    std::cout << "ok 547 HEP_OK_TOKEN" << std::endl;
    test_check(550, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("abuuu"), std::vector<std::string>{});
    std::cout << "ok 550 HEP_OK_TOKEN" << std::endl;
    test_check(552, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer")}, std::string("facadee"), std::vector<std::string>{});
    std::cout << "ok 552 HEP_OK_TOKEN" << std::endl;
    test_check(567, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("ccoffee"), std::string("tea"), std::string("beer"), std::string("cocoa")}, std::string("cfidelity"), std::vector<std::string>{});
    std::cout << "ok 567 HEP_OK_TOKEN" << std::endl;
    test_check(586, std::vector<std::string>{std::string("water"), std::string("wine"), std::string("coffee"), std::string("tea"), std::string("beer"), std::string("tea")}, std::string("facadee"), std::vector<std::string>{});
    std::cout << "ok 586 HEP_OK_TOKEN" << std::endl;
    test_check(593, std::vector<std::string>{std::string("A SD FGH"), std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("ASDFGH"), std::string("ASDFGH")}, std::string("fmazes"), std::vector<std::string>{});
    std::cout << "ok 593 HEP_OK_TOKEN" << std::endl;
    test_check(599, std::vector<std::string>{std::string(""), std::string(" "), std::string("\nelderberry"), std::string("a"), std::string("ab"), std::string("abc"), std::string("abcde"), std::string("")}, std::string("s fgh"), std::vector<std::string>{});
    std::cout << "ok 599 HEP_OK_TOKEN" << std::endl;
    test_check(603, std::vector<std::string>{std::string("")}, std::string("a"), std::vector<std::string>{});
    std::cout << "ok 603 HEP_OK_TOKEN" << std::endl;
    test_check(604, std::vector<std::string>{}, std::string("xyz"), std::vector<std::string>{});
    std::cout << "ok 604 HEP_OK_TOKEN" << std::endl;
    test_check(605, std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc")}, std::string(""), std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc")});
    std::cout << "ok 605 HEP_OK_TOKEN" << std::endl;
    test_check(606, std::vector<std::string>{std::string(""), std::string(""), std::string("")}, std::string(""), std::vector<std::string>{std::string(""), std::string(""), std::string("")});
    std::cout << "ok 606 HEP_OK_TOKEN" << std::endl;
    test_check(607, std::vector<std::string>{std::string("asdf"), std::string("b"), std::string("04"), std::string("as df"), std::string("as-df")}, std::string("-"), std::vector<std::string>{});
    std::cout << "ok 607 HEP_OK_TOKEN" << std::endl;
    test_check(608, std::vector<std::string>{std::string(""), std::string("21"), std::string("abc"), std::string(""), std::string(""), std::string("asdf")}, std::string(" "), std::vector<std::string>{});
    std::cout << "ok 608 HEP_OK_TOKEN" << std::endl;
    test_check(609, std::vector<std::string>{}, std::string("a"), std::vector<std::string>{});
    std::cout << "ok 609 HEP_OK_TOKEN" << std::endl;
    test_check(610, std::vector<std::string>{std::string("a"), std::string("aa"), std::string("ab"), std::string("abc"), std::string("aba")}, std::string("a"), std::vector<std::string>{std::string("a"), std::string("aa"), std::string("ab"), std::string("abc"), std::string("aba")});
    std::cout << "ok 610 HEP_OK_TOKEN" << std::endl;
    test_check(611, std::vector<std::string>{std::string("bcdef"), std::string("efgh"), std::string("hijk")}, std::string("a"), std::vector<std::string>{});
    std::cout << "ok 611 HEP_OK_TOKEN" << std::endl;
    test_check(613, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("e"), std::vector<std::string>{std::string("elderberry")});
    std::cout << "ok 613 HEP_OK_TOKEN" << std::endl;
    test_check(616, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266")}, std::string("\347\224\265superman"), std::vector<std::string>{});
    std::cout << "ok 616 HEP_OK_TOKEN" << std::endl;
    test_check(617, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string(""), std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")});
    std::cout << "ok 617 HEP_OK_TOKEN" << std::endl;
    test_check(621, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("ab1"), std::string("1abc")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("ab1")});
    std::cout << "ok 621 HEP_OK_TOKEN" << std::endl;
    test_check(634, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string(""), std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")});
    std::cout << "ok 634 HEP_OK_TOKEN" << std::endl;
    test_check(636, std::vector<std::string>{std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("ab1"), std::string("1abc")}, std::string("a"), std::vector<std::string>{std::string("abc"), std::string("ab1c"), std::string("abc_"), std::string("ab1")});
    std::cout << "ok 636 HEP_OK_TOKEN" << std::endl;
    test_check(641, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266")}, std::string("forward"), std::vector<std::string>{});
    std::cout << "ok 641 HEP_OK_TOKEN" << std::endl;
    test_check(649, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("fanfare"), std::vector<std::string>{});
    std::cout << "ok 649 HEP_OK_TOKEN" << std::endl;
    test_check(651, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\351\202\256kiwi\344\273\266"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266")}, std::string("forward"), std::vector<std::string>{});
    std::cout << "ok 651 HEP_OK_TOKEN" << std::endl;
    test_check(654, std::vector<std::string>{std::string("fii"), std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string(""), std::vector<std::string>{std::string("fii"), std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")});
    std::cout << "ok 654 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0004() {
    test_check(655, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("ab1"), std::string("1abc")}, std::string("aa"), std::vector<std::string>{});
    std::cout << "ok 655 HEP_OK_TOKEN" << std::endl;
    test_check(657, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\347\224\265\347\224\265\345\255\220"), std::string("\351\202\256\344\273\266")}, std::string("\347\224\265"), std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\347\224\265\347\224\265\345\255\220")});
    std::cout << "ok 657 HEP_OK_TOKEN" << std::endl;
    test_check(658, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("\347\224\265\350\257\235a"), std::vector<std::string>{});
    std::cout << "ok 658 HEP_OK_TOKEN" << std::endl;
    test_check(666, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\350\257\235")}, std::string("\347\224\265superman"), std::vector<std::string>{});
    std::cout << "ok 666 HEP_OK_TOKEN" << std::endl;
    test_check(668, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("QwertY")}, std::string("qwwe"), std::vector<std::string>{});
    std::cout << "ok 668 HEP_OK_TOKEN" << std::endl;
    test_check(677, std::vector<std::string>{std::string("fii"), std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("qwwe\347\224\265"), std::vector<std::string>{});
    std::cout << "ok 677 HEP_OK_TOKEN" << std::endl;
    test_check(678, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("ab1"), std::string("1abc")}, std::string("aqwecherry"), std::vector<std::string>{});
    std::cout << "ok 678 HEP_OK_TOKEN" << std::endl;
    test_check(683, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("honeydewburgher"), std::string("elderberry"), std::string("fig"), std::string("grape"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("e"), std::vector<std::string>{std::string("elderberry")});
    std::cout << "ok 683 HEP_OK_TOKEN" << std::endl;
    test_check(689, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("honeydewburgher"), std::vector<std::string>{});
    std::cout << "ok 689 HEP_OK_TOKEN" << std::endl;
    test_check(704, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("durian"), std::string("abc_"), std::string("1abc")}, std::string("amorous"), std::vector<std::string>{});
    std::cout << "ok 704 HEP_OK_TOKEN" << std::endl;
    test_check(712, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266"), std::string("\347\224\265\345\255\220")}, std::string("hqwertyuioponeydew"), std::vector<std::string>{});
    std::cout << "ok 712 HEP_OK_TOKEN" << std::endl;
    test_check(722, std::vector<std::string>{std::string("\n")}, std::string("superman"), std::vector<std::string>{});
    std::cout << "ok 722 HEP_OK_TOKEN" << std::endl;
    test_check(728, std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("pams"), std::string("amputee"), std::string("maple"), std::string("mops"), std::string("apple")}, std::string("a"), std::vector<std::string>{std::string("amy"), std::string("apple"), std::string("amputee"), std::string("apple")});
    std::cout << "ok 728 HEP_OK_TOKEN" << std::endl;
    test_check(742, std::vector<std::string>{std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("fanfare"), std::vector<std::string>{});
    std::cout << "ok 742 HEP_OK_TOKEN" << std::endl;
    test_check(758, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\350\257\235")}, std::string("\347\224\265supesrman"), std::vector<std::string>{});
    std::cout << "ok 758 HEP_OK_TOKEN" << std::endl;
    test_check(759, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\351\202\256kiwi\344\273\266"), std::string("\347\224\265\350\257\235")}, std::string("forward"), std::vector<std::string>{});
    std::cout << "ok 759 HEP_OK_TOKEN" << std::endl;
    test_check(763, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266")}, std::string("\347\224\265"), std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\350\257\235")});
    std::cout << "ok 763 HEP_OK_TOKEN" << std::endl;
    test_check(773, std::vector<std::string>{std::string("qwerty"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH"), std::string("ASDFGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 773 HEP_OK_TOKEN" << std::endl;
    test_check(780, std::vector<std::string>{std::string("bman")}, std::string("superman"), std::vector<std::string>{});
    std::cout << "ok 780 HEP_OK_TOKEN" << std::endl;
    test_check(782, std::vector<std::string>{std::string("apple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bbu"), std::vector<std::string>{});
    std::cout << "ok 782 HEP_OK_TOKEN" << std::endl;
    test_check(783, std::vector<std::string>{std::string("bman")}, std::string("suhowneydewpefhghrman"), std::vector<std::string>{});
    std::cout << "ok 783 HEP_OK_TOKEN" << std::endl;
    test_check(790, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("honeydewburgher"), std::string("elderberry"), std::string("fig"), std::string("grape"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("ambulance"), std::vector<std::string>{});
    std::cout << "ok 790 HEP_OK_TOKEN" << std::endl;
    test_check(798, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("elderberry"), std::string("fig"), std::string("kiapplicationwi"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("lemon")}, std::string("honeydewburgher"), std::vector<std::string>{});
    std::cout << "ok 798 HEP_OK_TOKEN" << std::endl;
    test_check(816, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266"), std::string("\347\224\265\345\255\220")}, std::string("amperabeldberrberryand"), std::vector<std::string>{});
    std::cout << "ok 816 HEP_OK_TOKEN" << std::endl;
    test_check(824, std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("as fgh"), std::string("ASD FGH")}, std::string("qwe"), std::vector<std::string>{std::string("qwerty"), std::string("qwertyuiop")});
    std::cout << "ok 824 HEP_OK_TOKEN" << std::endl;
    test_check(828, std::vector<std::string>{std::string("123"), std::string("ab"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("abc_"), std::string("abc1"), std::string("1abc"), std::string("abc_")}, std::string("lemon"), std::vector<std::string>{});
    std::cout << "ok 828 HEP_OK_TOKEN" << std::endl;
    test_check(833, std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("favicon"), std::string("ASD FGH")}, std::string("qbatmanwne"), std::vector<std::string>{});
    std::cout << "ok 833 HEP_OK_TOKEN" << std::endl;
    test_check(842, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\347\224\265\350\257\235"), std::string("\351\202\256\344\273\266")}, std::string("\347\224\265\347\224\265"), std::vector<std::string>{});
    std::cout << "ok 842 HEP_OK_TOKEN" << std::endl;
    test_check(844, std::vector<std::string>{std::string("appple"), std::string("application"), std::string("airport"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bbu"), std::vector<std::string>{});
    std::cout << "ok 844 HEP_OK_TOKEN" << std::endl;
    test_check(846, std::vector<std::string>{std::string("fii"), std::string("123"), std::string("abc"), std::string("ABC"), std::string("ab1c"), std::string("bbulb"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("qwwe\347\224\265"), std::vector<std::string>{});
    std::cout << "ok 846 HEP_OK_TOKEN" << std::endl;
    test_check(876, std::vector<std::string>{std::string("\347\224\265coffee\345\275\261"), std::string("\347\224\265\350\257\235")}, std::string("\347\224\265supesrman"), std::vector<std::string>{});
    std::cout << "ok 876 HEP_OK_TOKEN" << std::endl;
    test_check(913, std::vector<std::string>{std::string("fii"), std::string("123"), std::string("aabc"), std::string("ABC"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("abc1"), std::string("1abc")}, std::string("qwwe\347\224\265"), std::vector<std::string>{});
    std::cout << "ok 913 HEP_OK_TOKEN" << std::endl;
    test_check(917, std::vector<std::string>{std::string("\347\224\265\345\275\261"), std::string("\347\224\265\345\255\220"), std::string("\351\202\256kiwi\344\273\266"), std::string("\347\224\265\350\257\235")}, std::string("forwardburGigabytedocodkfgh"), std::vector<std::string>{});
    std::cout << "ok 917 HEP_OK_TOKEN" << std::endl;
    test_check(921, std::vector<std::string>{std::string("appple"), std::string("application"), std::string("alligator"), std::string("alphabet"), std::string("ampoule"), std::string("amazon"), std::string("amorous"), std::string("amaze"), std::string("ampersand"), std::string("amputee"), std::string("ambulance"), std::string("amiable"), std::string("butter"), std::string("budget"), std::string("buds"), std::string("bureaucracy"), std::string("burgher"), std::string("business"), std::string("burrow"), std::string("build"), std::string("bully"), std::string("bulge"), std::string("bulb"), std::string("bulldog"), std::string("burdock")}, std::string("bbu"), std::vector<std::string>{});
    std::cout << "ok 921 HEP_OK_TOKEN" << std::endl;
    test_check(922, std::vector<std::string>{std::string("maplp")}, std::string("suhowneydewpefhghrman"), std::vector<std::string>{});
    std::cout << "ok 922 HEP_OK_TOKEN" << std::endl;
    test_check(977, std::vector<std::string>{std::string("apple"), std::string("banana"), std::string("cherry"), std::string("durian"), std::string("honeydewburgher"), std::string("elderberry"), std::string("fig"), std::string("grape"), std::string("honeydew"), std::string("jujube"), std::string("kiwi"), std::string("cocofghh"), std::string("lemon")}, std::string("ambulance"), std::vector<std::string>{});
    std::cout << "ok 977 HEP_OK_TOKEN" << std::endl;
    test_check(987, std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("\347\224\265a\350\257\235a"), std::string("QwertY"), std::string("qwertyuiop"), std::string("QWERTYUIOP"), std::string("asdfgh"), std::string("ASDFGH"), std::string("favicon"), std::string("ASD FGH")}, std::string("qbatmanwne"), std::vector<std::string>{});
    std::cout << "ok 987 HEP_OK_TOKEN" << std::endl;
    test_check(997, std::vector<std::string>{std::string("123"), std::string("fabric"), std::string("ab1c"), std::string("_abc"), std::string("abc_"), std::string("ab1"), std::string("1abc")}, std::string("aqwecherry"), std::vector<std::string>{});
    std::cout << "ok 997 HEP_OK_TOKEN" << std::endl;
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
