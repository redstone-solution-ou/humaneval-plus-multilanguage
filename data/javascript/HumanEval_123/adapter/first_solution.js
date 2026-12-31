/**
 * Given a positive integer n, return a sorted array of the odd numbers in its
 * Collatz sequence.
 *
 * The Collatz conjecture is a conjecture in mathematics that concerns a sequence
 * defined as follows: start with any positive integer n. Then each term is
 * obtained from the previous term as follows: if the previous term is even, the
 * next term is one half of the previous term. If the previous term is odd, the
 * next term is 3 times the previous term plus 1. The conjecture is that no matter
 * what the value of n is, the sequence will always reach 1.
 *
 * Notes:
 *   1. The Collatz sequence of 1n is [1n].
 *   2. The returned array is sorted in increasing order.
 *   3. The terms can be arbitrarily large, so all the integers are BigInts.
 *
 * @example
 * // The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1], so the odd numbers are only 1 and 5.
 * getOddCollatz(5n); // [1n, 5n]
 *
 * @param {bigint} n - a positive integer
 * @returns {bigint[]} the odd numbers of the sequence, in increasing order
 */
export function getOddCollatz(n) {
  const odds = [1n];
  let term = n;
  while (term > 1n) {
    if (term % 2n === 0n) {
      term /= 2n;
    } else {
      odds.push(term);
      term = 3n * term + 1n;
    }
  }
  return odds.sort((a, b) => (a < b ? -1 : a > b ? 1 : 0));
}
