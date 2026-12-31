#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/*
 * Build an algebraic expression from an array of operators and an array of
 * integers, and return the value of this expression.
 *
 * The expression is
 *     operands[0] operators[0] operands[1] operators[1] operands[2] ...
 *
 * The basic algebra operations are these strings:
 *     "+"   addition
 *     "-"   subtraction
 *     "*"   multiplication
 *     "//"  floor division
 *     "**"  exponentiation
 *
 * The usual precedence applies: "**" binds tightest, then "*" and "//", then
 * "+" and "-". Operators of equal precedence group from left to right, except
 * "**", which groups from right to left (2 ** 3 ** 2 is 2 ** 9). 0 ** 0 is 1.
 *
 * Example:
 *     const char *operators[] = {"+", "*", "-"};
 *     int64_t operands[] = {2, 3, 4, 5};
 *     do_algebra(operators, operands, 4) returns 9   (2 + 3 * 4 - 5)
 *
 * Notes:
 *     operand_count is the length of operands, and it is at least 2.
 *     The length of operators is operand_count - 1.
 *     The operands are non-negative, and the expression never divides by zero.
 *     The final result fits in an int64_t, but intermediate values may be
 *     too large for any built-in integer type.
 */
int64_t do_algebra(const char *const *operators, const int64_t *operands, size_t operand_count)
{
    (void)operators;
    (void)operands;
    (void)operand_count;
    return 0;
}
