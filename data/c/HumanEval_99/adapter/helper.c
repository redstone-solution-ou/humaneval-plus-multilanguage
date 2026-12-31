static void test_check(int c, const char *value, int64_t expected)
{
    int64_t result = closest_integer(value);
    if (result != expected) {
        fprintf(stderr, "case %d: closest_integer(\"%s\") returned %lld, expected %lld\n",
                c, value, (long long)result, (long long)expected);
        exit(1);
    }
}
