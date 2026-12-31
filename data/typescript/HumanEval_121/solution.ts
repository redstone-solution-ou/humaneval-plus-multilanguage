/**
 * Given a non-empty array of integers, returns the sum of all of the odd
 * elements that are at even (zero-based) indices.
 *
 * @example
 * solution([5, 8, 7, 1]); // => 12
 * solution([3, 3, 3, 3, 3]); // => 9
 * solution([30, 13, 24, 321]); // => 0
 */
export function solution(lst: readonly number[]): number {
  return lst.reduce(
    (sum, value, index) =>
      index % 2 === 0 && value % 2 !== 0 ? sum + value : sum,
    0,
  );
}
