/**
 * The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
 *
 * - fib4(0) -> 0
 * - fib4(1) -> 0
 * - fib4(2) -> 2
 * - fib4(3) -> 0
 * - fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)
 *
 * Efficiently computes the n-th element of the Fib4 number sequence. Do not use recursion.
 * The result is a bigint, because the elements quickly exceed the safe integer range.
 *
 * @param n - The index of the element, a non-negative integer.
 * @returns The n-th element of the sequence.
 *
 * @example
 * fib4(5) // 4n
 *
 * @example
 * fib4(6) // 8n
 *
 * @example
 * fib4(7) // 14n
 */
export function fib4(n: number): bigint {
  let a = 0n;
  let b = 0n;
  let c = 2n;
  let d = 0n;
  for (let i = 0; i < n; i++) {
    const next = a + b + c + d;
    a = b;
    b = c;
    c = d;
    d = next;
  }
  return a;
}
