#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_print_list(const int64_t *items, size_t len)
{
    if (items == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const char *paren_string, const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = parse_nested_parens(paren_string, &len);
    bool ok = len == expected_len && (result != NULL || len == 0);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_list(result, len);
        fprintf(stderr, ", expected ");
        test_print_list(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}

static void hep_chunk_0000(void) {
    test_check(0, "(()()) ((())) () ((())()())", (int64_t[]){2LL, 3LL, 1LL, 3LL}, 4);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, "() (()) ((())) (((())))", (int64_t[]){1LL, 2LL, 3LL, 4LL}, 4);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, "(()(())((())))", (int64_t[]){4LL}, 1);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, "", (int64_t[]){0}, 0);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, "((()))", (int64_t[]){3LL}, 1);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, "(())(()())", (int64_t[]){2LL}, 1);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, "(())(()(()))((()()))", (int64_t[]){3LL}, 1);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, "(()()(((())))(()(())))()", (int64_t[]){5LL}, 1);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, "()((()))", (int64_t[]){3LL}, 1);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, "(())", (int64_t[]){2LL}, 1);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, "()()()", (int64_t[]){1LL}, 1);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, "()(())", (int64_t[]){2LL}, 1);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, "(((())(()(()))((()()))))(()(()))((()()))", (int64_t[]){5LL}, 1);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", (int64_t[]){8LL}, 1);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, "((()(())(()(()))((()()))))", (int64_t[]){5LL}, 1);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", (int64_t[]){7LL}, 1);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, "((()()(((())))(()(())))())((()()))", (int64_t[]){6LL}, 1);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", (int64_t[]){9LL}, 1);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", (int64_t[]){7LL}, 1);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, "((()(())((()(()))((()())))))", (int64_t[]){6LL}, 1);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", (int64_t[]){11LL}, 1);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", (int64_t[]){10LL}, 1);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, "()()()()()()", (int64_t[]){1LL}, 1);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, "((((((()))(()()((()))))(()))))", (int64_t[]){8LL}, 1);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, "(((())))", (int64_t[]){4LL}, 1);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, "((()())()())", (int64_t[]){3LL}, 1);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, "()()()()()", (int64_t[]){1LL}, 1);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, "((((())()))()(()))(())", (int64_t[]){5LL}, 1);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, "((())()()()((((())(())))))", (int64_t[]){6LL}, 1);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", (int64_t[]){10LL}, 1);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, "((((())())))(())(())", (int64_t[]){5LL}, 1);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, "()(((())))", (int64_t[]){4LL}, 1);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, "(((((((())))))))", (int64_t[]){8LL}, 1);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, "(((((()(((()))))(()))()()())(())))()(())(())", (int64_t[]){9LL}, 1);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, "((())())()()", (int64_t[]){3LL}, 1);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, "((())()()((((())(())))))", (int64_t[]){6LL}, 1);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, "(()(())()())", (int64_t[]){3LL}, 1);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, "((((())(())))()()())((()))(())", (int64_t[]){5LL}, 1);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, "((()))()()()", (int64_t[]){3LL}, 1);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, "((((())())))(())", (int64_t[]){5LL}, 1);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, "(((((((((((((((())))))))))))))))", (int64_t[]){16LL}, 1);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, "((((((((((((())()()()))()))))(()))(())))))", (int64_t[]){13LL}, 1);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, "(((((((())((((())(())))))))())))()", (int64_t[]){11LL}, 1);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, "((((())((())))()(())))", (int64_t[]){6LL}, 1);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, "((((((((((()))))))((()))()))))", (int64_t[]){11LL}, 1);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, "(()(())())", (int64_t[]){3LL}, 1);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, "()", (int64_t[]){1LL}, 1);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", (int64_t[]){22LL}, 1);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, "((((((((()(()))))))(((()))()))))", (int64_t[]){10LL}, 1);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, "((((((((((((((()))))))((()))()))))))))", (int64_t[]){15LL}, 1);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", (int64_t[]){17LL}, 1);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", (int64_t[]){19LL}, 1);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, "((((())((()))())(())))", (int64_t[]){6LL}, 1);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, "((())()())", (int64_t[]){3LL}, 1);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, "()()()()()((((((((((()))))))((()))()))))()", (int64_t[]){11LL}, 1);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, "((((((((((())))))((()))))(()))))", (int64_t[]){11LL}, 1);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", (int64_t[]){22LL}, 1);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", (int64_t[]){12LL}, 1);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", (int64_t[]){12LL}, 1);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, "((((((()))(()()((())))))))", (int64_t[]){8LL}, 1);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, "(((((((()))))(()))))", (int64_t[]){8LL}, 1);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, "()()()()", (int64_t[]){1LL}, 1);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", (int64_t[]){14LL}, 1);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", (int64_t[]){14LL}, 1);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", (int64_t[]){16LL}, 1);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, "((((((((()(())))()))(((())))()))))", (int64_t[]){10LL}, 1);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, "((((((((((()))))))((()))())))((())()()))", (int64_t[]){11LL}, 1);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", (int64_t[]){18LL}, 1);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", (int64_t[]){20LL}, 1);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    puts("OK");
    return 0;
}
