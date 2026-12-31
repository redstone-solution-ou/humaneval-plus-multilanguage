/**
 * You are given two words. Returns `true` if the second word or any of its
 * rotations is a substring of the first word, and `false` otherwise.
 *
 * @example
 * cycpatternCheck("abcd", "abd"); // => false
 * cycpatternCheck("hello", "ell"); // => true
 * cycpatternCheck("whassup", "psus"); // => false
 * cycpatternCheck("abab", "baa"); // => true
 * cycpatternCheck("efef", "eeff"); // => false
 * cycpatternCheck("himenss", "simen"); // => true
 */
export function cycpatternCheck(a: string, b: string): boolean {
  if (a.includes(b)) {
    return true;
  }
  // Split by code point, so that a rotation never cuts a surrogate pair.
  const chars = Array.from(b);
  for (let i = 1; i < chars.length; i++) {
    const rotation = chars.slice(i).join("") + chars.slice(0, i).join("");
    if (a.includes(rotation)) {
      return true;
    }
  }
  return false;
}
