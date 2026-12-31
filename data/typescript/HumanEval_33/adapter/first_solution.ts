/**
 * Takes an array `l` and returns a new array `r` such that `r` is identical to
 * `l` at the indices that are not divisible by three, while its values at the
 * indices that are divisible by three are equal to the values at the
 * corresponding indices of `l`, but sorted in ascending order.
 *
 * @example
 * sortThird([1, 2, 3]); // [1, 2, 3]
 *
 * @example
 * sortThird([5, 6, 3, 4, 8, 9, 2]); // [2, 6, 3, 4, 8, 9, 5]
 */
export function sortThird(l: number[]): number[] {
  const thirds = l.filter((_, i) => i % 3 === 0).sort((a, b) => a - b);
  return l.map((value, i) => (i % 3 === 0 ? thirds[i / 3] : value));
}
