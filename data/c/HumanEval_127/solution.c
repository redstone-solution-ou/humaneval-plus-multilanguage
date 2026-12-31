#include <stdbool.h>
#include <stdint.h>

/* A closed interval of integers: it includes both start and end. */
typedef struct {
    int64_t start;
    int64_t end;
} interval_t;

static bool is_prime(int64_t n)
{
    if (n < 2) {
        return false;
    }
    if (n < 4) {
        return true;
    }
    if (n % 2 == 0) {
        return false;
    }
    for (int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/*
 * You are given two closed intervals of integers. A closed interval
 * {start, end} includes both start and end. For each given interval, it is
 * assumed that its start is less than or equal to its end.
 *
 * Determine whether the length of the intersection of these two intervals is
 * a prime number. The length of an interval is end - start. For example, the
 * intersection of the intervals {1, 3} and {2, 4} is {2, 3}; its length is 1,
 * which is not a prime number.
 *
 * Return "YES" if the length of the intersection is a prime number, and "NO"
 * otherwise. If the two intervals don't intersect, return "NO".
 *
 * The result is a string literal: the caller must not modify or free it.
 *
 * Examples:
 *   intersection((interval_t){1, 2}, (interval_t){2, 3})     => "NO"
 *   intersection((interval_t){-1, 1}, (interval_t){0, 4})    => "NO"
 *   intersection((interval_t){-3, -1}, (interval_t){-5, 5})  => "YES"
 */
const char *intersection(interval_t interval1, interval_t interval2)
{
    int64_t start = interval1.start > interval2.start ? interval1.start : interval2.start;
    int64_t end = interval1.end < interval2.end ? interval1.end : interval2.end;

    if (start >= end) {
        return "NO";
    }
    return is_prime(end - start) ? "YES" : "NO";
}
