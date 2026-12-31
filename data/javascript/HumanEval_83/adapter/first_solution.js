/**
 * Given a positive integer n, return the count of the n-digit positive
 * integers that start or end with 1.
 *
 * The count can be far larger than Number.MAX_SAFE_INTEGER, so it is
 * returned as a BigInt.
 *
 * @param {number} n - a positive integer, the number of digits
 * @returns {bigint} the count of the n-digit integers that start or end with 1
 */
export function startsOneEnds(n) {
  if (n === 1) {
    return 1n;
  }
  // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
  return 18n * 10n ** BigInt(n - 2);
}
