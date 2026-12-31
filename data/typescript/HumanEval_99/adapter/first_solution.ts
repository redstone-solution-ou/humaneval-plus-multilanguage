/**
 * Returns the integer closest to the number that the string `value` represents.
 * If the number is equidistant from two integers, it is rounded away from zero.
 *
 * The string is read as a double-precision number (as `Number(value)` does), and
 * the result is the exact integer closest to that double, as a `bigint`, because
 * it can be far above `Number.MAX_SAFE_INTEGER`.
 *
 * Rounding away from zero means that if the given number is equidistant from two
 * integers, the one to return is the one that is the farthest from zero. For
 * example, `closestInteger("14.5")` returns `15n` and `closestInteger("-14.5")`
 * returns `-15n`.
 *
 * @example
 * closestInteger("10"); // 10n
 *
 * @example
 * closestInteger("15.3"); // 15n
 *
 * @param value - The string representation of a finite number.
 * @returns The closest integer.
 */
export function closestInteger(value: string): bigint {
  const parsed = Number(value);
  const magnitude = Math.abs(parsed);
  const floor = Math.floor(magnitude);
  // The subtraction is exact, unlike Math.floor(magnitude + 0.5).
  const rounded = BigInt(magnitude - floor >= 0.5 ? floor + 1 : floor);
  return parsed < 0 ? -rounded : rounded;
}
