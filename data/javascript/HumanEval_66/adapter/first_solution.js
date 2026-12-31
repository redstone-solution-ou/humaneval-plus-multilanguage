/**
 * Returns the sum of the ASCII codes of the uppercase characters in a string.
 * All other characters are ignored.
 *
 * @param {string} s - The input string.
 * @returns {number} The sum of the character codes of the uppercase characters,
 *   or 0 if there are none.
 *
 * @example
 * digitSum("");        // => 0
 * digitSum("abAB");    // => 131
 * digitSum("abcCd");   // => 67
 * digitSum("helloE");  // => 69
 * digitSum("woArBld"); // => 131
 * digitSum("aAaaaXa"); // => 153
 */
export function digitSum(s) {
  let sum = 0;
  for (const char of s) {
    if (/\p{Uppercase}/u.test(char)) {
      sum += char.codePointAt(0);
    }
  }
  return sum;
}
