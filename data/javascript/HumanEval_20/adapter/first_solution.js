/**
 * From a supplied array of numbers (of length at least two), select and return
 * the two that are the closest to each other, in order
 * [smaller number, larger number].
 *
 * If several pairs are equally close, return the pair with the smallest numbers.
 * The input array must not be modified.
 *
 * @example
 * findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]); // [2.0, 2.2]
 * findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]); // [2.0, 2.0]
 *
 * @param {number[]} numbers
 * @returns {[number, number]}
 */
export function findClosestElements(numbers) {
  const sorted = [...numbers].sort((a, b) => a - b);
  let closest = [sorted[0], sorted[1]];
  for (let i = 2; i < sorted.length; i++) {
    if (sorted[i] - sorted[i - 1] < closest[1] - closest[0]) {
      closest = [sorted[i - 1], sorted[i]];
    }
  }
  return closest;
}
