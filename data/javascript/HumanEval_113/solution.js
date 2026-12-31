/**
 * Given an array of strings, where each string consists of only digits,
 * return an array of sentences, one for each input string.
 *
 * Element i of the output is the sentence
 * "the number of odd elements in the string i of the input."
 * where every letter "i" is replaced by the number of odd digits in the
 * i-th string of the input.
 *
 * @example
 * oddCount(["1234567"]);
 * // => ["the number of odd elements 4n the str4ng 4 of the 4nput."]
 *
 * @example
 * oddCount(["3", "11111111"]);
 * // => ["the number of odd elements 1n the str1ng 1 of the 1nput.",
 * //     "the number of odd elements 8n the str8ng 8 of the 8nput."]
 *
 * @param {string[]} strings - strings that consist of only digits
 * @returns {string[]} the sentence for each string, in the same order
 */
export function oddCount(strings) {
  return strings.map((digits) => {
    const count = (digits.match(/[13579]/g) ?? []).length;
    return `the number of odd elements ${count}n the str${count}ng ${count} of the ${count}nput.`;
  });
}
