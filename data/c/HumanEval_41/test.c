#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <inttypes.h>

static void test_check(int c, int64_t n, int64_t expected)
{
    int64_t result = car_race_collision(n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 2LL, 4LL);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 3LL, 9LL);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 4LL, 16LL);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 8LL, 64LL);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 10LL, 100LL);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 5LL, 25LL);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 6LL, 36LL);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 12LL, 144LL);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 15LL, 225LL);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 20LL, 400LL);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 1LL, 1LL);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 25LL, 625LL);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 7LL, 49LL);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 100LL, 10000LL);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 500LL, 250000LL);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 24LL, 576LL);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 101LL, 10201LL);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 14LL, 196LL);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 99LL, 9801LL);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 23LL, 529LL);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 19LL, 361LL);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 47LL, 2209LL);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 48LL, 2304LL);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 46LL, 2116LL);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 26LL, 676LL);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 499LL, 249001LL);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 27LL, 729LL);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 98LL, 9604LL);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 28LL, 784LL);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 18LL, 324LL);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, 45LL, 2025LL);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, 498LL, 248004LL);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 13LL, 169LL);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 102LL, 10404LL);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 11LL, 121LL);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 17LL, 289LL);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, 501LL, 251001LL);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 68LL, 4624LL);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 21LL, 441LL);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 30LL, 900LL);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 10000LL, 100000000LL);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, 987654LL, 975460423716LL);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, 1000LL, 1000000LL);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, 1002LL, 1004004LL);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 97LL, 9409LL);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, 9999LL, 99980001LL);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, 987653LL, 975458448409LL);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 22LL, 484LL);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, 29LL, 841LL);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 10001LL, 100020001LL);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, 16LL, 256LL);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, 31LL, 961LL);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, 9998LL, 99960004LL);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, 89LL, 7921LL);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, 44LL, 1936LL);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, 9997LL, 99940009LL);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, 1003LL, 1006009LL);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, 83LL, 6889LL);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, 43LL, 1849LL);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, 84LL, 7056LL);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, 100000LL, 10000000000LL);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, 1000000000LL, 1000000000000000000LL);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, 59LL, 3481LL);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, 58LL, 3364LL);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, 999LL, 998001LL);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, 987652LL, 975456473104LL);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, 998LL, 996004LL);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, 57LL, 3249LL);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, 997LL, 994009LL);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, 996LL, 992016LL);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, 56LL, 3136LL);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, 9LL, 81LL);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, 55LL, 3025LL);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, 92LL, 8464LL);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, 50LL, 2500LL);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, 42LL, 1764LL);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, 54LL, 2916LL);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, 53LL, 2809LL);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, 87LL, 7569LL);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    puts("OK");
    return 0;
}
