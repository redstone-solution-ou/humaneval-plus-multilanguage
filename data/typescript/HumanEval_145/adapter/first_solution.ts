function signedDigitSum(n: number): number {
  const digits = Array.from(String(Math.abs(n)), Number);
  const sum = digits.reduce((total, digit) => total + digit, 0);
  // The first digit of a negative number counts as negative.
  return n < 0 ? sum - 2 * (digits[0] ?? 0) : sum;
}

/**
 * Returns a new array with the given integers sorted in ascending order
 * according to the sum of their digits.
 *
 * For a negative number, the first digit carries the minus sign: the digits
 * of -12 are -1 and 2, so their sum is 1.
 *
 * If several items have the same sum of digits, they keep the order of their
 * indices in the original array. The input array is not modified.
 *
 * @example
 * orderByPoints([1, 11, -1, -11, -12]); // => [-1, -11, 1, -12, 11]
 * orderByPoints([]); // => []
 */
export function orderByPoints(nums: readonly number[]): number[] {
  // Array.prototype.sort is stable, so ties keep their original order.
  return [...nums].sort((a, b) => signedDigitSum(a) - signedDigitSum(b));
}
