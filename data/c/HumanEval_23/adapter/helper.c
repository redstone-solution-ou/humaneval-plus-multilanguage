static void test_check(int c, const char *string, int64_t expected)
{
    int64_t result = string_length(string);
    if (result != expected) {
        fprintf(stderr, "case %d: result %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
