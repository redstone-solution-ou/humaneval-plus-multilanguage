/**
 * Returns the product of the odd digits of a positive integer.
 *
 * Returns `0n` if all the digits are even.
 *
 * @example
 * digits(1n); // 1n
 * digits(4n); // 0n
 * digits(235n); // 15n
 *
 * @param n - A positive integer.
 * @returns The product of the odd decimal digits of `n`, or `0n` if there are none.
 */
export function digits(n: bigint): bigint {
  let product = 1n;
  let hasOddDigit = false;
  for (const char of n.toString()) {
    const digit = BigInt(char);
    if (digit % 2n === 1n) {
      product *= digit;
      hasOddDigit = true;
    }
  }
  return hasOddDigit ? product : 0n;
}
