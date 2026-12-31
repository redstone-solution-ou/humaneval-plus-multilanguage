<?php
declare(strict_types=1);

require_once __DIR__ . "/solution.php";

function test_check(int $c, string $parenString, array $expected): void
{
    $result = parse_nested_parens($parenString);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}

function hep_chunk_0000(): void {
    test_check(0, "(()()) ((())) () ((())()())", [2, 3, 1, 3]);
    echo "ok 0 HEP_OK_TOKEN\n";
    test_check(1, "() (()) ((())) (((())))", [1, 2, 3, 4]);
    echo "ok 1 HEP_OK_TOKEN\n";
    test_check(2, "(()(())((())))", [4]);
    echo "ok 2 HEP_OK_TOKEN\n";
    test_check(3, "", []);
    echo "ok 3 HEP_OK_TOKEN\n";
    test_check(4, "((()))", [3]);
    echo "ok 4 HEP_OK_TOKEN\n";
    test_check(5, "(())(()())", [2]);
    echo "ok 5 HEP_OK_TOKEN\n";
    test_check(6, "(())(()(()))((()()))", [3]);
    echo "ok 6 HEP_OK_TOKEN\n";
    test_check(7, "(()()(((())))(()(())))()", [5]);
    echo "ok 7 HEP_OK_TOKEN\n";
    test_check(8, "()((()))", [3]);
    echo "ok 8 HEP_OK_TOKEN\n";
    test_check(9, "(())", [2]);
    echo "ok 9 HEP_OK_TOKEN\n";
    test_check(10, "()()()", [1]);
    echo "ok 10 HEP_OK_TOKEN\n";
    test_check(11, "()(())", [2]);
    echo "ok 11 HEP_OK_TOKEN\n";
    test_check(12, "(((())(()(()))((()()))))(()(()))((()()))", [5]);
    echo "ok 12 HEP_OK_TOKEN\n";
    test_check(13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", [8]);
    echo "ok 13 HEP_OK_TOKEN\n";
    test_check(14, "((()(())(()(()))((()()))))", [5]);
    echo "ok 14 HEP_OK_TOKEN\n";
    test_check(15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", [7]);
    echo "ok 15 HEP_OK_TOKEN\n";
    test_check(16, "((()()(((())))(()(())))())((()()))", [6]);
    echo "ok 16 HEP_OK_TOKEN\n";
    test_check(17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", [9]);
    echo "ok 17 HEP_OK_TOKEN\n";
    test_check(18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", [7]);
    echo "ok 18 HEP_OK_TOKEN\n";
    test_check(19, "((()(())((()(()))((()())))))", [6]);
    echo "ok 19 HEP_OK_TOKEN\n";
    test_check(20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", [11]);
    echo "ok 20 HEP_OK_TOKEN\n";
    test_check(21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", [10]);
    echo "ok 21 HEP_OK_TOKEN\n";
    test_check(22, "()()()()()()", [1]);
    echo "ok 22 HEP_OK_TOKEN\n";
    test_check(23, "((((((()))(()()((()))))(()))))", [8]);
    echo "ok 23 HEP_OK_TOKEN\n";
    test_check(24, "(((())))", [4]);
    echo "ok 24 HEP_OK_TOKEN\n";
    test_check(25, "((()())()())", [3]);
    echo "ok 25 HEP_OK_TOKEN\n";
    test_check(26, "()()()()()", [1]);
    echo "ok 26 HEP_OK_TOKEN\n";
    test_check(27, "((((())()))()(()))(())", [5]);
    echo "ok 27 HEP_OK_TOKEN\n";
    test_check(28, "((())()()()((((())(())))))", [6]);
    echo "ok 28 HEP_OK_TOKEN\n";
    test_check(29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", [10]);
    echo "ok 29 HEP_OK_TOKEN\n";
    test_check(30, "((((())())))(())(())", [5]);
    echo "ok 30 HEP_OK_TOKEN\n";
    test_check(31, "()(((())))", [4]);
    echo "ok 31 HEP_OK_TOKEN\n";
    test_check(32, "(((((((())))))))", [8]);
    echo "ok 32 HEP_OK_TOKEN\n";
    test_check(33, "(((((()(((()))))(()))()()())(())))()(())(())", [9]);
    echo "ok 33 HEP_OK_TOKEN\n";
    test_check(34, "((())())()()", [3]);
    echo "ok 34 HEP_OK_TOKEN\n";
    test_check(35, "((())()()((((())(())))))", [6]);
    echo "ok 35 HEP_OK_TOKEN\n";
    test_check(36, "(()(())()())", [3]);
    echo "ok 36 HEP_OK_TOKEN\n";
    test_check(37, "((((())(())))()()())((()))(())", [5]);
    echo "ok 37 HEP_OK_TOKEN\n";
    test_check(38, "((()))()()()", [3]);
    echo "ok 38 HEP_OK_TOKEN\n";
    test_check(39, "((((())())))(())", [5]);
    echo "ok 39 HEP_OK_TOKEN\n";
    test_check(40, "(((((((((((((((())))))))))))))))", [16]);
    echo "ok 40 HEP_OK_TOKEN\n";
    test_check(41, "((((((((((((())()()()))()))))(()))(())))))", [13]);
    echo "ok 41 HEP_OK_TOKEN\n";
    test_check(42, "(((((((())((((())(())))))))())))()", [11]);
    echo "ok 42 HEP_OK_TOKEN\n";
    test_check(43, "((((())((())))()(())))", [6]);
    echo "ok 43 HEP_OK_TOKEN\n";
    test_check(44, "((((((((((()))))))((()))()))))", [11]);
    echo "ok 44 HEP_OK_TOKEN\n";
    test_check(45, "(()(())())", [3]);
    echo "ok 45 HEP_OK_TOKEN\n";
    test_check(46, "()", [1]);
    echo "ok 46 HEP_OK_TOKEN\n";
    test_check(47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", [22]);
    echo "ok 47 HEP_OK_TOKEN\n";
    test_check(48, "((((((((()(()))))))(((()))()))))", [10]);
    echo "ok 48 HEP_OK_TOKEN\n";
    test_check(49, "((((((((((((((()))))))((()))()))))))))", [15]);
    echo "ok 49 HEP_OK_TOKEN\n";
}

function hep_chunk_0001(): void {
    test_check(50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", [17]);
    echo "ok 50 HEP_OK_TOKEN\n";
    test_check(51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", [19]);
    echo "ok 51 HEP_OK_TOKEN\n";
    test_check(52, "((((())((()))())(())))", [6]);
    echo "ok 52 HEP_OK_TOKEN\n";
    test_check(53, "((())()())", [3]);
    echo "ok 53 HEP_OK_TOKEN\n";
    test_check(54, "()()()()()((((((((((()))))))((()))()))))()", [11]);
    echo "ok 54 HEP_OK_TOKEN\n";
    test_check(55, "((((((((((())))))((()))))(()))))", [11]);
    echo "ok 55 HEP_OK_TOKEN\n";
    test_check(56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", [22]);
    echo "ok 56 HEP_OK_TOKEN\n";
    test_check(57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", [12]);
    echo "ok 57 HEP_OK_TOKEN\n";
    test_check(58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", [12]);
    echo "ok 58 HEP_OK_TOKEN\n";
    test_check(59, "((((((()))(()()((())))))))", [8]);
    echo "ok 59 HEP_OK_TOKEN\n";
    test_check(60, "(((((((()))))(()))))", [8]);
    echo "ok 60 HEP_OK_TOKEN\n";
    test_check(61, "()()()()", [1]);
    echo "ok 61 HEP_OK_TOKEN\n";
    test_check(62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", [14]);
    echo "ok 62 HEP_OK_TOKEN\n";
    test_check(63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", [14]);
    echo "ok 63 HEP_OK_TOKEN\n";
    test_check(64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", [16]);
    echo "ok 64 HEP_OK_TOKEN\n";
    test_check(65, "((((((((()(())))()))(((())))()))))", [10]);
    echo "ok 65 HEP_OK_TOKEN\n";
    test_check(66, "((((((((((()))))))((()))())))((())()()))", [11]);
    echo "ok 66 HEP_OK_TOKEN\n";
    test_check(67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", [18]);
    echo "ok 67 HEP_OK_TOKEN\n";
    test_check(68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", [20]);
    echo "ok 68 HEP_OK_TOKEN\n";
}

hep_chunk_0000();
hep_chunk_0001();
echo "OK\n";
