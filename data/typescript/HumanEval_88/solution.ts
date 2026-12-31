function compareBigInts(a: bigint, b: bigint): number {
  return a < b ? -1 : a > b ? 1 : 0;
}

/**
 * Given an array of non-negative integers, returns a sorted copy of it.
 *
 * The copy is sorted in ascending order if the sum of the first and the last
 * element of the given array is odd, and in descending order if that sum is even.
 *
 * Note: the given array must not be modified.
 *
 * @example
 * sortArray([]); // => []
 * sortArray([5n]); // => [5n]
 * sortArray([2n, 4n, 3n, 0n, 1n, 5n]); // => [0n, 1n, 2n, 3n, 4n, 5n]
 * sortArray([2n, 4n, 3n, 0n, 1n, 5n, 6n]); // => [6n, 5n, 4n, 3n, 2n, 1n, 0n]
 */
export function sortArray(array: readonly bigint[]): bigint[] {
  if (array.length === 0) {
    return [];
  }
  const ascending = (array[0] + array[array.length - 1]) % 2n === 1n;
  return [...array].sort((a, b) =>
    ascending ? compareBigInts(a, b) : compareBigInts(b, a),
  );
}
