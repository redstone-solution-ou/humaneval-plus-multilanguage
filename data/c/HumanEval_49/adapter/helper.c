static void test_check(int c, int64_t n, int64_t p, int64_t expected)
{
    int64_t result = modp(n, p);
    if (result != expected) {
        fprintf(stderr, "case %d: modp(%lld, %lld) returned %lld, expected %lld\n",
                c, (long long)n, (long long)p, (long long)result, (long long)expected);
        exit(1);
    }
}
