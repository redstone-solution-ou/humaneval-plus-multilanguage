/**
 * Given a positive integer `n`, returns the count of the `n`-digit positive
 * integers that start or end with 1.
 *
 * The count is a `bigint`, because it exceeds the safe integer range of
 * `number` for large values of `n`.
 *
 * @param n - The number of digits, a positive integer.
 * @returns The count of the `n`-digit positive integers that start or end with 1.
 */
export function startsOneEnds(n: number): bigint {
  if (n === 1) {
    return 1n;
  }
  // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
  return 18n * 10n ** BigInt(n - 2);
}
