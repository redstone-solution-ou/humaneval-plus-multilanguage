/**
 * Given an object used as a dictionary, returns true if all of its keys are in
 * lower case or all of its keys are in upper case, and false otherwise.
 * Returns false if the object is empty.
 *
 * Characters that are not letters (digits, underscores, spaces, ...) do not
 * affect the case of a key, but a key without any letter is neither in lower
 * case nor in upper case.
 *
 * @example
 * checkDictCase({ a: "apple", b: "banana" }); // => true
 * checkDictCase({ a: "apple", A: "banana", B: "banana" }); // => false
 * checkDictCase({ a: "apple", 8: "banana" }); // => false
 * checkDictCase({ Name: "John", Age: "36", City: "Houston" }); // => false
 * checkDictCase({ STATE: "NC", ZIP: "12345" }); // => true
 *
 * @param {Record<string, string | number>} dict
 * @returns {boolean}
 */
export function checkDictCase(dict) {
  throw new Error("not implemented");
}
