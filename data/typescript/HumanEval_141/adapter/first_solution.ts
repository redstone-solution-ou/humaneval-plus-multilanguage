/**
 * Checks whether a string is a valid file name.
 *
 * A file name is valid if and only if all the following conditions are met:
 * - It contains no more than three digits ('0'-'9').
 * - It contains exactly one dot '.'.
 * - The substring before the dot is not empty, and it starts with a letter of
 *   the Latin alphabet ('a'-'z' or 'A'-'Z').
 * - The substring after the dot is one of 'txt', 'exe' or 'dll'.
 *
 * The name may contain non-ASCII text. A character is a Unicode code point,
 * not a byte or a UTF-16 code unit. Only the ASCII characters listed above
 * count as digits and as Latin letters.
 *
 * @param fileName - The file name to check.
 * @returns "Yes" if the file name is valid, and "No" otherwise.
 *
 * @example
 * fileNameCheck("example.txt"); // => "Yes"
 * fileNameCheck("1example.dll"); // => "No" (the name should start with a Latin letter)
 */
export function fileNameCheck(fileName: string): "Yes" | "No" {
  if (!/^[a-zA-Z][^.]*\.(?:txt|exe|dll)$/.test(fileName)) {
    return "No";
  }
  const digitCount = (fileName.match(/[0-9]/g) ?? []).length;
  return digitCount <= 3 ? "Yes" : "No";
}
