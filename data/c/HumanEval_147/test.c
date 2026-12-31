#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_check(int c, int64_t n, int64_t expected)
{
    int64_t result = get_max_triples(n);
    if (result != expected) {
        fprintf(stderr, "case %d: get_max_triples(%lld) returned %lld, expected %lld\n",
                c, (long long)n, (long long)result, (long long)expected);
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 5LL, 1LL);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 6LL, 4LL);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 10LL, 36LL);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 100LL, 53361LL);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 1LL, 0LL);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 2LL, 0LL);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 3LL, 0LL);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 4LL, 1LL);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 7LL, 10LL);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 12LL, 60LL);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 15LL, 130LL);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 20LL, 321LL);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 25LL, 736LL);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 30LL, 1260LL);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 29LL, 1089LL);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 16LL, 175LL);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 19LL, 306LL);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 18LL, 240LL);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 17LL, 185LL);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 21LL, 399LL);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 26LL, 764LL);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 31LL, 1450LL);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 11LL, 39LL);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 22LL, 490LL);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 8LL, 11LL);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 27LL, 900LL);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 24LL, 616LL);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 32LL, 1495LL);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 28LL, 1053LL);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 33LL, 1705LL);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, 23LL, 511LL);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, 9LL, 21LL);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 14LL, 94LL);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 13LL, 88LL);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 34LL, 1936LL);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 35LL, 1991LL);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, 36LL, 2244LL);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 49LL, 6016LL);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 37LL, 2520LL);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 73LL, 20448LL);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 77LL, 23425LL);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, 50LL, 6136LL);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, 74LL, 20724LL);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, 75LL, 21900LL);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 76LL, 23125LL);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, 38LL, 2586LL);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, 78LL, 24700LL);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 48LL, 5520LL);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, 51LL, 6664LL);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 52LL, 7225LL);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, 98LL, 49136LL);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, 79LL, 26026LL);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, 53LL, 7361LL);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, 72LL, 19320LL);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, 42LL, 3640LL);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, 41LL, 3289LL);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, 99LL, 51216LL);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, 80LL, 26351LL);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, 54LL, 7956LL);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, 40LL, 3211LL);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, 68LL, 15961LL);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, 39LL, 2886LL);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, 81LL, 27729LL);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, 67LL, 15730LL);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, 69LL, 16951LL);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, 43LL, 4018LL);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, 61LL, 11800LL);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, 70LL, 17986LL);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, 65LL, 13881LL);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, 71LL, 18239LL);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, 102LL, 56100LL);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, 101LL, 53889LL);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, 82LL, 29160LL);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, 47LL, 5055LL);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, 46LL, 4950LL);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, 66LL, 14784LL);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, 45LL, 4515LL);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, 57LL, 9405LL);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, 60LL, 11020LL);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, 58LL, 10108LL);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, 59LL, 10279LL);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, 103LL, 58378LL);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, 97LL, 48640LL);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, 56LL, 8739LL);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, 104LL, 58939LL);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, 96LL, 46624LL);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, 44LL, 4109LL);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, 105LL, 61285LL);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, 83LL, 29511LL);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, 95LL, 44671LL);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, 94LL, 44206LL);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(91, 64LL, 13671LL);
    printf("ok 91 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, 84LL, 30996LL);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, 85LL, 32536LL);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, 63LL, 12810LL);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(95, 86LL, 32914LL);
    printf("ok 95 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(96, 55LL, 8586LL);
    printf("ok 96 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, 87LL, 34510LL);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(98, 62LL, 11990LL);
    printf("ok 98 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(99, 200LL, 431211LL);
    printf("ok 99 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0002(void) {
    test_check(100, 199LL, 429066LL);
    printf("ok 100 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(101, 201LL, 439989LL);
    printf("ok 101 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(102, 198LL, 420420LL);
    printf("ok 102 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(103, 202LL, 448900LL);
    printf("ok 103 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(104, 90LL, 38280LL);
    printf("ok 104 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(105, 91LL, 40050LL);
    printf("ok 105 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(106, 92LL, 40485LL);
    printf("ok 106 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(107, 203LL, 451111LL);
    printf("ok 107 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(108, 93LL, 42315LL);
    printf("ok 108 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(109, 197LL, 411905LL);
    printf("ok 109 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(110, 196LL, 409825LL);
    printf("ok 110 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(111, 195LL, 401440LL);
    printf("ok 111 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(112, 194LL, 393184LL);
    printf("ok 112 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(113, 204LL, 460156LL);
    printf("ok 113 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(114, 88LL, 36163LL);
    printf("ok 114 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    puts("OK");
    return 0;
}
