#include <stdbool.h>
#include <stddef.h>

/*
 * Return true if the object q will fly, and false otherwise.
 *
 * The object q, an array of q_len elements, will fly if it is balanced (the
 * array is a palindrome) and the sum of its elements is less than or equal to
 * the maximum possible weight w.
 *
 * The array q is not modified. When q_len is 0, the array is balanced and its
 * sum is 0.
 *
 * Examples:
 *   will_it_fly((double[]){1, 2}, 2, 5) => false
 *     1+2 is less than the maximum possible weight, but it's unbalanced.
 *
 *   will_it_fly((double[]){3, 2, 3}, 3, 1) => false
 *     it's balanced, but 3+2+3 is more than the maximum possible weight.
 *
 *   will_it_fly((double[]){3, 2, 3}, 3, 9) => true
 *     3+2+3 is less than the maximum possible weight, and it's balanced.
 *
 *   will_it_fly((double[]){3}, 1, 5) => true
 *     3 is less than the maximum possible weight, and it's balanced.
 */
bool will_it_fly(const double *q, size_t q_len, double w)
{
    for (size_t i = 0; i < q_len / 2; i++) {
        if (q[i] != q[q_len - 1 - i]) {
            return false;
        }
    }

    double sum = 0.0;
    for (size_t i = 0; i < q_len; i++) {
        sum += q[i];
    }
    return sum <= w;
}
