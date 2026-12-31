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
    std::string out = "[";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) {
            out += ", ";
        }
        out += '"';
        out += items[i];
        out += '"';
    }
    out += "]";
    return out;
}

static void test_check(int c, const std::string& paren_string, const std::vector<std::string>& expected) {
    const std::vector<std::string> result = separate_paren_groups(paren_string);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, std::string("(()()) ((())) () ((())()())"), std::vector<std::string>{std::string("(()())"), std::string("((()))"), std::string("()"), std::string("((())()())")});
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, std::string("() (()) ((())) (((())))"), std::vector<std::string>{std::string("()"), std::string("(())"), std::string("((()))"), std::string("(((())))")});
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, std::string("(()(())((())))"), std::vector<std::string>{std::string("(()(())((())))")});
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::string("( ) (( )) (( )( ))"), std::vector<std::string>{std::string("()"), std::string("(())"), std::string("(()())")});
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::string("()"), std::vector<std::string>{std::string("()")});
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::string("(())"), std::vector<std::string>{std::string("(())")});
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::string("((()))()"), std::vector<std::string>{std::string("((()))"), std::string("()")});
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::string("()()()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::string("()(()())()"), std::vector<std::string>{std::string("()"), std::string("(()())"), std::string("()")});
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::string("(((()()((())))))"), std::vector<std::string>{std::string("(((()()((())))))")});
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::string("((()()))(())"), std::vector<std::string>{std::string("((()()))"), std::string("(())")});
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::string("()(()()((())))"), std::vector<std::string>{std::string("()"), std::string("(()()((())))")});
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::string("()()()(((()())))()(())"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()"), std::string("(((()())))"), std::string("()"), std::string("(())")});
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::string("(((())))()((()()))"), std::vector<std::string>{std::string("(((())))"), std::string("()"), std::string("((()()))")});
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::string("(((())))()(((())))()((()()))((()()))"), std::vector<std::string>{std::string("(((())))"), std::string("()"), std::string("(((())))"), std::string("()"), std::string("((()()))"), std::string("((()()))")});
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, std::string("((((((())))()(((())))()((()()))((()())))()))(())"), std::vector<std::string>{std::string("((((((())))()(((())))()((()()))((()())))()))"), std::string("(())")});
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::string("()(()())()(()()((())))()"), std::vector<std::string>{std::string("()"), std::string("(()())"), std::string("()"), std::string("(()()((())))"), std::string("()")});
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::string("()(()()((()))(((()()((()))))))"), std::vector<std::string>{std::string("()"), std::string("(()()((()))(((()()((()))))))")});
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, std::string("()()((((()()((()))))))"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("((((()()((()))))))")});
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, std::string("()()((((()()((()))))()()()))"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("((((()()((()))))()()()))")});
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, std::string("()()()(((()())))()((()))"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()"), std::string("(((()())))"), std::string("()"), std::string("((()))")});
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, std::string("((()()((((((())))()(((())))()((()()))((()())))()))(())))(())"), std::vector<std::string>{std::string("((()()((((((())))()(((())))()((()()))((()())))()))(())))"), std::string("(())")});
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::string("()()()(()()()(((()())))()((()))((()())))()(())"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()"), std::string("(()()()(((()())))()((()))((()())))"), std::string("()"), std::string("(())")});
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, std::string("()()(()())()(()())()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("(()())"), std::string("()"), std::string("(()())"), std::string("()")});
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, std::string("(((()))())()((()()))"), std::vector<std::string>{std::string("(((()))())"), std::string("()"), std::string("((()()))")});
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, std::string("()()(()())()(()()((()))())()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("(()())"), std::string("()"), std::string("(()()((()))())"), std::string("()")});
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, std::string("()()((((()()((()))))))()(()())()(()()((())))()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("((((()()((()))))))"), std::string("()"), std::string("(()())"), std::string("()"), std::string("(()()((())))"), std::string("()")});
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::string("()()(((((()()((()))))))()(()())()(()))()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("(((((()()((()))))))()(()())()(()))"), std::string("()")});
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::string("((() ((()()((((((  )))))))()()))) (()(()))()(()())"), std::vector<std::string>{std::string("((()((()()(((((()))))))()())))"), std::string("(()(()))"), std::string("()"), std::string("(()())")});
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, std::string("((( ) ((( )) () (( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()((())()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, std::string("(()) (()) ((() ((())))()) ((())(()))()"), std::vector<std::string>{std::string("(())"), std::string("(())"), std::string("((()((())))())"), std::string("((())(()))"), std::string("()")});
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, std::string("((()) ()) ()(()) (()(())())"), std::vector<std::string>{std::string("((())())"), std::string("()"), std::string("(())"), std::string("(()(())())")});
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::string("((()) (())() (())(()))()(((())))((()()))((()))"), std::vector<std::string>{std::string("((())(())()(())(()))"), std::string("()"), std::string("(((())))"), std::string("((()()))"), std::string("((()))")});
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::string("(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))"), std::vector<std::string>{std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))")});
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, std::string("(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))()()()()()"), std::vector<std::string>{std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, std::string("()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, std::string("() ( ) (( )) ((( )))()(()()()) ((()())())() (()()()()()())"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("(())"), std::string("((()))"), std::string("()"), std::string("(()()())"), std::string("((()())())"), std::string("()"), std::string("(()()()()()())")});
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::string("((( ) (((()) (()) ((() ((())))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()(((())(())((()((())))())((())(()))()())()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, std::string("(()()()()()())"), std::vector<std::string>{std::string("(()()()()()())")});
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, std::string("(()) (()) "), std::vector<std::string>{std::string("(())"), std::string("(())")});
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, std::string("((( ) (((())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()(((()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, std::string("(()) ((((() ((()()((((((  )))))))()()))) (()(()))()(()()))) "), std::vector<std::string>{std::string("(())"), std::string("((((()((()()(((((()))))))()())))(()(()))()(()())))")});
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, std::string("((( ) (((()(())())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()(((()(())()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::string("()(())"), std::vector<std::string>{std::string("()"), std::string("(())")});
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, std::string("(())()"), std::vector<std::string>{std::string("(())"), std::string("()")});
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, std::string("(()(()))"), std::vector<std::string>{std::string("(()(()))")});
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, std::string("((( ) (((()(())()) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) (())(()))()((((()))((())))((()()))((())))() (( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()(((()(())())(())((()((())((((((()((()((()())))))))))))())((())(()))()())(())(()))()((((()))((())))((()()))((())))()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::string("(())(())"), std::vector<std::string>{std::string("(())"), std::string("(())")});
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, std::string(" (()) (()) ((() ((())))()) ((())(()))()"), std::vector<std::string>{std::string("(())"), std::string("(())"), std::string("((()((())))())"), std::string("((())(()))"), std::string("()")});
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::string("((())(()))()"), std::vector<std::string>{std::string("((())(()))"), std::string("()")});
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, std::string("()((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))"), std::vector<std::string>{std::string("()"), std::string("((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))")});
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::string("(()(())())"), std::vector<std::string>{std::string("(()(())())")});
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, std::string(""), std::vector<std::string>{});
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::string("((( ) )(((())) (()(())(( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((())(((()))(()(())(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::string("((()) ()) ()(( )) (()(())())"), std::vector<std::string>{std::string("((())())"), std::string("()"), std::string("(())"), std::string("(()(())())")});
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, std::string("(()()()())"), std::vector<std::string>{std::string("(()()()())")});
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, std::string("()(()())()(())"), std::vector<std::string>{std::string("()"), std::string("(()())"), std::string("()"), std::string("(())")});
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, std::string("()()()()()()((()))()()()((()))()()(())"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("(())")});
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::string("(()(()))()(()())"), std::vector<std::string>{std::string("(()(()))"), std::string("()"), std::string("(()())")});
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, std::string("((()())())()"), std::vector<std::string>{std::string("((()())())"), std::string("()")});
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, std::string("((( ) (((()) (()) ((() ((()))))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()(((())(())((()((()))))())(()()()()()())((())(()))()())()((()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, std::string("((( )) ()) ()(()) (()(())())"), std::vector<std::string>{std::string("((())())"), std::string("()"), std::string("(())"), std::string("(()(())())")});
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, std::string("((((((()) ((() ((() ())))))))))"), std::vector<std::string>{std::string("((((((())((()((()())))))))))")});
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::string("(((()) ()) ())"), std::vector<std::string>{std::string("(((())())())")});
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, std::string("(())((()(((())))((()()))(((((()) (())() (())(())((())((( ) (((()) (()) ((() ((())))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( )))))()))((())))))"), std::vector<std::string>{std::string("(())"), std::string("((()(((())))((()()))(((((())(())()(())(())((())((()(((())(())((()((())))())(()()()()()())((())(()))()())()((()))))(((())))(()))))()))((())))))")});
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::string("( ) (( )) (( )( ))       ()()()"), std::vector<std::string>{std::string("()"), std::string("(())"), std::string("(()())"), std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::string("(())(()())()((((((()))))))"), std::vector<std::string>{std::string("(())"), std::string("(()())"), std::string("()"), std::string("((((((()))))))")});
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, std::string("( )"), std::vector<std::string>{std::string("()")});
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::string("((()))"), std::vector<std::string>{std::string("((()))")});
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, std::string("((( ) ((( )) () (( )))))  (((( )))) (( ))"), std::vector<std::string>{std::string("((()((())()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::string("((( ) ((( )((( ) ((( )) () (( ))))) (((( )))) (( ))) () (( ))))) (((( )))) (( ))"), std::vector<std::string>{std::string("((()((()((()((())()(()))))(((())))(()))()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, std::string("() ( ) (( )) ((( )))()(()()()) ((()())())()(()()()()()())"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("(())"), std::string("((()))"), std::string("()"), std::string("(()()())"), std::string("((()())())"), std::string("()"), std::string("(()()()()()())")});
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, std::string("(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())()(())))(((())))(((())))()()()()()"), std::vector<std::string>{std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())))"), std::string("(((())()(())))"), std::string("(((())))"), std::string("(((())))"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, std::string("((()())())()(()()()()()())"), std::vector<std::string>{std::string("((()())())"), std::string("()"), std::string("(()()()()()())")});
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, std::string("((()))(()()())"), std::vector<std::string>{std::string("((()))"), std::string("(()()())")});
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, std::string("((( ))) (( ))"), std::vector<std::string>{std::string("((()))"), std::string("(())")});
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::string("(((())))"), std::vector<std::string>{std::string("(((())))")});
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, std::string("((() ((()()))))()(()()())()(()())"), std::vector<std::string>{std::string("((()((()()))))"), std::string("()"), std::string("(()()())"), std::string("()"), std::string("(()())")});
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, std::string("(((((((() (((()()))))))))))"), std::vector<std::string>{std::string("(((((((()(((()()))))))))))")});
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, std::string("((()))()(())"), std::vector<std::string>{std::string("((()))"), std::string("()"), std::string("(())")});
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, std::string("()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()"), std::vector<std::string>{std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, std::string("(()())()"), std::vector<std::string>{std::string("(()())"), std::string("()")});
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, std::string("((())(()(()(()))()(()())()()((()))()()()((()))()))()"), std::vector<std::string>{std::string("((())(()(()(()))()(()())()()((()))()()()((()))()))"), std::string("()")});
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, std::string("((( ) ((( )) () (( ))))) (((( )) )) (( ))"), std::vector<std::string>{std::string("((()((())()(()))))"), std::string("(((())))"), std::string("(())")});
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, std::string("((()())())()(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())"), std::vector<std::string>{std::string("((()())())"), std::string("()"), std::string("(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())")});
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, std::string("(((()())))"), std::vector<std::string>{std::string("(((()())))")});
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, std::string("(())()()()((()))()()()"), std::vector<std::string>{std::string("(())"), std::string("()"), std::string("()"), std::string("()"), std::string("((()))"), std::string("()"), std::string("()"), std::string("()")});
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    std::cout << "OK\n";
    return 0;
}
