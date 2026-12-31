/**
 * Returns the sum of the signed digits of an integer.
 *
 * @param {bigint} n
 * @returns {number}
 */
function signedDigitSum(n) {
  const negative = n < 0n;
  const digits = Array.from((negative ? -n : n).toString(), Number);
  if (negative) {
    digits[0] = -digits[0];
  }
  return digits.reduce((sum, digit) => sum + digit, 0);
}

/**
 * Returns the number of elements of an array of integers whose sum of digits
 * is greater than 0.
 *
 * If a number is negative, then its first signed digit is negative:
 * for example, -123n has the signed digits -1, 2 and 3.
 *
 * The integers are BigInts of any size. The count is a number.
 *
 * @example
 * countNums([]); // 0
 * countNums([-1n, 11n, -11n]); // 1
 * countNums([1n, 1n, 2n]); // 3
 *
 * @param {bigint[]} arr - the integers to examine
 * @returns {number} the number of elements with a sum of signed digits > 0
 */
export function countNums(arr) {
  return arr.filter((n) => signedDigitSum(n) > 0).length;
}
