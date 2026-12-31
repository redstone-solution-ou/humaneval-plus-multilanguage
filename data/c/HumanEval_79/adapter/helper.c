/* C has no 128-bit literals, so the argument is given as decimal text. */
static __int128 test_parse_int128(const char *text)
{
    bool negative = (*text == '-');
    if (negative) {
        text++;
    }
    unsigned __int128 value = 0;
    for (; *text != '\0'; text++) {
        value = value * 10 + (unsigned)(*text - '0');
    }
    return (__int128)(negative ? -value : value);
}

static void test_check(int c, const char *decimal, const char *expected)
{
    char *result = decimal_to_binary(test_parse_int128(decimal));
    if (result == NULL) {
        fprintf(stderr, "case %d: decimal_to_binary(%s) returned NULL, expected \"%s\"\n",
                c, decimal, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: decimal_to_binary(%s) returned \"%s\", expected \"%s\"\n",
                c, decimal, result, expected);
        exit(1);
    }
    free(result);
}
