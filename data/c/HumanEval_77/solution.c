#include <stdbool.h>
#include <stdint.h>

/*
 * Returns true if the integer a is the cube of some integer, and false
 * otherwise. The integer a may be negative, and any int64_t value is valid.
 *
 * Examples:
 *   is_cube(1)   => true
 *   is_cube(2)   => false
 *   is_cube(-1)  => true
 *   is_cube(64)  => true
 *   is_cube(0)   => true
 *   is_cube(180) => false
 */
bool is_cube(int64_t a)
{
    /* The magnitude is computed in unsigned arithmetic, so INT64_MIN is safe. */
    uint64_t n = a < 0 ? 0 - (uint64_t)a : (uint64_t)a;

    /* n <= 2^63, so its cube root is at most 2^21. */
    uint64_t lo = 0;
    uint64_t hi = UINT64_C(1) << 21;

    while (lo <= hi) {
        uint64_t mid = lo + (hi - lo) / 2;
        uint64_t cube = mid * mid * mid;

        if (cube == n) {
            return true;
        }
        if (cube < n) {
            lo = mid + 1;
        } else {
            hi = mid - 1; /* cube > n >= 0, so mid >= 1 */
        }
    }
    return false;
}
