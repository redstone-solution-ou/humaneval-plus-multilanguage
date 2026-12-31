static void test_check(int c, const int64_t *numbers, size_t count,
                       int64_t expected_sum, int64_t expected_product)
{
    sum_product_result result = sum_product(numbers, count);

    if (result.sum != expected_sum || result.product != expected_product) {
        fprintf(stderr, "case %d: got (%lld, %lld), expected (%lld, %lld)\n", c,
                (long long)result.sum, (long long)result.product,
                (long long)expected_sum, (long long)expected_product);
        exit(1);
    }
}
