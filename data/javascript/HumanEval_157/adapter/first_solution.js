/**
 * Given the lengths of the three sides of a triangle, returns true if the
 * three sides form a right-angled triangle, and false otherwise.
 *
 * A right-angled triangle is a triangle in which one angle is a right angle,
 * that is, 90 degrees. The sides can be given in any order.
 *
 * @param {number} a - The length of the first side.
 * @param {number} b - The length of the second side.
 * @param {number} c - The length of the third side.
 * @returns {boolean} Whether the triangle is right-angled.
 *
 * @example
 * rightAngleTriangle(3, 4, 5); // true
 * rightAngleTriangle(1, 2, 3); // false
 */
export function rightAngleTriangle(a, b, c) {
  const a2 = a * a;
  const b2 = b * b;
  const c2 = c * c;
  return a2 + b2 === c2 || a2 + c2 === b2 || b2 + c2 === a2;
}
