static void test_check(int c, int64_t x, int64_t y, int64_t expected)
{
    int64_t result = add(x, y);
    if (result != expected) {
        fprintf(stderr, "case %d: add(%lld, %lld) returned %lld, expected %lld\n",
                c, (long long)x, (long long)y,
                (long long)result, (long long)expected);
        exit(1);
    }
}
