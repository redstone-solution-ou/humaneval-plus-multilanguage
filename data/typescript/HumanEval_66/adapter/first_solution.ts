/**
 * Returns the sum of the ASCII codes of the uppercase characters in `s`.
 * All other characters are ignored.
 *
 * @example
 * digitSum(""); // 0
 * digitSum("abAB"); // 131
 * digitSum("abcCd"); // 67
 * digitSum("helloE"); // 69
 * digitSum("woArBld"); // 131
 * digitSum("aAaaaXa"); // 153
 */
export function digitSum(s: string): number {
  let sum = 0;
  for (const ch of s) {
    // Uppercase letters, including those outside the ASCII range.
    if (/^[\p{Uppercase}]$/u.test(ch)) {
      sum += ch.codePointAt(0) ?? 0;
    }
  }
  return sum;
}
