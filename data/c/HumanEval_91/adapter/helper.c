static void test_check(int c, const char *s, int64_t expected)
{
    int64_t result = is_bored(s);
    if (result != expected) {
        fprintf(stderr, "case %d: is_bored returned %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
