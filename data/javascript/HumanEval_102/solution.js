/**
 * Returns the biggest even integer in the inclusive range [x, y],
 * or -1 if there is no such number.
 *
 * @param {number} x - A positive integer, the lower bound of the range.
 * @param {number} y - A positive integer, the upper bound of the range.
 * @returns {number} The biggest even integer in the range, or -1.
 *
 * @example
 * chooseNum(12, 15); // 14
 * chooseNum(13, 12); // -1
 */
export function chooseNum(x, y) {
  const candidate = y % 2 === 0 ? y : y - 1;
  return candidate >= x ? candidate : -1;
}
