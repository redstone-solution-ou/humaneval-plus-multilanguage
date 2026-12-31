/**
 * Checks whether the string `s` is happy.
 *
 * A string is happy if its length is at least 3 and every 3 consecutive
 * letters are distinct.
 *
 * @example
 * isHappy("a"); // false
 * isHappy("aa"); // false
 * isHappy("abcd"); // true
 * isHappy("aabb"); // false
 * isHappy("adb"); // true
 * isHappy("xyy"); // false
 */
export function isHappy(s: string): boolean {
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
