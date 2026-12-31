function isPrime(n) {
  if (n < 2) return false;
  if (n < 4) return true;
  if (n % 2 === 0) return false;
  for (let d = 3; d * d <= n; d += 2) {
    if (n % d === 0) return false;
  }
  return true;
}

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
  const [start1, end1] = interval1;
  const [start2, end2] = interval2;
  const length = Math.min(end1, end2) - Math.max(start1, start2);
  return isPrime(length) ? "YES" : "NO";
}
