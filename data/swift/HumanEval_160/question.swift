/// Builds an algebraic expression from a list of operators and a list of operands,
/// and returns the value of this expression.
///
/// The operator `operators[i]` stands between `operands[i]` and `operands[i + 1]`.
///
/// The basic algebra operations:
/// - Addition (`+`)
/// - Subtraction (`-`)
/// - Multiplication (`*`)
/// - Floor division (`//`)
/// - Exponentiation (`**`)
///
/// The usual precedence applies: `**` binds tightest and is right-associative, then come
/// `*` and `//`, then `+` and `-`, which are all left-associative.
///
/// Example:
/// ```swift
/// doAlgebra(operators: ["+", "*", "-"], operands: [2, 3, 4, 5])
/// // 2 + 3 * 4 - 5 => 9
/// ```
///
/// - Note: The number of operators is equal to the number of operands minus one.
///   `operands` holds non-negative integers. There is at least one operator, and there are
///   at least two operands. The final result fits in an `Int`, but intermediate values
///   may be larger than `Int.max`, and the result must still be exact.
func doAlgebra(operators: [String], operands: [Int]) -> Int {
    fatalError("not implemented")
}
