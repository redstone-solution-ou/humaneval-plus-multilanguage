#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/*
 * We have an array `arr` of `n` integers arr[0], arr[1], ..., arr[n - 1].
 * The numbers in the array are randomly ordered. Your task is to determine
 * whether it is possible to get an array sorted in non-decreasing order by
 * performing the following operation on the given array:
 *     You are allowed to perform the right shift operation any number of
 *     times.
 *
 * One right shift operation means shifting all elements of the array by one
 * position in the right direction. The last element of the array is moved to
 * the starting position in the array, i.e. index 0.
 *
 * Return true if it is possible to obtain the sorted array by performing the
 * above operation, and false otherwise.
 * If the given array is empty (n == 0), return true.
 *
 * The array is not modified.
 *
 * Note: The given array is guaranteed to have unique elements.
 *
 * Examples:
 *
 *   move_one_ball((int64_t[]){3, 4, 5, 1, 2}, 5) => true
 *   Explanation: By performing 2 right shift operations, non-decreasing order
 *                can be achieved for the given array.
 *
 *   move_one_ball((int64_t[]){3, 5, 4, 1, 2}, 5) => false
 *   Explanation: It is not possible to get non-decreasing order for the given
 *                array by performing any number of right shift operations.
 */
bool move_one_ball(const int64_t *arr, size_t n)
{
    (void)arr;
    (void)n;
    return false;
}
