#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_check(int c, int64_t a, bool expected)
{
    bool result = is_multiply_prime(a);
    if (result != expected) {
        fprintf(stderr, "case %d: is_multiply_prime(%lld) returned %s, expected %s\n",
                c, (long long)a, result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 5LL, false);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 30LL, true);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 8LL, true);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 10LL, false);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 33LL, false);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 49LL, false);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 77LL, false);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 91LL, false);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 99LL, true);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 6LL, false);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 90LL, false);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 98LL, true);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 25LL, false);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 21LL, false);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 48LL, false);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 20LL, true);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 22LL, false);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 32LL, false);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 26LL, false);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 78LL, true);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 19LL, false);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 47LL, false);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 31LL, false);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 29LL, false);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, -98LL, false);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, -37LL, false);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, -38LL, false);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 28LL, true);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 18LL, true);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 23LL, false);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, -92LL, false);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, -2LL, false);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 57LL, false);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, -99LL, false);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 58LL, false);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 56LL, false);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, -1LL, false);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 92LL, true);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 1LL, false);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, -80LL, false);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 34LL, false);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, -75LL, false);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, -100LL, false);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, -95LL, false);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 16LL, false);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, -94LL, false);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, 17LL, false);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 59LL, false);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, -7LL, false);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 93LL, false);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, -82LL, false);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, -15LL, false);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, -81LL, false);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, -96LL, false);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, -74LL, false);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, 2LL, false);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, 3LL, false);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, 7LL, false);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, 97LL, false);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, 42LL, true);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, -101LL, false);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, 43LL, false);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, 44LL, true);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, 45LL, true);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, -56LL, false);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, 60LL, false);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, -55LL, false);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, 46LL, false);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, 62LL, false);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, 55LL, false);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, 61LL, false);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, 41LL, false);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, 40LL, false);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, -57LL, false);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, 63LL, true);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, -102LL, false);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, 52LL, true);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, -72LL, false);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, -97LL, false);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, 94LL, false);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, 12LL, true);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, 89LL, false);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, 53LL, false);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, 0LL, false);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, 64LL, false);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, -58LL, false);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, 65LL, false);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, -71LL, false);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, 95LL, false);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, 35LL, false);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, -70LL, false);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(91, 96LL, false);
    printf("ok 91 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, -59LL, false);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, 15LL, false);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, -33LL, false);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    puts("OK");
    return 0;
}
