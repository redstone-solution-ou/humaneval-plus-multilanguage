static void test_check(int c, int64_t n, int64_t expected)
{
    int64_t result = prime_fib(n);
    if (result != expected) {
        fprintf(stderr, "case %d: prime_fib(%lld) returned %lld, expected %lld\n",
                c, (long long)n, (long long)result, (long long)expected);
        exit(1);
    }
}
