#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// Builds an algebraic expression from a list of operators and a list of
/// operands, and returns the value of this expression.
///
/// The expression is
///     operands[0] operators[0] operands[1] operators[1] operands[2] ...
///
/// The basic algebra operations are:
///   - "+"  : addition
///   - "-"  : subtraction
///   - "*"  : multiplication
///   - "//" : floor division
///   - "**" : exponentiation
///
/// The usual precedence rules apply: "**" binds tightest and is
/// right-associative, then come "*" and "//" (left-associative), then
/// "+" and "-" (left-associative).
///
/// Example:
///     operators = {"+", "*", "-"}
///     operands = {2, 3, 4, 5}
///     result = 2 + 3 * 4 - 5
///     do_algebra(operators, operands) returns 9
///
/// Notes:
///   - The length of operators is equal to the length of operands minus one.
///   - operands holds non-negative integers.
///   - operators has at least one element, and operands has at least two.
///   - The expression never divides by zero.
///   - The final result fits in a std::int64_t, but intermediate values
///     (for example a large power that is then divided) may not fit.
std::int64_t do_algebra(const std::vector<std::string>& operators,
                        const std::vector<std::int64_t>& operands) {
    throw std::logic_error("not implemented");
}
