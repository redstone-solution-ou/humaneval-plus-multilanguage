static void test_check(int c, const char *s, int64_t expected)
{
    int64_t result = count_upper(s);
    if (result != expected) {
        fprintf(stderr, "case %d: count_upper(\"%s\") returned %lld, expected %lld\n",
                c, s, (long long)result, (long long)expected);
        exit(1);
    }
}
