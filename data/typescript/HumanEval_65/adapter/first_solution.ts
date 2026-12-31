/**
 * Circularly shifts the digits of the non-negative integer `x` to the right
 * by `shift` positions, and returns the result as a string.
 *
 * If `shift` is greater than the number of digits, returns the digits reversed.
 *
 * @example
 * circularShift(12n, 1n); // "21"
 * circularShift(12n, 2n); // "12"
 */
export function circularShift(x: bigint, shift: bigint): string {
  const digits = x.toString();
  if (shift > BigInt(digits.length)) {
    return digits.split("").reverse().join("");
  }
  const split = digits.length - Number(shift);
  return digits.slice(split) + digits.slice(0, split);
}
