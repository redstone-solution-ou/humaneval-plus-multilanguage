/**
 * The FibFib number sequence is a sequence similar to the Fibonacci sequence
 * that is defined as follows:
 *
 *   fibfib(0) === 0n
 *   fibfib(1) === 0n
 *   fibfib(2) === 1n
 *   fibfib(n) === fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
 *
 * Efficiently computes the n-th element of the FibFib number sequence.
 * The result is a BigInt, because the elements quickly exceed
 * Number.MAX_SAFE_INTEGER.
 *
 * @example
 * fibfib(1); // 0n
 * fibfib(5); // 4n
 * fibfib(8); // 24n
 *
 * @param {number} n - The index of the element, a non-negative integer.
 * @returns {bigint} The n-th element of the sequence.
 */
export function fibfib(n) {
  let [a, b, c] = [0n, 0n, 1n];
  for (let i = 0; i < n; i++) {
    [a, b, c] = [b, c, a + b + c];
  }
  return a;
}
