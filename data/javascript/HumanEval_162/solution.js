import { createHash } from "node:crypto";

/**
 * Returns the MD5 hash of the UTF-8 encoding of `text`, as a string of
 * 32 lowercase hexadecimal digits.
 * Returns `null` if `text` is the empty string.
 *
 * @example
 * stringToMd5("Hello world"); // "3e25960a79dbc69b674cd4ec67a72c62"
 *
 * @example
 * stringToMd5(""); // null
 *
 * @param {string} text
 * @returns {string | null}
 */
export function stringToMd5(text) {
  if (text === "") {
    return null;
  }
  return createHash("md5").update(text, "utf8").digest("hex");
}
