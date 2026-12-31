/**
 * Performs a binary XOR on two strings that consist only of 1s and 0s,
 * and returns the result as a string as well.
 *
 * @param {string} a - a string of "0" and "1" characters
 * @param {string} b - a string of "0" and "1" characters
 * @returns {string} the XOR of the two inputs, character by character
 *
 * @example
 * stringXor("010", "110"); // "100"
 */
export function stringXor(a, b) {
  const length = Math.min(a.length, b.length);
  let result = "";
  for (let i = 0; i < length; i++) {
    result += a[i] === b[i] ? "0" : "1";
  }
  return result;
}
