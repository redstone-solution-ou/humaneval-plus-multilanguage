#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_print_strings(const char *const *items, size_t count)
{
    fputc('[', stderr);
    for (size_t i = 0; i < count; i++) {
        if (i > 0) {
            fputs(", ", stderr);
        }
        if (items[i] == NULL) {
            fputs("NULL", stderr);
        } else {
            fprintf(stderr, "\"%s\"", items[i]);
        }
    }
    fputc(']', stderr);
}

static void test_check(int c, const char *paren_string, const char *const *expected, size_t expected_count)
{
    size_t count = 0;
    char **result = separate_paren_groups(paren_string, &count);

    if (result == NULL && count > 0) {
        fprintf(stderr, "case %d: got NULL with count %zu, expected ", c, count);
        test_print_strings(expected, expected_count);
        fputc('\n', stderr);
        exit(1);
    }

    bool ok = count == expected_count;
    for (size_t i = 0; ok && i < count; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_strings((const char *const *)result, count);
        fputs(", expected ", stderr);
        test_print_strings(expected, expected_count);
        fputc('\n', stderr);
        exit(1);
    }

    for (size_t i = 0; i < count; i++) {
        free(result[i]);
    }
    free(result);
}

static void hep_chunk_0000(void) {
    test_check(0, "(()()) ((())) () ((())()())", (const char *[]){"(()())", "((()))", "()", "((())()())"}, 4);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, "() (()) ((())) (((())))", (const char *[]){"()", "(())", "((()))", "(((())))"}, 4);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, "(()(())((())))", (const char *[]){"(()(())((())))"}, 1);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, "( ) (( )) (( )( ))", (const char *[]){"()", "(())", "(()())"}, 3);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, "()", (const char *[]){"()"}, 1);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, "(())", (const char *[]){"(())"}, 1);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, "((()))()", (const char *[]){"((()))", "()"}, 2);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, "()()()", (const char *[]){"()", "()", "()"}, 3);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, "()(()())()", (const char *[]){"()", "(()())", "()"}, 3);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, "(((()()((())))))", (const char *[]){"(((()()((())))))"}, 1);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, "((()()))(())", (const char *[]){"((()()))", "(())"}, 2);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, "()(()()((())))", (const char *[]){"()", "(()()((())))"}, 2);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, "()()()(((()())))()(())", (const char *[]){"()", "()", "()", "(((()())))", "()", "(())"}, 6);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, "(((())))()((()()))", (const char *[]){"(((())))", "()", "((()()))"}, 3);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, "(((())))()(((())))()((()()))((()()))", (const char *[]){"(((())))", "()", "(((())))", "()", "((()()))", "((()()))"}, 6);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, "((((((())))()(((())))()((()()))((()())))()))(())", (const char *[]){"((((((())))()(((())))()((()()))((()())))()))", "(())"}, 2);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, "()(()())()(()()((())))()", (const char *[]){"()", "(()())", "()", "(()()((())))", "()"}, 5);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, "()(()()((()))(((()()((()))))))", (const char *[]){"()", "(()()((()))(((()()((()))))))"}, 2);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, "()()((((()()((()))))))", (const char *[]){"()", "()", "((((()()((()))))))"}, 3);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, "()()((((()()((()))))()()()))", (const char *[]){"()", "()", "((((()()((()))))()()()))"}, 3);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, "()()()(((()())))()((()))", (const char *[]){"()", "()", "()", "(((()())))", "()", "((()))"}, 6);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, "((()()((((((())))()(((())))()((()()))((()())))()))(())))(())", (const char *[]){"((()()((((((())))()(((())))()((()()))((()())))()))(())))", "(())"}, 2);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, "()()()(()()()(((()())))()((()))((()())))()(())", (const char *[]){"()", "()", "()", "(()()()(((()())))()((()))((()())))", "()", "(())"}, 6);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, "()()(()())()(()())()", (const char *[]){"()", "()", "(()())", "()", "(()())", "()"}, 6);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, "(((()))())()((()()))", (const char *[]){"(((()))())", "()", "((()()))"}, 3);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, "()()(()())()(()()((()))())()", (const char *[]){"()", "()", "(()())", "()", "(()()((()))())", "()"}, 6);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, "()()((((()()((()))))))()(()())()(()()((())))()", (const char *[]){"()", "()", "((((()()((()))))))", "()", "(()())", "()", "(()()((())))", "()"}, 8);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, "()()(((((()()((()))))))()(()())()(()))()", (const char *[]){"()", "()", "(((((()()((()))))))()(()())()(()))", "()"}, 4);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, "((() ((()()((((((  )))))))()()))) (()(()))()(()())", (const char *[]){"((()((()()(((((()))))))()())))", "(()(()))", "()", "(()())"}, 4);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, "((( ) ((( )) () (( ))))) (((( )))) (( ))", (const char *[]){"((()((())()(()))))", "(((())))", "(())"}, 3);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, "(()) (()) ((() ((())))()) ((())(()))()", (const char *[]){"(())", "(())", "((()((())))())", "((())(()))", "()"}, 5);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, "((()) ()) ()(()) (()(())())", (const char *[]){"((())())", "()", "(())", "(()(())())"}, 4);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, "((()) (())() (())(()))()(((())))((()()))((()))", (const char *[]){"((())(())()(())(()))", "()", "(((())))", "((()()))", "((()))"}, 5);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))", (const char *[]){"(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))"}, 10);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))()()()()()", (const char *[]){"(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "()", "()", "()", "()", "()"}, 15);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, "()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()", (const char *[]){"()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()"}, 34);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, "() ( ) (( )) ((( )))()(()()()) ((()())())() (()()()()()())", (const char *[]){"()", "()", "(())", "((()))", "()", "(()()())", "((()())())", "()", "(()()()()()())"}, 9);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, "((( ) (((()) (()) ((() ((())))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", (const char *[]){"((()(((())(())((()((())))())((())(()))()())()(()))))", "(((())))", "(())"}, 3);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, "(()()()()()())", (const char *[]){"(()()()()()())"}, 1);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, "(()) (()) ", (const char *[]){"(())", "(())"}, 2);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, "((( ) (((())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", (const char *[]){"((()(((()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))", "(((())))", "(())"}, 3);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, "(()) ((((() ((()()((((((  )))))))()()))) (()(()))()(()()))) ", (const char *[]){"(())", "((((()((()()(((((()))))))()())))(()(()))()(()())))"}, 2);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, "((( ) (((()(())())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", (const char *[]){"((()(((()(())()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))", "(((())))", "(())"}, 3);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, "()(())", (const char *[]){"()", "(())"}, 2);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, "(())()", (const char *[]){"(())", "()"}, 2);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, "(()(()))", (const char *[]){"(()(()))"}, 1);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, "((( ) (((()(())()) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) (())(()))()((((()))((())))((()()))((())))() (( ))))) (((( )))) (( ))", (const char *[]){"((()(((()(())())(())((()((())((((((()((()((()())))))))))))())((())(()))()())(())(()))()((((()))((())))((()()))((())))()(()))))", "(((())))", "(())"}, 3);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, "(())(())", (const char *[]){"(())", "(())"}, 2);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, " (()) (()) ((() ((())))()) ((())(()))()", (const char *[]){"(())", "(())", "((()((())))())", "((())(()))", "()"}, 5);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, "((())(()))()", (const char *[]){"((())(()))", "()"}, 2);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, "()((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))", (const char *[]){"()", "((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))"}, 2);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, "(()(())())", (const char *[]){"(()(())())"}, 1);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, "", (const char *[]){0}, 0);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, "((( ) )(((())) (()(())(( ))))) (((( )))) (( ))", (const char *[]){"((())(((()))(()(())(()))))", "(((())))", "(())"}, 3);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, "((()) ()) ()(( )) (()(())())", (const char *[]){"((())())", "()", "(())", "(()(())())"}, 4);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, "(()()()())", (const char *[]){"(()()()())"}, 1);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, "()(()())()(())", (const char *[]){"()", "(()())", "()", "(())"}, 4);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, "()()()()()()((()))()()()((()))()()(())", (const char *[]){"()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "(())"}, 14);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, "(()(()))()(()())", (const char *[]){"(()(()))", "()", "(()())"}, 3);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, "((()())())()", (const char *[]){"((()())())", "()"}, 2);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, "((( ) (((()) (()) ((() ((()))))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( ))", (const char *[]){"((()(((())(())((()((()))))())(()()()()()())((())(()))()())()((()))))", "(((())))", "(())"}, 3);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, "((( )) ()) ()(()) (()(())())", (const char *[]){"((())())", "()", "(())", "(()(())())"}, 4);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, "((((((()) ((() ((() ())))))))))", (const char *[]){"((((((())((()((()())))))))))"}, 1);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, "(((()) ()) ())", (const char *[]){"(((())())())"}, 1);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, "(())((()(((())))((()()))(((((()) (())() (())(())((())((( ) (((()) (()) ((() ((())))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( )))))()))((())))))", (const char *[]){"(())", "((()(((())))((()()))(((((())(())()(())(())((())((()(((())(())((()((())))())(()()()()()())((())(()))()())()((()))))(((())))(()))))()))((())))))"}, 2);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, "( ) (( )) (( )( ))       ()()()", (const char *[]){"()", "(())", "(()())", "()", "()", "()"}, 6);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, "(())(()())()((((((()))))))", (const char *[]){"(())", "(()())", "()", "((((((()))))))"}, 4);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, "( )", (const char *[]){"()"}, 1);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, "((()))", (const char *[]){"((()))"}, 1);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, "((( ) ((( )) () (( )))))  (((( )))) (( ))", (const char *[]){"((()((())()(()))))", "(((())))", "(())"}, 3);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, "((( ) ((( )((( ) ((( )) () (( ))))) (((( )))) (( ))) () (( ))))) (((( )))) (( ))", (const char *[]){"((()((()((()((())()(()))))(((())))(()))()(()))))", "(((())))", "(())"}, 3);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, "() ( ) (( )) ((( )))()(()()()) ((()())())()(()()()()()())", (const char *[]){"()", "()", "(())", "((()))", "()", "(()()())", "((()())())", "()", "(()()()()()())"}, 9);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())()(())))(((())))(((())))()()()()()", (const char *[]){"(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())()(())))", "(((())))", "(((())))", "()", "()", "()", "()", "()"}, 15);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, "((()())())()(()()()()()())", (const char *[]){"((()())())", "()", "(()()()()()())"}, 3);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, "((()))(()()())", (const char *[]){"((()))", "(()()())"}, 2);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, "((( ))) (( ))", (const char *[]){"((()))", "(())"}, 2);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, "(((())))", (const char *[]){"(((())))"}, 1);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, "((() ((()()))))()(()()())()(()())", (const char *[]){"((()((()()))))", "()", "(()()())", "()", "(()())"}, 5);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, "(((((((() (((()()))))))))))", (const char *[]){"(((((((()(((()()))))))))))"}, 1);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, "((()))()(())", (const char *[]){"((()))", "()", "(())"}, 3);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, "()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()", (const char *[]){"()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()"}, 22);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, "(()())()", (const char *[]){"(()())", "()"}, 2);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, "((())(()(()(()))()(()())()()((()))()()()((()))()))()", (const char *[]){"((())(()(()(()))()(()())()()((()))()()()((()))()))", "()"}, 2);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, "((( ) ((( )) () (( ))))) (((( )) )) (( ))", (const char *[]){"((()((())()(()))))", "(((())))", "(())"}, 3);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, "((()())())()(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())", (const char *[]){"((()())())", "()", "(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())"}, 3);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, "(((()())))", (const char *[]){"(((()())))"}, 1);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, "(())()()()((()))()()()", (const char *[]){"(())", "()", "()", "()", "((()))", "()", "()", "()"}, 8);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    puts("OK");
    return 0;
}
