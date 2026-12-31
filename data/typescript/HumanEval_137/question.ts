/**
 * Compares two values, each of which is a number or a string that represents
 * a real number, and returns the larger one in its original type.
 * Returns `null` if the values are equal.
 *
 * Note: if a real number is represented as a string, its decimal separator
 * might be `.` or `,`.
 *
 * @example
 * compareOne(1, 2.5); // 2.5
 * compareOne(1, "2,3"); // "2,3"
 * compareOne("5,1", "6"); // "6"
 * compareOne("1", 1); // null
 */
export function compareOne(a: number | string, b: number | string): number | string | null {
  throw new Error("not implemented");
}
