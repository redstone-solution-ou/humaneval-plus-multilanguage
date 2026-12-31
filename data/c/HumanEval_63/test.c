#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Writes the decimal form of value at the end of buf and returns its start. */
static const char *test_format_int128(__int128 value, char *buf, size_t size)
{
    unsigned __int128 u = (unsigned __int128)value;
    if (value < 0) {
        u = -u;
    }
    char *p = buf + size - 1;
    *p = '\0';
    do {
        *--p = (char)('0' + (int)(u % 10));
        u /= 10;
    } while (u != 0);
    if (value < 0) {
        *--p = '-';
    }
    return p;
}

/* expected is the decimal form of the 128-bit expected value. */
static void test_check(int c, int64_t n, const char *expected)
{
    char buf[64];
    const char *result = test_format_int128(fibfib(n), buf, sizeof buf);
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: fibfib(%lld) returned %s, expected %s\n",
                c, (long long)n, result, expected);
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 2LL, "1");
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 1LL, "0");
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 5LL, "4");
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 8LL, "24");
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 10LL, "81");
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 12LL, "274");
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 14LL, "927");
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 20LL, "35890");
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 0LL, "0");
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 15LL, "1705");
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 23LL, "223317");
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 21LL, "66012");
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 25LL, "755476");
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 13LL, "504");
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 19LL, "19513");
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 57LL, "222332455004452");
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 22LL, "121415");
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, 24LL, "410744");
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, 56LL, "120879712950776");
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, 18LL, "10609");
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, 0LL, "0");
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 1LL, "0");
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 58LL, "408933139743937");
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 11LL, "149");
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, 26LL, "1389537");
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, 60LL, "1383410902447554");
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, 4LL, "2");
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, 59LL, "752145307699165");
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 16LL, "3136");
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, 27LL, "2555757");
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, 28LL, "4700770");
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, 3LL, "1");
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 17LL, "5768");
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 61LL, "2544489349890656");
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, 62LL, "4680045560037375");
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, 29LL, "8646064");
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, 30LL, "15902591");
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, 31LL, "29249425");
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, 32LL, "53798080");
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, 48LL, "922906855808");
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, 47LL, "501774317241");
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, 46LL, "272809183135");
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, 55LL, "65720971788709");
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, 49LL, "1697490356184");
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, 50LL, "3122171529233");
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, 51LL, "5742568741225");
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, 52LL, "10562230626642");
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, 53LL, "19426970897100");
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, 54LL, "35731770264967");
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, 33LL, "98950096");
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, 73LL, "3814116544533214284");
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, 34LL, "181997601");
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, 63LL, "8607945812375585");
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, 45LL, "148323355432");
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, 72LL, "2073693258389777176");
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, 98LL, "15762679542071167858843489");
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, 100LL, "53324762928098149064722658");
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, 97LL, "8569995677610263592944752");
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, 71LL, "1127444240280152749");
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, 43LL, "43844049029");
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, 9LL, "44");
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, 35LL, "334745777");
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, 44LL, "80641778674");
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, 99LL, "28992087708416717612934417");
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, 102LL, "180396380815100901214157639");
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    puts("OK");
    return 0;
}
