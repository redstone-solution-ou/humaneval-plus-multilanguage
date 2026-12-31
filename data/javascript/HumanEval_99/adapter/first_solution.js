/**
 * Takes a string representing a number and returns the closest integer to it,
 * as a BigInt. If the number is equidistant from two integers, round it away
 * from zero.
 *
 * The string is read as a double-precision number (as `Number(value)` does),
 * and the result is the exact integer closest to that double.
 *
 * Note:
 * Rounding away from zero means that if the given number is equidistant from
 * two integers, the one you should return is the one that is the farthest from
 * zero. For example, closestInteger("14.5") should return 15n and
 * closestInteger("-14.5") should return -15n.
 *
 * @example
 * closestInteger("10"); // 10n
 * @example
 * closestInteger("15.3"); // 15n
 *
 * @param {string} value - the decimal representation of a finite number
 * @returns {bigint} the closest integer
 */
export function closestInteger(value) {
  const num = Number(value);
  const truncated = Math.trunc(num);
  // The subtraction is exact, so ties are detected reliably.
  if (Math.abs(num - truncated) >= 0.5) {
    return BigInt(truncated + Math.sign(num));
  }
  return BigInt(truncated);
}
