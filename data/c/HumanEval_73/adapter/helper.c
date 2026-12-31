static void test_check(int c, const int64_t *arr, size_t n, int64_t expected)
{
    int64_t result = smallest_change(arr, n);

    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
