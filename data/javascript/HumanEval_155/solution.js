/**
 * Given an integer, returns an array that holds the number of even digits
 * and the number of odd digits, in that order.
 *
 * The integer is a BigInt, so it can have any number of digits.
 *
 * @example
 * evenOddCount(-12n); // [1, 1]
 * evenOddCount(123n); // [1, 2]
 *
 * @param {bigint} num - The integer whose digits are counted.
 * @returns {[number, number]} The pair [evenCount, oddCount].
 */
export function evenOddCount(num) {
  const digits = (num < 0n ? -num : num).toString();
  let even = 0;
  let odd = 0;
  for (const digit of digits) {
    if (Number(digit) % 2 === 0) {
      even += 1;
    } else {
      odd += 1;
    }
  }
  return [even, odd];
}
