/**
 * Circularly shifts the decimal digits of the integer `x` to the right by
 * `shift` places and returns the result as a string.
 *
 * If `shift` is greater than the number of digits, returns the digits reversed.
 *
 * @example
 * circularShift(12n, 1n); // "21"
 * circularShift(12n, 2n); // "12"
 *
 * @param {bigint} x - a non-negative integer
 * @param {bigint} shift - a non-negative number of places
 * @returns {string}
 */
export function circularShift(x, shift) {
  const digits = x.toString();
  if (shift > BigInt(digits.length)) {
    return [...digits].reverse().join("");
  }
  const split = digits.length - Number(shift);
  return digits.slice(split) + digits.slice(0, split);
}
