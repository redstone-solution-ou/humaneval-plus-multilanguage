/**
 * Converts a non-negative number, given in decimal form, to binary format.
 *
 * The result is a string in which each character represents a binary digit,
 * either `'0'` or `'1'`. The string also has the extra characters `'db'` at the
 * beginning and at the end. The extra characters are there to help with the
 * format.
 *
 * @param decimal - The non-negative integer to convert.
 * @returns The binary digits of `decimal`, between `'db'` and `'db'`.
 *
 * @example
 * decimalToBinary(15n); // returns "db1111db"
 * decimalToBinary(32n); // returns "db100000db"
 */
export function decimalToBinary(decimal: bigint): string {
  return `db${decimal.toString(2)}db`;
}
