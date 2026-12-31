/** A closed interval `[start, end]` with integer bounds, where `start <= end`. */
export type Interval = readonly [start: number, end: number];

/**
 * You are given two intervals, where each interval is a pair of integers.
 * For example, `interval = [start, end] = [1, 2]`.
 *
 * The given intervals are closed, which means that the interval `[start, end]`
 * includes both `start` and `end`. For each given interval, it is assumed that
 * its start is less than or equal to its end.
 *
 * Your task is to determine whether the length of the intersection of these two
 * intervals is a prime number. For example, the intersection of the intervals
 * `[1, 3]` and `[2, 4]` is `[2, 3]`, whose length is 1, which is not a prime
 * number.
 *
 * @param interval1 - The first interval.
 * @param interval2 - The second interval.
 * @returns `"YES"` if the length of the intersection is a prime number, and
 * `"NO"` otherwise. If the two intervals don't intersect, returns `"NO"`.
 *
 * @example
 * intersection([1, 2], [2, 3]); // "NO"
 * intersection([-1, 1], [0, 4]); // "NO"
 * intersection([-3, -1], [-5, 5]); // "YES"
 */
export function intersection(interval1: Interval, interval2: Interval): "YES" | "NO" {
  throw new Error("not implemented");
}
