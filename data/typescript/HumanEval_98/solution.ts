/**
 * Given a string `s`, counts the uppercase vowels ("A", "E", "I", "O", "U")
 * at even (0-based) indices.
 *
 * @example
 * countUpper("aBCdEf"); // returns 1
 * countUpper("abcdefg"); // returns 0
 * countUpper("dBBE"); // returns 0
 */
export function countUpper(s: string): number {
  let count = 0;
  for (let i = 0; i < s.length; i += 2) {
    if ("AEIOU".includes(s.charAt(i))) {
      count++;
    }
  }
  return count;
}
