#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

struct entry {
    int64_t value;
    int points;
    size_t index;
};

/* Sum of the digits; the leading digit of a negative number is negative. */
static int digit_points(int64_t n)
{
    uint64_t mag = n < 0 ? 0 - (uint64_t)n : (uint64_t)n;
    int sum = 0;

    while (mag >= 10) {
        sum += (int)(mag % 10);
        mag /= 10;
    }
    return n < 0 ? sum - (int)mag : sum + (int)mag;
}

static int compare_entries(const void *a, const void *b)
{
    const struct entry *x = a;
    const struct entry *y = b;

    if (x->points != y->points)
        return x->points < y->points ? -1 : 1;
    return (x->index > y->index) - (x->index < y->index);
}

/*
 * Write a function which sorts the given array of integers
 * in ascending order according to the sum of their digits.
 * Note: if there are several items with similar sum of their digits,
 * order them based on their index in the original array.
 *
 * nums holds nums_len integers and must not be modified.
 * Returns a newly allocated array with the sorted integers and stores its
 * length in *out_len. The caller must free() the returned array.
 * If the result is empty, *out_len is 0 and the returned pointer may be NULL.
 *
 * For example:
 *   order_by_points((int64_t[]){1, 11, -1, -11, -12}, 5, &out_len)
 *     returns {-1, -11, 1, -12, 11}, with out_len == 5
 *   order_by_points(NULL, 0, &out_len)
 *     returns an empty array, with out_len == 0
 */
int64_t *order_by_points(const int64_t *nums, size_t nums_len, size_t *out_len)
{
    *out_len = 0;
    if (nums_len == 0)
        return NULL;

    struct entry *entries = malloc(nums_len * sizeof *entries);
    int64_t *result = malloc(nums_len * sizeof *result);
    if (entries == NULL || result == NULL) {
        free(entries);
        free(result);
        return NULL;
    }

    for (size_t i = 0; i < nums_len; i++) {
        entries[i].value = nums[i];
        entries[i].points = digit_points(nums[i]);
        entries[i].index = i;
    }
    qsort(entries, nums_len, sizeof *entries, compare_entries);
    for (size_t i = 0; i < nums_len; i++)
        result[i] = entries[i].value;

    free(entries);
    *out_len = nums_len;
    return result;
}
