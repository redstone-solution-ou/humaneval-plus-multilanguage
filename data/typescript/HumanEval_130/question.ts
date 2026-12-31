/**
 * Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
 * in the last couple of centuries. However, what people don't know is the
 * Tribonacci sequence. It is defined by the recurrence:
 *
 * - `tri(1) = 3`
 * - `tri(n) = 1 + n / 2`, if `n` is even.
 * - `tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1)`, if `n` is odd.
 *
 * For example, the terms of the sequence are:
 *
 * - `tri(2) = 1 + (2 / 2) = 2`
 * - `tri(4) = 3`
 * - `tri(3) = tri(2) + tri(1) + tri(4) = 2 + 3 + 3 = 8`
 *
 * Given a non-negative integer `n`, return an array of the first `n + 1` numbers
 * of the Tribonacci sequence, starting from index 0.
 *
 * @param n - The index of the last term to include, a non-negative integer.
 * @returns The terms of the sequence from index 0 to index `n`.
 *
 * @example
 * ```ts
 * tri(3); // [1, 3, 2, 8]
 * ```
 */
export function tri(n: number): number[] {
  throw new Error("not implemented");
}
