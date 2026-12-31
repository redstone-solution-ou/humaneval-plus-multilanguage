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
    int64_t result = fib(n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 10LL, 55LL);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 1LL, 1LL);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 8LL, 21LL);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 11LL, 89LL);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 12LL, 144LL);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 0LL, 0LL);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 0LL, 0LL);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 1LL, 1LL);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 16LL, 987LL);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 2LL, 1LL);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 17LL, 1597LL);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 15LL, 610LL);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 14LL, 377LL);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 63LL, 6557470319842LL);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 64LL, 10610209857723LL);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 13LL, 233LL);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 3LL, 2LL);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 71LL, 308061521170129LL);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 72LL, 498454011879264LL);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 70LL, 190392490709135LL);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 35LL, 9227465LL);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 62LL, 4052739537881LL);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 69LL, 117669030460994LL);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 36LL, 14930352LL);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 34LL, 5702887LL);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 61LL, 2504730781961LL);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 67LL, 44945570212853LL);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 4LL, 3LL);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 5LL, 5LL);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 66LL, 27777890035288LL);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, 65LL, 17167680177565LL);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, 74LL, 1304969544928657LL);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 73LL, 806515533049393LL);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 75LL, 2111485077978050LL);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 44LL, 701408733LL);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 28LL, 317811LL);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, 18LL, 2584LL);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 6LL, 8LL);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 45LL, 1134903170LL);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 68LL, 72723460248141LL);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 29LL, 514229LL);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, 7LL, 13LL);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, 27LL, 196418LL);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, 86LL, 420196140727489673LL);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 60LL, 1548008755920LL);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    puts("OK");
    return 0;
}
