static void test_check(int c, const char *string, int64_t expected)
{
    int64_t result = count_distinct_characters(string);
    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
