/**
 * The Fib4 number sequence is a sequence similar to the Fibonacci sequence
 * that is defined as follows:
 *
 *   fib4(0) -> 0n
 *   fib4(1) -> 0n
 *   fib4(2) -> 2n
 *   fib4(3) -> 0n
 *   fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)
 *
 * Write a function to efficiently compute the n-th element of the Fib4 number
 * sequence. Do not use recursion. The elements grow quickly, so the result is
 * a BigInt.
 *
 * @param {number} n - The index of the element, a non-negative integer.
 * @returns {bigint} The n-th element of the sequence.
 *
 * @example
 * fib4(5); // 4n
 *
 * @example
 * fib4(6); // 8n
 *
 * @example
 * fib4(7); // 14n
 */
export function fib4(n) {
  let [a, b, c, d] = [0n, 0n, 2n, 0n];
  for (let i = 0; i < n; i++) {
    [a, b, c, d] = [b, c, d, a + b + c + d];
  }
  return a;
}
