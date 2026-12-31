/**
 * Checks whether a string is happy.
 *
 * A string is happy if its length is at least 3 and every 3 consecutive
 * characters are distinct.
 *
 * @example
 * isHappy("a"); // => false
 * isHappy("aa"); // => false
 * isHappy("abcd"); // => true
 * isHappy("aabb"); // => false
 * isHappy("adb"); // => true
 * isHappy("xyy"); // => false
 *
 * @param {string} s - The string to check.
 * @returns {boolean} `true` if the string is happy, `false` otherwise.
 */
export function isHappy(s) {
  // Split by code points, so that a surrogate pair counts as one character.
  const chars = Array.from(s);
  if (chars.length < 3) {
    return false;
  }
  for (let i = 0; i + 2 < chars.length; i++) {
    const a = chars[i];
    const b = chars[i + 1];
    const c = chars[i + 2];
    if (a === b || b === c || a === c) {
      return false;
    }
  }
  return true;
}
