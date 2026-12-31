/**
 * Returns the integer closest to the number that the string `value` represents.
 * If the number is equidistant from two integers, it is rounded away from zero.
 *
 * The result is a `bigint`, because it can be far above
 * `Number.MAX_SAFE_INTEGER`.
 *
 * Rounding away from zero means that if the given number is equidistant from two
 * integers, the one to return is the one that is the farthest from zero. For
 * example, `closestInteger("14.5")` returns `15n` and `closestInteger("-14.5")`
 * returns `-15n`.
 *
 * @example
 * closestInteger("10"); // 10n
 *
 * @example
 * closestInteger("15.3"); // 15n
 *
 * @param value - The string representation of a number.
 * @returns The closest integer.
 */
export function closestInteger(value: string): bigint {
  // The digits are read exactly: a double would lose the low digits of a long number.
  const match = /^([+-]?)(\d*)(?:\.(\d*))?(?:[eE]([+-]?\d+))?$/.exec(value.trim());
  if (match === null || ((match[2] ?? "") === "" && (match[3] ?? "") === "")) {
    throw new RangeError(`not a finite decimal number: ${value}`);
  }
  const negative = match[1] === "-";
  let intDigits = match[2] ?? "";
  let fracDigits = match[3] ?? "";
  const exponent = Number(match[4] ?? "0");
  // Move the decimal point by the exponent, on the decimal digits.
  if (exponent > 0) {
    intDigits += fracDigits.slice(0, exponent).padEnd(exponent, "0");
    fracDigits = fracDigits.slice(exponent);
  } else if (exponent < 0) {
    const shift = -exponent;
    if (intDigits.length < shift) {
      // At least one zero comes between the point and the digits: below one half.
      intDigits = "";
      fracDigits = "0";
    } else {
      fracDigits = intDigits.slice(intDigits.length - shift) + fracDigits;
      intDigits = intDigits.slice(0, intDigits.length - shift);
    }
  }
  let magnitude = BigInt(intDigits === "" ? "0" : intDigits);
  // The fraction is at least one half when its first digit is 5 or more.
  if (fracDigits.length > 0 && fracDigits[0]! >= "5") {
    magnitude += 1n;
  }
  return negative ? -magnitude : magnitude;
}
