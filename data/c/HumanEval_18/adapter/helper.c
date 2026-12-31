static void test_check(int c, const char *string, const char *substring, int64_t expected)
{
    int64_t result = how_many_times(string, substring);
    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
