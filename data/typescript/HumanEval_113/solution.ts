/**
 * Given an array of strings, where each string consists of only digits, returns
 * an array of strings.
 *
 * Element i of the output is the template
 * "the number of odd elements in the string i of the input."
 * in which every letter "i" is replaced by the number of odd digits in the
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
 */
export function oddCount(lst: string[]): string[] {
  const template = "the number of odd elements in the string i of the input.";
  return lst.map((digits) => {
    const count = digits.replace(/[^13579]/g, "").length;
    return template.replaceAll("i", String(count));
  });
}
