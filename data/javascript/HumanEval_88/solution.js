/**
 * Returns a sorted copy of an array of non-negative integers.
 *
 * The copy is sorted in ascending order if the sum of the first and the last
 * element of the given array is odd, and in descending order if that sum is
 * even. An empty array gives an empty array.
 *
 * The given array must not be modified.
 *
 * @example
 * sortArray([]); // => []
 * sortArray([5n]); // => [5n]
 * sortArray([2n, 4n, 3n, 0n, 1n, 5n]); // => [0n, 1n, 2n, 3n, 4n, 5n]
 * sortArray([2n, 4n, 3n, 0n, 1n, 5n, 6n]); // => [6n, 5n, 4n, 3n, 2n, 1n, 0n]
 *
 * @param {bigint[]} array - the non-negative integers to sort
 * @returns {bigint[]} a new, sorted array
 */
export function sortArray(array) {
  if (array.length === 0) {
    return [];
  }
  const ascending = (array[0] + array.at(-1)) % 2n === 1n;
  return array.toSorted((a, b) =>
    ascending ? compareBigInts(a, b) : compareBigInts(b, a),
  );
}

function compareBigInts(a, b) {
  if (a < b) return -1;
  if (a > b) return 1;
  return 0;
}
