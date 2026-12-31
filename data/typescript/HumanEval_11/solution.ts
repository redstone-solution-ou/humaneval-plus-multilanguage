/**
 * Performs a bitwise XOR on two binary strings of the same length.
 *
 * Both `a` and `b` consist only of the characters `0` and `1`. The result is
 * also returned as a string of `0`s and `1`s.
 *
 * @example
 * stringXor("010", "110"); // "100"
 */
export function stringXor(a: string, b: string): string {
  const length = Math.min(a.length, b.length);
  let result = "";
  for (let i = 0; i < length; i++) {
    result += a[i] === b[i] ? "0" : "1";
  }
  return result;
}
