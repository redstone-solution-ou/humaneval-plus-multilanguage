#include <stdint.h>

/* A closed interval of integers: it includes both start and end. */
typedef struct {
    int64_t start;
    int64_t end;
} interval_t;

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
    (void)interval1;
    (void)interval2;
    return "";
}
