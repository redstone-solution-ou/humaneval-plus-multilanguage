/**
 * Given a positive integer n, make a pile of n levels of stones.
 *
 * The first level has n stones. The number of stones in the next level is:
 *   - the next odd number if n is odd.
 *   - the next even number if n is even.
 *
 * Return the number of stones in each level in an array, where the element at
 * index i is the number of stones in level i + 1.
 *
 * @example
 * makeAPile(3); // [3, 5, 7]
 *
 * @param {number} n - a positive integer
 * @returns {number[]} the number of stones in each level
 */
export function makeAPile(n) {
  return Array.from({ length: n }, (_, i) => n + 2 * i);
}
