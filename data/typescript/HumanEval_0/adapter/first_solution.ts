/**
 * Checks whether any two numbers in the given array are closer to each other
 * than the given threshold.
 *
 * @example
 * hasCloseElements([1.0, 2.0, 3.0], 0.5); // false
 *
 * @example
 * hasCloseElements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3); // true
 */
export function hasCloseElements(numbers: number[], threshold: number): boolean {
  for (const [i, a] of numbers.entries()) {
    for (const b of numbers.slice(i + 1)) {
      if (Math.abs(a - b) < threshold) {
        return true;
      }
    }
  }
  return false;
}
