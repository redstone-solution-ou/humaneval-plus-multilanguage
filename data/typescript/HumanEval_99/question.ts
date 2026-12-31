/**
 * Returns the integer closest to the number that the string `value` represents.
 * If the number is equidistant from two integers, it is rounded away from zero.
 *
 * The result is a `bigint`, because it can be far above
 * `Number.MAX_SAFE_INTEGER`.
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
 * @param value - The string representation of a number.
 * @returns The closest integer.
 */
export function closestInteger(value: string): bigint {
  throw new Error("not implemented");
}
