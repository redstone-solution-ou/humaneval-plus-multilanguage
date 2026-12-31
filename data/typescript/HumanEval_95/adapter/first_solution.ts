function isLowerCase(text: string): boolean {
  return /\p{Lowercase}/u.test(text) && !/[\p{Uppercase}\p{Lt}]/u.test(text);
}

function isUpperCase(text: string): boolean {
  return /\p{Uppercase}/u.test(text) && !/[\p{Lowercase}\p{Lt}]/u.test(text);
}

/**
 * Given a map, returns `true` if all keys are strings in lower case or all
 * keys are strings in upper case, and `false` otherwise.
 *
 * The function returns `false` if the given map is empty.
 *
 * A string is in lower case if it has at least one lower-case letter and no
 * upper-case letters, and in upper case if it has at least one upper-case
 * letter and no lower-case letters. Other characters, such as digits and
 * underscores, are ignored.
 *
 * @example
 * checkDictCase(new Map([["a", "apple"], ["b", "banana"]])); // true
 * checkDictCase(new Map([["a", "apple"], ["A", "banana"], ["B", "banana"]])); // false
 * checkDictCase(new Map<string | number, string>([["a", "apple"], [8, "banana"]])); // false
 * checkDictCase(new Map([["Name", "John"], ["Age", "36"], ["City", "Houston"]])); // false
 * checkDictCase(new Map([["STATE", "NC"], ["ZIP", "12345"]])); // true
 */
export function checkDictCase(dict: ReadonlyMap<string | number, unknown>): boolean {
  if (dict.size === 0) {
    return false;
  }
  const keys = [...dict.keys()];
  return (
    keys.every((key) => typeof key === "string" && isLowerCase(key)) ||
    keys.every((key) => typeof key === "string" && isUpperCase(key))
  );
}
