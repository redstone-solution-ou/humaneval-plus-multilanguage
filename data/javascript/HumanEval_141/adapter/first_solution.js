/**
 * Checks whether a string is a valid file name.
 *
 * A file name is valid if and only if all the following conditions are met:
 * - It contains at most three digits ('0'-'9').
 * - It contains exactly one dot '.'.
 * - The substring before the dot is not empty, and it starts with a letter of
 *   the Latin alphabet ('a'-'z' or 'A'-'Z').
 * - The substring after the dot is one of 'txt', 'exe' or 'dll'.
 *
 * The file name may contain non-ASCII text. A character is a Unicode code
 * point, not a byte or a UTF-16 code unit. Only the ASCII characters listed
 * above count as digits and as Latin letters.
 *
 * @example
 * fileNameCheck("example.txt"); // => "Yes"
 * fileNameCheck("1example.dll"); // => "No" (the name should start with a Latin letter)
 *
 * @param {string} fileName - The file name to check.
 * @returns {string} "Yes" if the file name is valid, "No" otherwise.
 */
export function fileNameCheck(fileName) {
  const parts = fileName.split(".");
  if (parts.length !== 2) {
    return "No";
  }
  const [stem, extension] = parts;
  if (!/^[a-zA-Z]/.test(stem)) {
    return "No";
  }
  if (!["txt", "exe", "dll"].includes(extension)) {
    return "No";
  }
  const digitCount = (fileName.match(/[0-9]/g) ?? []).length;
  return digitCount <= 3 ? "Yes" : "No";
}
