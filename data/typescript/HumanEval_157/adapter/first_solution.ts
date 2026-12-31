/**
 * Determines whether three side lengths form a right-angled triangle.
 *
 * A right-angled triangle is a triangle in which one angle is a right angle,
 * that is, 90 degrees. The sides can be given in any order, and the lengths
 * are not necessarily integers.
 *
 * @param a - The length of the first side.
 * @param b - The length of the second side.
 * @param c - The length of the third side.
 * @returns `true` if the three sides form a right-angled triangle, `false` otherwise.
 *
 * @example
 * rightAngleTriangle(3, 4, 5); // true
 * rightAngleTriangle(1, 2, 3); // false
 */
export function rightAngleTriangle(a: number, b: number, c: number): boolean {
  const a2 = a * a;
  const b2 = b * b;
  const c2 = c * c;
  return a2 === b2 + c2 || b2 === a2 + c2 || c2 === a2 + b2;
}
