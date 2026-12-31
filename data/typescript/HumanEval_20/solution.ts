/**
 * From a supplied array of numbers (of length at least two), selects the two that are
 * the closest to each other and returns them in order (smaller number, larger number).
 *
 * @example
 * findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]); // [2.0, 2.2]
 *
 * @example
 * findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]); // [2.0, 2.0]
 */
export function findClosestElements(numbers: number[]): [number, number] {
  const sorted = [...numbers].sort((a, b) => a - b);
  let closest: [number, number] = [sorted[0]!, sorted[1]!];
  let minDistance = closest[1] - closest[0];
  for (let i = 2; i < sorted.length; i++) {
    const smaller = sorted[i - 1]!;
    const larger = sorted[i]!;
    const distance = larger - smaller;
    if (distance < minDistance) {
      minDistance = distance;
      closest = [smaller, larger];
    }
  }
  return closest;
}
