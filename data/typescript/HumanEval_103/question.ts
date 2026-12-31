/**
 * Computes the average of the integers from `n` through `m` (including `n` and
 * `m`), rounds it to the nearest integer, and converts that to binary.
 *
 * An average that is exactly halfway between two integers is rounded to the
 * even one (for example, 26.5 is rounded to 26, and 1.5 is rounded to 2).
 *
 * @param n - A positive integer, the start of the range.
 * @param m - A positive integer, the end of the range.
 * @returns The rounded average as a binary string with the prefix `"0b"`, or
 * the number `-1` if `n` is greater than `m`.
 *
 * @example
 * roundedAvg(1, 5);   // "0b11"
 * roundedAvg(7, 5);   // -1
 * roundedAvg(10, 20); // "0b1111"
 * roundedAvg(20, 33); // "0b11010"
 */
export function roundedAvg(n: number, m: number): string | number {
  throw new Error("not implemented");
}
