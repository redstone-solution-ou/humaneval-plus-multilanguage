/** Returns the sum of the signed digits of an integer. */
function signedDigitSum(value: bigint): number {
  const negative = value < 0n;
  const digits = (negative ? -value : value).toString();
  let sum = 0;
  for (let i = 0; i < digits.length; i++) {
    const digit = Number(digits.charAt(i));
    sum += negative && i === 0 ? -digit : digit;
  }
  return sum;
}

/**
 * Returns the number of elements of an array of integers whose sum of digits
 * is greater than 0.
 *
 * If a number is negative, then its first signed digit is negative:
 * for example, -123n has the signed digits -1, 2, and 3.
 *
 * The integers can be arbitrarily large, so they are given as `bigint` values.
 *
 * @example
 * countNums([]); // 0
 * countNums([-1n, 11n, -11n]); // 1
 * countNums([1n, 1n, 2n]); // 3
 */
export function countNums(arr: readonly bigint[]): number {
  return arr.filter((value) => signedDigitSum(value) > 0).length;
}
