#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, int64_t n, const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = factorize(n, &len);

    if (result == NULL && len > 0) {
        fprintf(stderr, "case %d: got NULL with length %zu, expected ", c, len);
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    bool ok = len == expected_len;
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_array(result, len);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}

static void hep_chunk_0000(void) {
    test_check(0, 2LL, (int64_t[]){2LL}, 1);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 4LL, (int64_t[]){2LL, 2LL}, 2);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 8LL, (int64_t[]){2LL, 2LL, 2LL}, 3);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 57LL, (int64_t[]){3LL, 19LL}, 2);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 3249LL, (int64_t[]){3LL, 3LL, 19LL, 19LL}, 4);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 185193LL, (int64_t[]){3LL, 3LL, 3LL, 19LL, 19LL, 19LL}, 6);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 20577LL, (int64_t[]){3LL, 19LL, 19LL, 19LL}, 4);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 18LL, (int64_t[]){2LL, 3LL, 3LL}, 3);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 10LL, (int64_t[]){2LL, 5LL}, 2);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 15LL, (int64_t[]){3LL, 5LL}, 2);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 28LL, (int64_t[]){2LL, 2LL, 7LL}, 3);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 1024LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL}, 10);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 131LL, (int64_t[]){131LL}, 1);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 33LL, (int64_t[]){3LL, 11LL}, 2);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 1000LL, (int64_t[]){2LL, 2LL, 2LL, 5LL, 5LL, 5LL}, 6);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 100LL, (int64_t[]){2LL, 2LL, 5LL, 5LL}, 4);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 123456789LL, (int64_t[]){3LL, 3LL, 3607LL, 3803LL}, 4);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 987654321LL, (int64_t[]){3LL, 3LL, 17LL, 17LL, 379721LL}, 5);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 1025LL, (int64_t[]){5LL, 5LL, 41LL}, 3);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 11LL, (int64_t[]){11LL}, 1);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 1026LL, (int64_t[]){2LL, 3LL, 3LL, 3LL, 19LL}, 5);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 29LL, (int64_t[]){29LL}, 1);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 1027LL, (int64_t[]){13LL, 79LL}, 2);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 14LL, (int64_t[]){2LL, 7LL}, 2);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 34LL, (int64_t[]){2LL, 17LL}, 2);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 13LL, (int64_t[]){13LL}, 1);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 99LL, (int64_t[]){3LL, 3LL, 11LL}, 3);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 132LL, (int64_t[]){2LL, 2LL, 3LL, 11LL}, 4);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 123456790LL, (int64_t[]){2LL, 5LL, 37LL, 333667LL}, 4);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 1023LL, (int64_t[]){3LL, 11LL, 31LL}, 3);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, 123456788LL, (int64_t[]){2LL, 2LL, 7LL, 13LL, 17LL, 71LL, 281LL}, 7);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, 32LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL}, 5);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 31LL, (int64_t[]){31LL}, 1);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 1022LL, (int64_t[]){2LL, 7LL, 73LL}, 3);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 987654320LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 5LL, 37LL, 333667LL}, 7);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 123456791LL, (int64_t[]){123456791LL}, 1);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, 1028LL, (int64_t[]){2LL, 2LL, 257LL}, 3);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 123456787LL, (int64_t[]){31LL, 31LL, 128467LL}, 3);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 123456792LL, (int64_t[]){2LL, 2LL, 2LL, 3LL, 59LL, 87187LL}, 6);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 27LL, (int64_t[]){3LL, 3LL, 3LL}, 3);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 39LL, (int64_t[]){3LL, 13LL}, 2);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, 12LL, (int64_t[]){2LL, 2LL, 3LL}, 3);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, 30LL, (int64_t[]){2LL, 3LL, 5LL}, 3);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, 2147483647LL, (int64_t[]){2147483647LL}, 1);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 1207943LL, (int64_t[]){11LL, 11LL, 67LL, 149LL}, 4);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, 112234369LL, (int64_t[]){13LL, 8633413LL}, 2);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, 999983LL, (int64_t[]){999983LL}, 1);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 1003001001LL, (int64_t[]){3LL, 31LL, 10784957LL}, 3);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, 43121192843LL, (int64_t[]){26731LL, 1613153LL}, 2);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 1073741789LL, (int64_t[]){1073741789LL}, 1);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, 9999999967LL, (int64_t[]){9999999967LL}, 1);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, 1003001000LL, (int64_t[]){2LL, 2LL, 2LL, 5LL, 5LL, 5LL, 1003001LL}, 7);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, 112234370LL, (int64_t[]){2LL, 5LL, 11223437LL}, 3);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, 56LL, (int64_t[]){2LL, 2LL, 2LL, 7LL}, 4);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, 9999999966LL, (int64_t[]){2LL, 3LL, 11LL, 457LL, 331543LL}, 5);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, 2147483646LL, (int64_t[]){2LL, 3LL, 3LL, 7LL, 11LL, 31LL, 151LL, 331LL}, 8);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, 1003000999LL, (int64_t[]){7LL, 11LL, 13LL, 41LL, 24439LL}, 5);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, 1207942LL, (int64_t[]){2LL, 41LL, 14731LL}, 3);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, 999984LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 3LL, 83LL, 251LL}, 7);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, 79LL, (int64_t[]){79LL}, 1);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, 80LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 5LL}, 5);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, 1003001002LL, (int64_t[]){2LL, 181LL, 631LL, 4391LL}, 4);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, 78LL, (int64_t[]){2LL, 3LL, 13LL}, 3);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, 77LL, (int64_t[]){7LL, 11LL}, 2);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, 112234368LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 2LL, 3LL, 19LL, 15383LL}, 10);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, 9999999965LL, (int64_t[]){5LL, 29LL, 1327LL, 51971LL}, 4);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, 83LL, (int64_t[]){83LL}, 1);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, 76LL, (int64_t[]){2LL, 2LL, 19LL}, 3);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, 75LL, (int64_t[]){3LL, 5LL, 5LL}, 3);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, 112234367LL, (int64_t[]){7LL, 16033481LL}, 2);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, 52LL, (int64_t[]){2LL, 2LL, 13LL}, 3);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, 112234371LL, (int64_t[]){3LL, 37411457LL}, 2);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, 2147483645LL, (int64_t[]){5LL, 19LL, 22605091LL}, 3);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, 53LL, (int64_t[]){53LL}, 1);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, 9999999964LL, (int64_t[]){2LL, 2LL, 17LL, 17LL, 31LL, 173LL, 1613LL}, 7);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, 112234372LL, (int64_t[]){2LL, 2LL, 28058593LL}, 3);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, 1003001004LL, (int64_t[]){2LL, 2LL, 3LL, 3LL, 27861139LL}, 5);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, 101LL, (int64_t[]){101LL}, 1);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, 6LL, (int64_t[]){2LL, 3LL}, 2);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, 1003001005LL, (int64_t[]){5LL, 200600201LL}, 2);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, 1073741788LL, (int64_t[]){2LL, 2LL, 7LL, 2341LL, 16381LL}, 5);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, 67LL, (int64_t[]){67LL}, 1);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, 123456786LL, (int64_t[]){2LL, 3LL, 20576131LL}, 3);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, 1003001003LL, (int64_t[]){17LL, 59LL, 101LL, 9901LL}, 4);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, 47LL, (int64_t[]){47LL}, 1);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, 58LL, (int64_t[]){2LL, 29LL}, 2);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, 26LL, (int64_t[]){2LL, 13LL}, 2);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, 51LL, (int64_t[]){3LL, 17LL}, 2);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, 55LL, (int64_t[]){5LL, 11LL}, 2);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, 38LL, (int64_t[]){2LL, 19LL}, 2);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, 37LL, (int64_t[]){37LL}, 1);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(91, 17LL, (int64_t[]){17LL}, 1);
    printf("ok 91 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, 125LL, (int64_t[]){5LL, 5LL, 5LL}, 3);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, 7919LL, (int64_t[]){7919LL}, 1);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, 987654322LL, (int64_t[]){2LL, 701LL, 704461LL}, 3);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(95, 43121192841LL, (int64_t[]){3LL, 3LL, 131LL, 1237LL, 29567LL}, 5);
    printf("ok 95 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(96, 43121192844LL, (int64_t[]){2LL, 2LL, 3LL, 3593432737LL}, 4);
    printf("ok 96 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, 987654323LL, (int64_t[]){987654323LL}, 1);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(98, 43121192842LL, (int64_t[]){2LL, 7LL, 13LL, 5717LL, 41443LL}, 5);
    printf("ok 98 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(99, 123456785LL, (int64_t[]){5LL, 24691357LL}, 2);
    printf("ok 99 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0002(void) {
    test_check(100, 112234366LL, (int64_t[]){2LL, 56117183LL}, 2);
    printf("ok 100 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(101, 999982LL, (int64_t[]){2LL, 79LL, 6329LL}, 3);
    printf("ok 101 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(102, 112234365LL, (int64_t[]){3LL, 3LL, 5LL, 23LL, 108439LL}, 5);
    printf("ok 102 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(103, 43121192845LL, (int64_t[]){5LL, 8624238569LL}, 2);
    printf("ok 103 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(104, 2147483644LL, (int64_t[]){2LL, 2LL, 233LL, 1103LL, 2089LL}, 5);
    printf("ok 104 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(105, 1207944LL, (int64_t[]){2LL, 2LL, 2LL, 3LL, 3LL, 19LL, 883LL}, 7);
    printf("ok 105 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(106, 1073741790LL, (int64_t[]){2LL, 3LL, 5LL, 11LL, 47LL, 107LL, 647LL}, 7);
    printf("ok 106 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(107, 1073741791LL, (int64_t[]){29LL, 97LL, 381707LL}, 3);
    printf("ok 107 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(108, 9999999969LL, (int64_t[]){3LL, 3333333323LL}, 2);
    printf("ok 108 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(109, 2147483643LL, (int64_t[]){3LL, 715827881LL}, 2);
    printf("ok 109 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(110, 1207945LL, (int64_t[]){5LL, 241589LL}, 2);
    printf("ok 110 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(111, 43121192840LL, (int64_t[]){2LL, 2LL, 2LL, 5LL, 11LL, 98002711LL}, 6);
    printf("ok 111 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(112, 1207946LL, (int64_t[]){2LL, 31LL, 19483LL}, 3);
    printf("ok 112 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(113, 1003000998LL, (int64_t[]){2LL, 3LL, 167LL, 1000999LL}, 4);
    printf("ok 113 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(114, 43121192839LL, (int64_t[]){239LL, 180423401LL}, 2);
    printf("ok 114 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(115, 112234364LL, (int64_t[]){2LL, 2LL, 11LL, 643LL, 3967LL}, 5);
    printf("ok 115 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(116, 9999999968LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL, 7LL, 7LL, 6377551LL}, 8);
    printf("ok 116 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(117, 987654324LL, (int64_t[]){2LL, 2LL, 3LL, 443LL, 185789LL}, 5);
    printf("ok 117 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(118, 1207947LL, (int64_t[]){3LL, 13LL, 47LL, 659LL}, 4);
    printf("ok 118 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(119, 999980LL, (int64_t[]){2LL, 2LL, 5LL, 49999LL}, 4);
    printf("ok 119 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(120, 999979LL, (int64_t[]){999979LL}, 1);
    printf("ok 120 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(121, 999981LL, (int64_t[]){3LL, 3LL, 111109LL}, 3);
    printf("ok 121 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(122, 43121192838LL, (int64_t[]){2LL, 3LL, 7186865473LL}, 3);
    printf("ok 122 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(123, 987654319LL, (int64_t[]){987654319LL}, 1);
    printf("ok 123 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(124, 999985LL, (int64_t[]){5LL, 7LL, 28571LL}, 3);
    printf("ok 124 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(125, 2147483642LL, (int64_t[]){2LL, 23LL, 46684427LL}, 3);
    printf("ok 125 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(126, 2147483641LL, (int64_t[]){2699LL, 795659LL}, 2);
    printf("ok 126 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(127, 46LL, (int64_t[]){2LL, 23LL}, 2);
    printf("ok 127 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(128, 43121192837LL, (int64_t[]){769LL, 2383LL, 23531LL}, 3);
    printf("ok 128 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(129, 999987LL, (int64_t[]){3LL, 257LL, 1297LL}, 3);
    printf("ok 129 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(130, 987654325LL, (int64_t[]){5LL, 5LL, 7LL, 337LL, 16747LL}, 5);
    printf("ok 130 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(131, 1003000997LL, (int64_t[]){23LL, 317LL, 137567LL}, 3);
    printf("ok 131 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(132, 987654326LL, (int64_t[]){2LL, 131LL, 3769673LL}, 3);
    printf("ok 132 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(133, 1207948LL, (int64_t[]){2LL, 2LL, 7LL, 7LL, 6163LL}, 5);
    printf("ok 133 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(134, 999986LL, (int64_t[]){2LL, 13LL, 38461LL}, 3);
    printf("ok 134 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(135, 987654327LL, (int64_t[]){3LL, 11LL, 31LL, 163LL, 5923LL}, 5);
    printf("ok 135 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(136, 50LL, (int64_t[]){2LL, 5LL, 5LL}, 3);
    printf("ok 136 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(137, 999978LL, (int64_t[]){2LL, 3LL, 7LL, 29LL, 821LL}, 5);
    printf("ok 137 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(138, 999988LL, (int64_t[]){2LL, 2LL, 11LL, 22727LL}, 4);
    printf("ok 138 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(139, 999977LL, (int64_t[]){11LL, 90907LL}, 2);
    printf("ok 139 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(140, 999989LL, (int64_t[]){19LL, 52631LL}, 2);
    printf("ok 140 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(141, 9999999963LL, (int64_t[]){3LL, 3LL, 3LL, 370370369LL}, 4);
    printf("ok 141 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(142, 44LL, (int64_t[]){2LL, 2LL, 11LL}, 3);
    printf("ok 142 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(143, 43LL, (int64_t[]){43LL}, 1);
    printf("ok 143 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(144, 42LL, (int64_t[]){2LL, 3LL, 7LL}, 3);
    printf("ok 144 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    puts("OK");
    return 0;
}
