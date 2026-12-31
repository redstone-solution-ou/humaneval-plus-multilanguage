/**
 * Converts a non-negative integer from decimal form to binary format.
 *
 * Returns a string in which each character represents a binary digit, so each
 * one is '0' or '1'. There is an extra couple of characters 'db' at the
 * beginning and at the end of the string. The extra characters are there to
 * help with the format.
 *
 * The number is given as a BigInt, because it can be arbitrarily large.
 *
 * @example
 * decimalToBinary(15n); // returns "db1111db"
 * decimalToBinary(32n); // returns "db100000db"
 *
 * @param {bigint} decimal - the non-negative integer to convert
 * @returns {string} the binary digits, between "db" and "db"
 */
export function decimalToBinary(decimal) {
  return `db${decimal.toString(2)}db`;
}
