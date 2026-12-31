static void test_check(int c, const double *arr, size_t n, int64_t expected)
{
    int64_t result = can_arrange(arr, n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
