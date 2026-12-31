#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_check(int c, int64_t n, bool expected)
{
    bool result = is_equal_to_sum_even(n);
    if (result != expected) {
        fprintf(stderr, "case %d: is_equal_to_sum_even(%lld) returned %s, expected %s\n",
                c, (long long)n, result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 4LL, false);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 6LL, false);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 8LL, true);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 10LL, true);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 11LL, false);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 12LL, true);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 13LL, false);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 16LL, true);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 20LL, true);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 22LL, true);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 24LL, true);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 30LL, true);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 36LL, true);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 40LL, true);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 42LL, true);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 48LL, true);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 50LL, true);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 28LL, true);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 41LL, false);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 21LL, false);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 39LL, false);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 23LL, false);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 25LL, false);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 35LL, false);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 19LL, false);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 49LL, false);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 51LL, false);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 52LL, true);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 47LL, false);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 37LL, false);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, 34LL, true);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, -79LL, false);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 29LL, false);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 53LL, false);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 57LL, false);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 56LL, true);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, -2LL, false);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 0LL, false);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 2LL, false);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 5LL, false);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 9LL, false);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, 15LL, false);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, 27LL, false);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, 100LL, true);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 105LL, false);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, -3LL, false);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, 76LL, true);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 101LL, false);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, 98LL, true);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 3LL, false);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, 97LL, false);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, 7LL, false);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, 1LL, false);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, 99LL, false);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, -50LL, false);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, 102LL, true);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, -71LL, false);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, -1LL, false);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, -72LL, false);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, -27LL, false);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, 104LL, true);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, 96LL, true);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, -26LL, false);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, -39LL, false);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, -55LL, false);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, -29LL, false);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, -66LL, false);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, 14LL, true);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, -42LL, false);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, 77LL, false);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, -38LL, false);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, -30LL, false);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, -25LL, false);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, -34LL, false);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, 78LL, true);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, 103LL, false);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, -65LL, false);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, -49LL, false);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, -18LL, false);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, -7LL, false);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, 75LL, false);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, -37LL, false);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, -73LL, false);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, -51LL, false);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, 106LL, true);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, 64LL, true);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, -52LL, false);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, -8LL, false);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, -6LL, false);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, -10LL, false);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, 107LL, false);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(91, 26LL, true);
    printf("ok 91 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, 18LL, true);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, 108LL, true);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, 109LL, false);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(95, 17LL, false);
    printf("ok 95 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(96, 110LL, true);
    printf("ok 96 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, 31LL, false);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(98, -98LL, false);
    printf("ok 98 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(99, -87LL, false);
    printf("ok 99 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0002(void) {
    test_check(100, -5LL, false);
    printf("ok 100 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(101, -40LL, false);
    printf("ok 101 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(102, -88LL, false);
    printf("ok 102 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(103, -4LL, false);
    printf("ok 103 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(104, 55LL, false);
    printf("ok 104 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(105, -86LL, false);
    printf("ok 105 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(106, 32LL, true);
    printf("ok 106 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(107, 54LL, true);
    printf("ok 107 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(108, -68LL, false);
    printf("ok 108 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(109, -90LL, false);
    printf("ok 109 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(110, -91LL, false);
    printf("ok 110 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(111, -78LL, false);
    printf("ok 111 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(112, -80LL, false);
    printf("ok 112 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    puts("OK");
    return 0;
}
