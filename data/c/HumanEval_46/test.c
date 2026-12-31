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
    int64_t result = fib4(n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 5LL, 4LL);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 8LL, 28LL);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 10LL, 104LL);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 12LL, 386LL);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 1LL, 0LL);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 2LL, 2LL);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 3LL, 0LL);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 4LL, 2LL);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 6LL, 8LL);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 7LL, 14LL);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 9LL, 54LL);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 11LL, 200LL);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 15LL, 2764LL);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 20LL, 73552LL);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 19LL, 38158LL);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 21LL, 141776LL);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 16LL, 5328LL);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 17LL, 10270LL);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 14LL, 1434LL);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 18LL, 19796LL);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 22LL, 273282LL);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 0LL, 0LL);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 13LL, 744LL);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 23LL, 526768LL);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 24LL, 1015378LL);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 41LL, 71083647136LL);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 25LL, 1957204LL);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 26LL, 3772632LL);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 27LL, 7271982LL);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 40LL, 36877489824LL);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 39LL, 19131675294LL);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 28LL, 14017196LL);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 29LL, 27019014LL);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 30LL, 52080824LL);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 31LL, 100389016LL);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, 32LL, 193506050LL);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 33LL, 372994904LL);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(50, 34LL, 718970794LL);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, 42LL, 137018135298LL);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, 43LL, 264110947552LL);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, 38LL, 9925323044LL);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, 37LL, 5149158974LL);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, 44LL, 509090219810LL);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, 35LL, 1385860764LL);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, 45LL, 981302949796LL);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, 36LL, 2671332512LL);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, 50LL, 26112283777288LL);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, 46LL, 1891522252456LL);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, 49LL, 13546793363542LL);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, 51LL, 50333045302120LL);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(78, 47LL, 3646026369614LL);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, 52LL, 97020064234626LL);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, 48LL, 7027941791676LL);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, 53LL, 187012186677576LL);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, 54LL, 360477579991610LL);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, 68LL, 3523669487722032972LL);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, 67LL, 1828044717908083822LL);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, 55LL, 694842876205932LL);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(113, 61LL, 35639919326849136LL);
    printf("ok 113 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(114, 62LL, 68698153303713410LL);
    printf("ok 114 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(115, 63LL, 132419948094134672LL);
    printf("ok 115 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(116, 64LL, 255247656741676658LL);
    printf("ok 116 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(122, 66LL, 948371435605898616LL);
    printf("ok 122 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(123, 65LL, 492005677466373876LL);
    printf("ok 123 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    puts("OK");
    return 0;
}
