/**
 * Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
 * in the last couple of centuries. However, what people don't know is the
 * Tribonacci sequence.
 *
 * The Tribonacci sequence is defined by the recurrence:
 *
 *   t(1) = 3
 *   t(n) = 1 + n / 2, if n is even.
 *   t(n) = t(n - 1) + t(n - 2) + t(n + 1), if n is odd.
 *
 * For example:
 *
 *   t(2) = 1 + (2 / 2) = 2
 *   t(4) = 3
 *   t(3) = t(2) + t(1) + t(4)
 *        = 2 + 3 + 3 = 8
 *
 * Given a non-negative integer n, return an array of the first n + 1 numbers
 * of the Tribonacci sequence, t(0) to t(n).
 *
 * @example
 * tri(3); // [1, 3, 2, 8]
 *
 * @param {number} n - a non-negative integer
 * @returns {number[]} the first n + 1 numbers of the sequence
 */
export function tri(n) {
  const sequence = [];
  for (let i = 0; i <= n; i++) {
    if (i === 1) {
      sequence.push(3);
    } else if (i % 2 === 0) {
      sequence.push(1 + i / 2);
    } else {
      // t(i + 1) has an even index, so its value is known directly.
      const next = 1 + (i + 1) / 2;
      sequence.push(sequence[i - 1] + sequence[i - 2] + next);
    }
  }
  return sequence;
}
