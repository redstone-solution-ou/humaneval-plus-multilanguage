/** A basic algebra operation. */
export type Operator = "+" | "-" | "*" | "//" | "**";

/**
 * Given two arrays, `operators` and `operands`, where the first holds basic
 * algebra operations and the second holds integers, builds the algebraic
 * expression from them and returns the evaluation of this expression.
 *
 * The basic algebra operations:
 * - Addition ( `+` )
 * - Subtraction ( `-` )
 * - Multiplication ( `*` )
 * - Floor division ( `//` )
 * - Exponentiation ( `**` )
 *
 * The usual precedence rules apply: exponentiation binds tightest and is
 * right-associative, then come multiplication and floor division, then
 * addition and subtraction, all left-associative.
 *
 * The result can be arbitrarily large, so it is a `bigint`, and the
 * evaluation must be exact.
 *
 * Notes:
 * - The length of `operators` is equal to the length of `operands` minus one.
 * - `operands` is an array of non-negative integers.
 * - `operators` has at least one operator, and `operands` has at least two
 *   operands.
 *
 * @example
 * // 2 + 3 * 4 - 5 = 9
 * doAlgebra(["+", "*", "-"], [2, 3, 4, 5]); // 9n
 */
export function doAlgebra(operators: Operator[], operands: number[]): bigint {
  // Index of the current operand, and of the operator that follows it.
  let pos = 0;

  const parsePower = (): bigint => {
    const base = BigInt(operands[pos]);
    if (operators[pos] !== "**") {
      return base;
    }
    pos++;
    return base ** parsePower();
  };

  const parseTerm = (): bigint => {
    let value = parsePower();
    while (true) {
      const op = operators[pos];
      if (op === "*") {
        pos++;
        value *= parsePower();
      } else if (op === "//") {
        pos++;
        // Both sides are non-negative, so truncation equals floor.
        value /= parsePower();
      } else {
        return value;
      }
    }
  };

  let result = parseTerm();
  while (pos < operators.length) {
    const op = operators[pos];
    pos++;
    const term = parseTerm();
    result = op === "+" ? result + term : result - term;
  }
  return result;
}
