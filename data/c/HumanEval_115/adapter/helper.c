static void test_check(int c, const int64_t *const *grid, size_t rows, size_t cols, int64_t capacity, int64_t expected)
{
    int64_t result = max_fill(grid, rows, cols, capacity);
    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n", c, (long long)result, (long long)expected);
        exit(1);
    }
}
