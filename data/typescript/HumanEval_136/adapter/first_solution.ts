/**
 * Returns a tuple `[a, b]`, where `a` is the largest of the negative integers
 * and `b` is the smallest of the positive integers in a list.
 * If there are no negative or no positive integers, the corresponding
 * element is `null`.
 *
 * @example
 * largestSmallestIntegers([2, 4, 1, 3, 5, 7]); // [null, 1]
 * largestSmallestIntegers([]); // [null, null]
 * largestSmallestIntegers([0]); // [null, null]
 */
export function largestSmallestIntegers(lst: readonly number[]): [number | null, number | null] {
  let largestNegative: number | null = null;
  let smallestPositive: number | null = null;
  for (const x of lst) {
    if (x < 0 && (largestNegative === null || x > largestNegative)) {
      largestNegative = x;
    } else if (x > 0 && (smallestPositive === null || x < smallestPositive)) {
      smallestPositive = x;
    }
  }
  return [largestNegative, smallestPositive];
}
