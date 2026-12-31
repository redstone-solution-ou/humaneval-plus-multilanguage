/**
 * Takes a string representing a number and returns the closest integer to it,
 * as a BigInt. If the number is equidistant from two integers, round it away
 * from zero.
 *
 * Note:
 * Rounding away from zero means that if the given number is equidistant from
 * two integers, the one you should return is the one that is the farthest from
 * zero. For example, closestInteger("14.5") should return 15n and
 * closestInteger("-14.5") should return -15n.
 *
 * @example
 * closestInteger("10"); // 10n
 * @example
 * closestInteger("15.3"); // 15n
 *
 * @param {string} value - a string representing a number
 * @returns {bigint} the closest integer
 */
export function closestInteger(value) {
  // Exact decimal arithmetic: a double cannot hold every digit of a long number.
  const match = /^\s*([+-]?)(\d*)\.?(\d*)(?:[eE]([+-]?\d+))?\s*$/.exec(value);
  if (match === null || (match[2] === "" && match[3] === "")) {
    throw new RangeError(`not a number: ${value}`);
  }
  const negative = match[1] === "-";
  const digits = (match[2] + match[3]).replace(/^0+/, "");
  // The number is digits / 10^scale.
  const scale = match[3].length - Number(match[4] ?? "0");
  let magnitude;
  if (digits === "") {
    magnitude = 0n;
  } else if (scale <= 0) {
    magnitude = BigInt(digits) * 10n ** BigInt(-scale);
  } else if (scale > digits.length) {
    // Less than 0.1.
    magnitude = 0n;
  } else {
    const divisor = 10n ** BigInt(scale);
    const all = BigInt(digits);
    magnitude = all / divisor;
    if ((all % divisor) * 2n >= divisor) {
      magnitude += 1n;
    }
  }
  return negative ? -magnitude : magnitude;
}
