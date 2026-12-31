/**
 * Returns the number of elements of `nums` that are greater than 10 and whose
 * first and last digits are both odd (1, 3, 5, 7, 9).
 *
 * @param nums - The integers to examine.
 * @returns The number of elements that meet both conditions.
 *
 * @example
 * specialFilter([15, -73, 14, -15]); // => 1
 *
 * @example
 * specialFilter([33, -2, -3, 45, 21, 109]); // => 2
 */
export function specialFilter(nums: readonly number[]): number {
  return nums.filter((n) => n > 10 && n % 2 === 1 && firstDigit(n) % 2 === 1).length;
}

/** Returns the first decimal digit of a positive integer. */
function firstDigit(n: number): number {
  let rest = n;
  while (rest >= 10) {
    rest = Math.floor(rest / 10);
  }
  return rest;
}
