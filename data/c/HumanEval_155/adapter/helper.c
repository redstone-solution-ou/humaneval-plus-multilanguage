static void test_check(int c, int64_t num, int64_t expected_even, int64_t expected_odd)
{
    even_odd_count_t result = even_odd_count(num);
    if (result.even != expected_even || result.odd != expected_odd) {
        fprintf(stderr, "case %d: got (%lld, %lld), expected (%lld, %lld)\n", c,
                (long long)result.even, (long long)result.odd,
                (long long)expected_even, (long long)expected_odd);
        exit(1);
    }
}
