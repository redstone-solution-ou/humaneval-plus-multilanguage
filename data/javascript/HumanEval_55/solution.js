/**
 * Returns the n-th Fibonacci number, where fib(0) is 0n and fib(1) is 1n.
 *
 * The result is a BigInt, because it can exceed Number.MAX_SAFE_INTEGER.
 *
 * @param {number} n - A non-negative integer.
 * @returns {bigint} The n-th Fibonacci number.
 *
 * @example
 * fib(10); // 55n
 * @example
 * fib(1); // 1n
 * @example
 * fib(8); // 21n
 */
export function fib(n) {
  let current = 0n;
  let next = 1n;
  for (let i = 0; i < n; i++) {
    [current, next] = [next, current + next];
  }
  return current;
}
