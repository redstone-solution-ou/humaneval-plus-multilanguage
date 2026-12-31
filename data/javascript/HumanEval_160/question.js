/**
 * Builds an algebraic expression from a list of operators and a list of
 * operands, and returns the value of this expression.
 *
 * The expression is `operands[0] operators[0] operands[1] operators[1] ...`.
 *
 * The basic algebra operations:
 * - Addition ("+")
 * - Subtraction ("-")
 * - Multiplication ("*")
 * - Floor division ("//")
 * - Exponentiation ("**")
 *
 * The usual precedence rules apply: exponentiation binds the tightest and is
 * right-associative, then come multiplication and floor division, then
 * addition and subtraction (these four are left-associative).
 *
 * Notes:
 * - The length of `operators` is equal to the length of `operands` minus one.
 * - `operands` holds non-negative integers, as BigInt values.
 * - `operators` has at least one item, and `operands` has at least two items.
 *
 * @example
 * // 2 + 3 * 4 - 5 = 9
 * doAlgebra(["+", "*", "-"], [2n, 3n, 4n, 5n]); // => 9n
 *
 * @param {string[]} operators
 * @param {bigint[]} operands
 * @returns {bigint}
 */
export function doAlgebra(operators, operands) {
  throw new Error("not implemented");
}
