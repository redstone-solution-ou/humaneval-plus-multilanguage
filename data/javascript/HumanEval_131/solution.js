/**
 * Returns the product of the odd digits of a positive integer.
 * Returns 0n if all digits are even.
 *
 * Both the argument and the result are BigInts, since they can exceed
 * Number.MAX_SAFE_INTEGER.
 *
 * @example
 * digits(1n);   // 1n
 * digits(4n);   // 0n
 * digits(235n); // 15n
 *
 * @param {bigint} n - A positive integer.
 * @returns {bigint} The product of the odd decimal digits of n, or 0n if there are none.
 */
export function digits(n) {
  let product = 1n;
  let hasOdd = false;
  for (const char of n.toString()) {
    const digit = BigInt(char);
    if (digit % 2n === 1n) {
      product *= digit;
      hasOdd = true;
    }
  }
  return hasOdd ? product : 0n;
}
