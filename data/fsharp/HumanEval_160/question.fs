module Solution

/// <summary>
/// Builds an algebraic expression from a list of operators and a list of integers,
/// and returns the value of this expression.
/// </summary>
/// <remarks>
/// The basic algebra operations:
///
/// - Addition ( "+" )
/// - Subtraction ( "-" )
/// - Multiplication ( "*" )
/// - Floor division ( "//" )
/// - Exponentiation ( "**" )
///
/// The usual precedence applies: "**" binds tightest and is right-associative, then come
/// "*" and "//", then "+" and "-", which are all left-associative.
///
/// Notes:
///
/// - The length of <c>operators</c> is equal to the length of <c>operands</c> minus one.
/// - <c>operands</c> is a list of non-negative integers.
/// - <c>operators</c> has at least one operator, and <c>operands</c> has at least two operands.
/// </remarks>
/// <example>
/// <code>
/// // 2 + 3 * 4 - 5 = 9
/// doAlgebra [ "+"; "*"; "-" ] [ 2L; 3L; 4L; 5L ] // 9I
/// </code>
/// </example>
let doAlgebra (operators: string list) (operands: int64 list) : bigint =
    failwith "not implemented"
