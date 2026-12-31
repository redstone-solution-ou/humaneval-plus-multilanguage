/**
 * Counts the even and the odd decimal digits of an integer.
 *
 * The sign of the integer is ignored.
 *
 * @param num - The integer whose digits are counted.
 * @returns A tuple with the number of even digits and the number of odd digits, in this order.
 *
 * @example
 * evenOddCount(-12n); // [1, 1]
 * evenOddCount(123n); // [1, 2]
 */
export function evenOddCount(num: bigint): [number, number] {
  const digits = (num < 0n ? -num : num).toString();
  let even = 0;
  let odd = 0;
  for (const digit of digits) {
    if (Number(digit) % 2 === 0) {
      even++;
    } else {
      odd++;
    }
  }
  return [even, odd];
}
