static void test_check(int c, int64_t a, int64_t b, int64_t expected)
{
    int64_t result = multiply(a, b);
    if (result != expected) {
        fprintf(stderr, "case %d: multiply(%lld, %lld) returned %lld, expected %lld\n",
                c, (long long)a, (long long)b, (long long)result, (long long)expected);
        exit(1);
    }
}
