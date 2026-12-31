/**
 * Accepts two arrays of strings and returns the array whose strings have
 * fewer characters in total than the strings of the other array.
 *
 * If the two arrays have the same number of characters, returns the first array.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit:
 * for example, "😀" counts as one character.
 *
 * @example
 * totalMatch([], []) // => []
 * totalMatch(["hi", "admin"], ["hI", "Hi"]) // => ["hI", "Hi"]
 * totalMatch(["hi", "admin"], ["hi", "hi", "admin", "project"]) // => ["hi", "admin"]
 * totalMatch(["hi", "admin"], ["hI", "hi", "hi"]) // => ["hI", "hi", "hi"]
 * totalMatch(["4"], ["1", "2", "3", "4", "5"]) // => ["4"]
 *
 * @param {string[]} lst1
 * @param {string[]} lst2
 * @returns {string[]}
 */
export function totalMatch(lst1, lst2) {
  throw new Error("not implemented");
}
