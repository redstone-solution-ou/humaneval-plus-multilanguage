static void test_check(int c, const char *num, int64_t expected)
{
    int64_t result = hex_key(num);
    if (result != expected) {
        fprintf(stderr, "case %d: hex_key(\"%s\") returned %lld, expected %lld\n",
                c, num, (long long)result, (long long)expected);
        exit(1);
    }
}
