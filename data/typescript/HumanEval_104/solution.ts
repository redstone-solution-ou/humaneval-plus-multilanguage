/**
 * Given a list of positive integers `x`, returns a sorted list of all
 * elements that do not contain any even digit.
 *
 * Note: the returned list should be sorted in increasing order. Repeated
 * elements are kept.
 *
 * @example
 * uniqueDigits([15, 33, 1422, 1]); // [1, 15, 33]
 *
 * @example
 * uniqueDigits([152, 323, 1422, 10]); // []
 */
export function uniqueDigits(x: number[]): number[] {
  return x
    .filter((n) => !/[02468]/.test(String(n)))
    .sort((a, b) => a - b);
}
