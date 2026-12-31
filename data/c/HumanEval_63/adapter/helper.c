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
