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

static std::string test_show(const std::vector<std::string>& items) {
    std::string out = "{";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) out += ", ";
        out += '"';
        out += items[i];
        out += '"';
    }
    out += "}";
    return out;
}

static void test_check(int c, const std::vector<std::string>& strings, const std::string& substring,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = filter_by_substring(strings, substring);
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
    test_check(2, std::vector<std::string>{std::string("xxx"), std::string("asd"), std::string("aaaxxy"), std::string("john doe"), std::string("xxxAAA"), std::string("xxx")}, std::string("xx"), std::vector<std::string>{std::string("xxx"), std::string("aaaxxy"), std::string("xxxAAA"), std::string("xxx")});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::vector<std::string>{std::string("grunt"), std::string("trumpet"), std::string("prune"), std::string("gruesome")}, std::string("run"), std::vector<std::string>{std::string("grunt"), std::string("prune")});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::vector<std::string>{std::string("banana"), std::string("apple"), std::string("kiwi"), std::string("peach")}, std::string("a"), std::vector<std::string>{std::string("banana"), std::string("apple"), std::string("peach")});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy"), std::string("pandas")}, std::string("py"), std::vector<std::string>{std::string("python"), std::string("numpy")});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::vector<std::string>{}, std::string(""), std::vector<std::string>{});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("cbd"), std::string("dbc"), std::string("cda")}, std::string("bc"), std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("dbc")});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::vector<std::string>{std::string("a"), std::string("ab"), std::string("abc"), std::string("abcd"), std::string("abcde"), std::string("bcde"), std::string("cde")}, std::string("cd"), std::vector<std::string>{std::string("abcd"), std::string("abcde"), std::string("bcde"), std::string("cde")});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::vector<std::string>{std::string("123"), std::string("456"), std::string("789"), std::string("101112")}, std::string("12"), std::vector<std::string>{std::string("123"), std::string("101112")});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::vector<std::string>{std::string("cat"), std::string("dog"), std::string("elephant"), std::string("rhinoceros"), std::string("seagull")}, std::string("e"), std::vector<std::string>{std::string("elephant"), std::string("rhinoceros"), std::string("seagull")});
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisestablishmentarianism"), std::string("floccinaucinihilipilification")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilification")});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::vector<std::string>{std::string("moon"), std::string("stars"), std::string("sun"), std::string("planets")}, std::string("s"), std::vector<std::string>{std::string("stars"), std::string("sun"), std::string("planets")});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::vector<std::string>{std::string("earth"), std::string("mars"), std::string("jupiter"), std::string("saturn"), std::string("uranus")}, std::string("s"), std::vector<std::string>{std::string("mars"), std::string("saturn"), std::string("uranus")});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy"), std::string("pandas"), std::string("numpy")}, std::string("py"), std::vector<std::string>{std::string("python"), std::string("numpy"), std::string("numpy")});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisestablishmentarianism"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion")});
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy"), std::string("pandas")}, std::string("antidisestablishmentarianismpy"), std::vector<std::string>{});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisestablishmentarianism"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion")}, std::string("ili12"), std::vector<std::string>{});
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisesshmentarianism"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion"), std::string("floccinaucinihilipilificatilinion")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion"), std::string("floccinaucinihilipilificatilinion")});
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("sun"), std::string("floccinaucinihilipilificatioearthn")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilificatioearthn")});
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, std::vector<std::string>{std::string("123"), std::string("456"), std::string("789"), std::string("101112")}, std::string("122"), std::vector<std::string>{});
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisestablishementarianism"), std::string("floccinaucinihilipilification")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilification")});
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("cbd"), std::string("dbc"), std::string("cda"), std::string("cfloccinaucinihilipilificatilinionda")}, std::string("bc"), std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("dbc")});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, std::vector<std::string>{std::string("earth"), std::string("mars"), std::string("jupiter"), std::string("saturn"), std::string("uranus")}, std::string("numpuranusys"), std::vector<std::string>{});
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisestablishementarianism"), std::string("floccinaucinihilipilification"), std::string("supercalifragilisticexpialidocious")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilification"), std::string("supercalifragilisticexpialidocious")});
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy"), std::string("pandas")}, std::string("antidisestablishmentariasaturnnismpy"), std::vector<std::string>{});
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisesshmentarianism"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion"), std::string("floccinaucinihilipilificatilinion"), std::string("floccinaucinihilipilifi101112cation")}, std::string("ili"), std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion"), std::string("floccinaucinihilipilificatilinion"), std::string("floccinaucinihilipilifi101112cation")});
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::vector<std::string>{std::string("supercalifragilisticexpialidocious"), std::string("antidisestablishmentarianism"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion")}, std::string("floccinaucinihilipilificatioearthn"), std::vector<std::string>{});
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy"), std::string("s")}, std::string("antidisestablishmentariasaturnnismpy"), std::vector<std::string>{});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy")}, std::string("antidisestablishmentarianismpy"), std::vector<std::string>{});
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, std::vector<std::string>{std::string("antidisesshmentarianism"), std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion"), std::string("floccinaucinihilipilificatilinion")}, std::string("ili"), std::vector<std::string>{std::string("floccinaucinihilipilification"), std::string("floccinaucinihilipilificatnion"), std::string("floccinaucinihilipilificatilinion")});
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, std::vector<std::string>{std::string("hello"), std::string("world"), std::string("python"), std::string("numpy"), std::string("pandas"), std::string("numpy")}, std::string("antidisestablishmentarianismpy"), std::vector<std::string>{});
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("cbd"), std::string("dbc"), std::string("cda"), std::string("cfloccinaucinihilipilificatilinionda"), std::string("dcbd")}, std::string("bbc"), std::vector<std::string>{});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("cbd"), std::string("dbc"), std::string("cda"), std::string("cfloccinaucinihilipilificatilinionda"), std::string("dcbd"), std::string("cfloaccinaucinihilipilificatilinionda")}, std::string("bbc"), std::vector<std::string>{});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, std::vector<std::string>{std::string("123"), std::string("456"), std::string("789"), std::string("101112"), std::string("456")}, std::string("12"), std::vector<std::string>{std::string("123"), std::string("101112")});
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("an"), std::vector<std::string>{std::string("San Francisco")});
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("ox"), std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs")});
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::vector<std::string>{std::string("The cat in the hat"), std::string("Green eggs and ham"), std::string("One fish two fish"), std::string("Red fish blue fish")}, std::string("fish"), std::vector<std::string>{std::string("One fish two fish"), std::string("Red fish blue fish")});
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("Star Wars"), std::string("Inception"), std::string("Forrest Gump")}, std::string("he"), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("equal."), std::vector<std::string>{std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")});
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, std::vector<std::string>{std::string("abcdefg")}, std::string(""), std::vector<std::string>{std::string("abcdefg")});
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, std::vector<std::string>{std::string("abc(d)e"), std::string("ba%cd"), std::string("cde"), std::string("array"), std::string("12345")}, std::string("(d)"), std::vector<std::string>{std::string("abc(d)e")});
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, std::vector<std::string>{std::string("wsrefgtrh"), std::string("zxyvtru"), std::string("asxwaqzx"), std::string("kjbncxz")}, std::string("tr"), std::vector<std::string>{std::string("wsrefgtrh"), std::string("zxyvtru")});
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump")}, std::string(" "), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump")});
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump"), std::string(" Inception     ")}, std::string(" "), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump"), std::string(" Inception     ")});
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("an"), std::vector<std::string>{std::string("San Francisco")});
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("York"), std::vector<std::string>{std::string("New York City")});
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("oConstitutionx"), std::vector<std::string>{});
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("created"), std::vector<std::string>{});
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::vector<std::string>{std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("creeated"), std::vector<std::string>{});
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, std::vector<std::string>{std::string("abcdefg")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("creataed"), std::vector<std::string>{});
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"")}, std::string("equal."), std::vector<std::string>{std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"")});
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("ordain"), std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.")});
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nan"), std::vector<std::string>{});
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, std::vector<std::string>{std::string("Washington"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nan"), std::vector<std::string>{});
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, std::vector<std::string>{std::string("Washington"), std::string("The cat in the hat"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nation,"), std::vector<std::string>{});
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nabc(d)e"), std::vector<std::string>{});
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, std::vector<std::string>{std::string("abcdeits")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("equ"), std::vector<std::string>{std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")});
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg")}, std::string("upromoteniversally"), std::vector<std::string>{});
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, std::vector<std::string>{std::string("The cat in the hat"), std::string("Green eggs and ham"), std::string("One fish two fish"), std::string("Red fish blue fish")}, std::string("ffis"), std::vector<std::string>{});
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nabc(d)e"), std::vector<std::string>{});
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg"), std::string("abcdefg")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("oConstituti"), std::vector<std::string>{});
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::vector<std::string>{std::string("Washington"), std::string("New York Ciity"), std::string("The cat in the hat"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("Miami"), std::string("Washington")}, std::string("nation,"), std::vector<std::string>{});
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, std::vector<std::string>{std::string("Pack my box with five dozen liqugor jugs"), std::string("The quick brown fox jumps ove  zy dog"), std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("created"), std::vector<std::string>{});
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("want"), std::vector<std::string>{});
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Pack my box with five dozen lisevenquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("ox"), std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Pack my box with five dozen lisevenquor jugs")});
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::vector<std::string>{std::string("The q uick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("oConstitutionx"), std::vector<std::string>{});
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("San Francisco"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("oConstitutionx"), std::vector<std::string>{});
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, std::vector<std::string>{}, std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::vector<std::string>{});
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Pack my box with five dozen lisevenquor jugs"), std::string("forth"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("ox"), std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Pack my box with five dozen lisevenquor jugs")});
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Los Angeles"), std::string("San Francisco"), std::string("zebras"), std::string("Washington")}, std::string("nabc(d)e"), std::vector<std::string>{});
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"")}, std::string("eaqual."), std::vector<std::string>{});
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::vector<std::string>{}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington"), std::string("Miami")}, std::string("want"), std::vector<std::string>{});
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("New York Citywant"), std::vector<std::string>{});
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, std::vector<std::string>{}, std::string("Star"), std::vector<std::string>{});
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("Star Wars"), std::string("Inception"), std::string("universally")}, std::string("he"), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, std::vector<std::string>{std::string("Washington"), std::string("cRedemptionread"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nation,"), std::vector<std::string>{});
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, std::vector<std::string>{std::string("abcgdefg"), std::string("aasxwaqzxbcdefg"), std::string("want"), std::string("abcdefg"), std::string("abcdefg"), std::string("abcdefg")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("New York Citywan"), std::vector<std::string>{});
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("nWashington"), std::string("Los Angeles"), std::string("San Francisco"), std::string("zebras"), std::string("Washington")}, std::string("nabc(d)e"), std::vector<std::string>{});
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, std::vector<std::string>{std::string("abcdeits")}, std::string("fortune,"), std::vector<std::string>{});
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, std::vector<std::string>{std::string("B\"Weoston"), std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("York"), std::vector<std::string>{std::string("New York City")});
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, std::vector<std::string>{std::string("abcgdefg"), std::string("aasxwaqzxbcdefg"), std::string("want"), std::string("abcdefg"), std::string("abcdefg"), std::string("abcdefg")}, std::string("box"), std::vector<std::string>{});
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, std::vector<std::string>{std::string("peoplbige"), std::string("abcdefg"), std::string("abcdefg")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("for"), std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")});
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, std::vector<std::string>{std::string("Pack my box with five dozen liqugor jugs"), std::string("The quick brown fkjbncxzox jumps ove  zy dog"), std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("createdd"), std::vector<std::string>{});
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("Citywan"), std::vector<std::string>{});
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump")}, std::string("nation"), std::vector<std::string>{});
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("ton"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("York"), std::vector<std::string>{std::string("New York City")});
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("tthese"), std::vector<std::string>{});
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("San Francisco"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("oConstitStar Warsutionx"), std::vector<std::string>{});
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nab(((The Dark Knightdthese)cc(d)e"), std::vector<std::string>{});
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("San Francisco"), std::string("Miami"), std::string("New York Cicreateddty"), std::string("Washington"), std::string("New York Cicreateddty")}, std::string("nabc(d)e"), std::vector<std::string>{});
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, std::vector<std::string>{std::string("Washington"), std::string("MMiami"), std::string("New York City"), std::string("San Francisco"), std::string("Miami"), std::string("New York Cicreateddty"), std::string("Washington"), std::string("New York Cicreateddty")}, std::string("nabc(d)e"), std::vector<std::string>{});
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, std::vector<std::string>{std::string("an"), std::string("abcdeits")}, std::string("universally"), std::vector<std::string>{});
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump")}, std::string(" l."), std::vector<std::string>{});
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("City"), std::vector<std::string>{});
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, std::vector<std::string>{std::string("th")}, std::string("(((The Dark Knightdtmeaninghese)"), std::vector<std::string>{});
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg"), std::string("abcdefg")}, std::string("univerhavely"), std::vector<std::string>{});
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"")}, std::string("Star Wars"), std::vector<std::string>{});
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, std::vector<std::string>{std::string("daft"), std::string("UEZ"), std::string("(((The Dark Knightdthese)"), std::string("of"), std::string("New York Ciitypcerfefct")}, std::string("RRed fish blue fish"), std::vector<std::string>{});
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, std::vector<std::string>{std::string("Pack my box with five dozen liqugor jugs"), std::string("The quick brown fkjbncxzox jumps ove  zy dog"), std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("The quick b over the lazy dog"), std::vector<std::string>{});
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, std::vector<std::string>{std::string("The quick brown fox jumps ove  zy dog"), std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz"), std::string("The quick brown fox jumps ove  zy dog")}, std::string("oxx"), std::vector<std::string>{});
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."), std::string("To be or not to be, that is the question.")}, std::string("ordain"), std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.")});
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, std::vector<std::string>{std::string("Washington"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington"), std::string("Miami")}, std::string("daft"), std::vector<std::string>{});
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, std::vector<std::string>{std::string("Pack my box with five dozen liqugor jugs"), std::string("The quick brown fox jumps ove  zy dog"), std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Redemption")}, std::string("created"), std::vector<std::string>{});
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, std::vector<std::string>{std::string("Washington"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("Washington")}, std::string("nann"), std::vector<std::string>{});
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz"), std::string("Pack my box with five dozen liquor jugs")}, std::string("createt"), std::vector<std::string>{});
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, std::vector<std::string>{std::string("Washington"), std::string("MMiami"), std::string("New York City"), std::string("San Francisco"), std::string("Miami"), std::string("New York Cicreateddty"), std::string("Washington"), std::string("New York Cicreateddty")}, std::string("nabc)e"), std::vector<std::string>{});
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Lord of the Rings"), std::string("Star Wars"), std::string("Inception"), std::string("Forrest Gump")}, std::string("he"), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Lord of the Rings")});
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Pack my box with five dozen lisevenquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("quiickox"), std::vector<std::string>{});
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("propmtr"), std::vector<std::string>{});
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, std::vector<std::string>{std::string("The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog"), std::string("San Francisco"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("oConstittutionx"), std::vector<std::string>{});
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, std::vector<std::string>{std::string("Thee quick brown fox jumps ove  zy dog"), std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("Jackdaws love my big sphinx of quartz"), std::string("The quick brown fox jumps ove  zy dog")}, std::string("oxxNew York Citywan"), std::vector<std::string>{});
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, std::vector<std::string>{}, std::string("abc"), std::vector<std::string>{});
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, std::vector<std::string>{}, std::string("substring"), std::vector<std::string>{});
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, std::vector<std::string>{std::string(""), std::string(""), std::string("")}, std::string("substring"), std::vector<std::string>{});
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, std::vector<std::string>{std::string("substring"), std::string("substring"), std::string("substring")}, std::string("substring"), std::vector<std::string>{std::string("substring"), std::string("substring"), std::string("substring")});
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, std::vector<std::string>{std::string("string"), std::string("bingo"), std::string("frost"), std::string("parka")}, std::string("substring"), std::vector<std::string>{});
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, std::vector<std::string>{std::string(""), std::string(""), std::string("")}, std::string(""), std::vector<std::string>{std::string(""), std::string(""), std::string("")});
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, std::vector<std::string>{std::string(""), std::string("a"), std::string(""), std::string("b")}, std::string(""), std::vector<std::string>{std::string(""), std::string("a"), std::string(""), std::string("b")});
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, std::vector<std::string>{std::string("")}, std::string(""), std::vector<std::string>{std::string("")});
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, std::vector<std::string>{std::string("abc"), std::string("bcd"), std::string("cde"), std::string("def")}, std::string("a"), std::vector<std::string>{std::string("abc")});
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("Star Wars"), std::string("posterity,"), std::string("Forrest Gump")}, std::string("he"), std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, std::vector<std::string>{std::string("abcdefg")}, std::string("form"), std::vector<std::string>{});
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, std::vector<std::string>{}, std::string("Green"), std::vector<std::string>{});
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, std::vector<std::string>{std::string("The quick brown fox jumps over the lazy dog"), std::string("Pack my box with five dozen liquor jugs"), std::string("How vexingly quick daft zebras jump"), std::string("Jackdaws love my big sphinx of quartz")}, std::string("tranquility,ox"), std::vector<std::string>{});
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, std::vector<std::string>{std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{});
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("liberty"), std::vector<std::string>{});
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("union,"), std::string("posterity,"), std::string("Forrest Gump"), std::string("union,")}, std::string("h"), std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg")}, std::string("m"), std::vector<std::string>{});
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, std::vector<std::string>{std::string("fom"), std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{std::string("fom")});
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("eqal."), std::vector<std::string>{});
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, std::vector<std::string>{std::string("abcdbefg")}, std::string("form"), std::vector<std::string>{});
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, std::vector<std::string>{std::string("abbcdefg"), std::string("fom"), std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{std::string("fom")});
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight"), std::string("Star Wars"), std::string("Inception"), std::string("Forrest Gump")}, std::string("he"), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight")});
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("libertequal.y"), std::vector<std::string>{});
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string(" The Godfather "), std::string("The Dark Knight"), std::string("  The Lord of the Rings   "), std::string("   Star Wars"), std::string(" Inception     "), std::string("Forrest Gump")}, std::string("Angeles"), std::vector<std::string>{});
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("New York City")}, std::string("an"), std::vector<std::string>{std::string("San Francisco")});
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("Star Wars"), std::string("posterity,"), std::string("Forrest Gump")}, std::string("h"), std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("San Francisco"), std::string("Miami")}, std::string("libertequal.y"), std::vector<std::string>{});
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, std::vector<std::string>{std::string("abcdefg")}, std::string("fofm"), std::vector<std::string>{});
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("New York City")}, std::string("aan"), std::vector<std::string>{});
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("The Dark Knight"), std::string("Star Wars"), std::string("Inception"), std::string("Forrest Gump")}, std::string("hhe"), std::vector<std::string>{});
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, std::vector<std::string>{std::string("abbcdefg"), std::string("fom"), std::string("abcdefg"), std::string("abbcdefg")}, std::string("fom"), std::vector<std::string>{std::string("fom")});
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg")}, std::string("To be or not to be, that is the question."), std::vector<std::string>{});
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, std::vector<std::string>{std::string("The Godfatosacknowlledged,phinxxher"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("union,"), std::string("tranquility,oxunion,"), std::string("posterity,"), std::string("Forrest Gump"), std::string("union,")}, std::string("h"), std::vector<std::string>{std::string("The Godfatosacknowlledged,phinxxher"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, std::vector<std::string>{std::string("osafortune,cknowlledged,p"), std::string("abcdefg"), std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{});
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("justice,The Dark Knight"), std::string("The Lord of the Rings"), std::string("and"), std::string("Inception"), std::string("Forrest Gump")}, std::string("he"), std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("justice,The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, std::vector<std::string>{std::string("abc(d)e"), std::string("ba%cd"), std::string("cde"), std::string("array"), std::string("12345")}, std::string("dozen"), std::vector<std::string>{});
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("DCt"), std::string("The Lord of the Rings"), std::string("union,"), std::string("posterity,"), std::string("Forrest Gump"), std::string("union,")}, std::string("h"), std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, std::vector<std::string>{std::string("osafortune,cknowlledged,p"), std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{});
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, std::vector<std::string>{std::string("wsrefgtrh"), std::string("zxyvtru"), std::string("asxwaqzx"), std::string("zxyvtConstitutionru"), std::string("kjbncxz")}, std::string("tr"), std::vector<std::string>{std::string("wsrefgtrh"), std::string("zxyvtru")});
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, std::vector<std::string>{std::string("kQEHdzw"), std::string("for"), std::string("asxwaqzx"), std::string("  The Lord of the Rings   "), std::string("Mi"), std::string("its"), std::string("kZWuN")}, std::string("Green"), std::vector<std::string>{});
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, std::vector<std::string>{std::string("abc(d)e"), std::string("ba%cd"), std::string("cde"), std::string("array"), std::string("12345"), std::string("12345")}, std::string("Saabc(d)en"), std::vector<std::string>{});
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, std::vector<std::string>{std::string("abc(d)e"), std::string("ba%cd"), std::string("cde"), std::string("array"), std::string("dog")}, std::string("doquartuzzen"), std::vector<std::string>{});
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("justice,The Dark Knight"), std::string("The Lord of the Rings"), std::string("and"), std::string("Inception"), std::string("Forrest Gump")}, std::string("hhate"), std::vector<std::string>{});
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, std::vector<std::string>{std::string("Washinestablishon"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("New York City")}, std::string("an"), std::vector<std::string>{std::string("San Francisco")});
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, std::vector<std::string>{std::string("abcdefg")}, std::string("rtr"), std::vector<std::string>{});
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, std::vector<std::string>{std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("union,"), std::string("posterity,"), std::string("Forrest Gump"), std::string("union,")}, std::string("h"), std::vector<std::string>{std::string("The Dark Knight"), std::string("The Lord of the Rings")});
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, std::vector<std::string>{std::string("The Godfatosacknowlledged,phinxxher"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("union,"), std::string("tranquility,oxunion,"), std::string("posterity,"), std::string("Forrest Gump"), std::string("union,")}, std::string("ourselvesh"), std::vector<std::string>{});
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, std::vector<std::string>{std::string("Washinestablishon"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("New York City")}, std::string("aan"), std::vector<std::string>{});
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("eqal.osacknsowlledged,phinxx"), std::vector<std::string>{});
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, std::vector<std::string>{std::string("Washinestablishon"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("DCC"), std::string("New York City")}, std::string("an"), std::vector<std::string>{std::string("San Francisco")});
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, std::vector<std::string>{std::string("fI have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"om"), std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{});
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, std::vector<std::string>{std::string("We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."), std::string("To be or not to be, that is the question."), std::string("I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""), std::string("Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.")}, std::string("eqal."), std::vector<std::string>{});
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("nan"), std::vector<std::string>{});
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, std::vector<std::string>{std::string("Washinestablishon"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami"), std::string("DCC"), std::string("New York City")}, std::string("Guoxxplibertequal.yan"), std::vector<std::string>{});
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, std::vector<std::string>{}, std::string("form"), std::vector<std::string>{});
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("tranquility,oxunion,doquartuzzen"), std::vector<std::string>{});
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York CitYy"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("liberty"), std::vector<std::string>{});
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, std::vector<std::string>{std::string("abcdefg"), std::string("abcdefg")}, std::string("To be or not to be,  that is the question."), std::vector<std::string>{});
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("union,"), std::string("pyeathesersrity,"), std::string("Forrest Gump"), std::string("union,")}, std::string("h"), std::vector<std::string>{std::string("The Godfather"), std::string("The Dark Knight"), std::string("The Lord of the Rings"), std::string("pyeathesersrity,")});
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("The Godfather"), std::string("justice,The Dark Knight"), std::string("The Lord of the Rings"), std::string("and"), std::string("Inception"), std::string("Forrest Gump")}, std::string("hhatethThe"), std::vector<std::string>{});
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, std::vector<std::string>{std::string("The Shawshank Redemption"), std::string("To be or not to be, that is the quesetion. Godfather"), std::string("The Godfather"), std::string("justice,The Dark Knight"), std::string("The Lord of the Rings"), std::string("and"), std::string("Inception"), std::string("Forrest Gump")}, std::string("hhatetmyhThe"), std::vector<std::string>{});
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, std::vector<std::string>{std::string("osafortune,cknowlledged,p"), std::string("abcdefg"), std::string("orm"), std::string("abcdefg")}, std::string("fom"), std::vector<std::string>{});
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, std::vector<std::string>{std::string("Washington"), std::string("DC"), std::string("New York City"), std::string("Boston"), std::string("Los Angeles"), std::string("San Francisco"), std::string("Miami")}, std::string("tranquility,oxunion,doquartuzLoszen"), std::vector<std::string>{});
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    std::cout << "OK\n";
    return 0;
}
