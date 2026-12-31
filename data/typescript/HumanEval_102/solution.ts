/**
 * Returns the biggest even integer in the inclusive range [x, y], where `x`
 * and `y` are positive integers. If there is no such number, returns -1.
 *
 * @example
 * chooseNum(12, 15); // 14
 * chooseNum(13, 12); // -1
 */
export function chooseNum(x: number, y: number): number {
  const candidate = y % 2 === 0 ? y : y - 1;
  return candidate >= x ? candidate : -1;
}
