/**
 * Returns a string containing the space-delimited numbers from 0 up to `n`, inclusive.
 *
 * @example
 * stringSequence(0); // "0"
 *
 * @example
 * stringSequence(5); // "0 1 2 3 4 5"
 */
export function stringSequence(n: number): string {
  return Array.from({ length: n + 1 }, (_, i) => i).join(" ");
}
