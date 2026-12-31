static void test_check(int c, const int64_t *nums, size_t nums_len, int64_t expected)
{
    int64_t result = min_subarray_sum(nums, nums_len);
    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
