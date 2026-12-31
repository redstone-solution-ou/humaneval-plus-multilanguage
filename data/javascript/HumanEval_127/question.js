/**
 * Determines whether the length of the intersection of two intervals is a
 * prime number.
 *
 * Each interval is a pair of integers `[start, end]`, for example `[1, 2]`.
 * The intervals are closed, which means that the interval `[start, end]`
 * includes both `start` and `end`. For each given interval, it is assumed that
 * its start is less than or equal to its end.
 *
 * The length of an interval is `end - start`. For example, the intersection of
 * the intervals `[1, 3]` and `[2, 4]` is `[2, 3]`. Its length is 1, which is
 * not a prime number.
 *
 * If the length of the intersection is a prime number, return "YES",
 * otherwise return "NO". If the two intervals don't intersect, return "NO".
 *
 * @example
 * intersection([1, 2], [2, 3]); // "NO"
 * intersection([-1, 1], [0, 4]); // "NO"
 * intersection([-3, -1], [-5, 5]); // "YES"
 *
 * @param {[number, number]} interval1 - The first interval, `[start, end]`.
 * @param {[number, number]} interval2 - The second interval, `[start, end]`.
 * @returns {"YES" | "NO"} "YES" if the length of the intersection is prime, "NO" otherwise.
 */
export function intersection(interval1, interval2) {
  throw new Error("not implemented");
}
