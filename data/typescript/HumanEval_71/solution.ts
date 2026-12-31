/**
 * Given the lengths of the three sides of a triangle, returns the area of
 * the triangle rounded to 2 decimal places if the three sides form a valid
 * triangle. Otherwise returns -1.
 *
 * Three sides make a valid triangle when the sum of any two sides is greater
 * than the third side.
 *
 * @example
 * triangleArea(3, 4, 5); // 6
 * triangleArea(1, 2, 10); // -1
 */
export function triangleArea(a: number, b: number, c: number): number {
  if (a + b <= c || a + c <= b || b + c <= a) {
    return -1;
  }
  const s = (a + b + c) / 2;
  const area = Math.sqrt(s * (s - a) * (s - b) * (s - c));
  return Number(area.toFixed(2));
}
