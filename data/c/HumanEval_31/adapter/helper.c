static void test_check(int c, int64_t n, bool expected)
{
    bool result = is_prime(n);
    if (result != expected) {
        fprintf(stderr, "case %d: is_prime(%lld) returned %s, expected %s\n",
                c, (long long)n,
                result ? "true" : "false",
                expected ? "true" : "false");
        exit(1);
    }
}
