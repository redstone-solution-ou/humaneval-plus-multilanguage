#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// Given two vectors, `operators` and `operands`, where the first one holds
/// basic algebra operations and the second one holds integers, build the
/// algebraic expression and return its value.
///
/// The basic algebra operations:
///   Addition       ( "+" )
///   Subtraction    ( "-" )
///   Multiplication ( "*" )
///   Floor division ( "//" )
///   Exponentiation ( "**" )
///
/// The usual precedence applies: "**" binds tightest and is right-associative,
/// then "*" and "//", then "+" and "-", which are all left-associative.
///
/// Example:
///   operators = {"+", "*", "-"}
///   operands  = {2, 3, 4, 5}
///   result    = 2 + 3 * 4 - 5
///   => do_algebra(operators, operands) == 9
///
/// Notes:
///   - The size of `operators` is equal to the size of `operands` minus one.
///   - `operands` holds non-negative integers.
///   - `operators` has at least one element, and `operands` has at least two.
///   - The final result fits in std::int64_t, but intermediate values may not.
std::int64_t do_algebra(const std::vector<std::string>& operators,
                        const std::vector<std::int64_t>& operands) {
    throw std::logic_error("not implemented");
}
