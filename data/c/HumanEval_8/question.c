#include <stddef.h>
#include <stdint.h>

/* The sum and the product of a list of integers. */
typedef struct {
    int64_t sum;
    int64_t product;
} sum_product_result;

/**
 * Return the sum and the product of all the integers in an array.
 *
 * The empty sum is 0 and the empty product is 1.
 *
 * numbers: the integers to combine; it is not modified.
 * count:   the number of integers in `numbers`, possibly 0.
 *
 * The final sum and the final product always fit in an int64_t.
 *
 * Examples:
 *   sum_product(NULL, 0)
 *     returns { .sum = 0, .product = 1 }
 *   sum_product((int64_t[]){1, 2, 3, 4}, 4)
 *     returns { .sum = 10, .product = 24 }
 */
sum_product_result sum_product(const int64_t *numbers, size_t count)
{
    (void)numbers;
    (void)count;
    return (sum_product_result){0, 0};
}
