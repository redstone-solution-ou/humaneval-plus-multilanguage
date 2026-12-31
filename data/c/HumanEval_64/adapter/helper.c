static void test_check(int c, const char *s, int64_t expected)
{
    int64_t result = vowels_count(s);
    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
