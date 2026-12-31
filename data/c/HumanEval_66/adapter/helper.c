static void test_check(int c, const char *s, int64_t expected)
{
    int64_t result = digit_sum(s);

    if (result != expected) {
        fprintf(stderr, "case %d: result %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
