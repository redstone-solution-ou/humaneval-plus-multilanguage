/**
 * Inserts the number `delimiter` between every two consecutive elements of
 * the input array `numbers`, and returns the result as a new array.
 *
 * @example
 * intersperse([], 4); // []
 *
 * @example
 * intersperse([1, 2, 3], 4); // [1, 4, 2, 4, 3]
 */
export function intersperse(numbers: readonly number[], delimiter: number): number[] {
  return numbers.flatMap((value, index) => (index === 0 ? [value] : [delimiter, value]));
}
