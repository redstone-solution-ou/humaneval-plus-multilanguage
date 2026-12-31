<?php

declare(strict_types=1);

/**
 * Builds an algebraic expression from a list of operators and a list of
 * integers, and returns the value of this expression.
 *
 * The operator at index i stands between the operands at indexes i and i + 1.
 *
 * The basic algebra operations:
 * - Addition ( + )
 * - Subtraction ( - )
 * - Multiplication ( * )
 * - Floor division ( // )
 * - Exponentiation ( ** )
 *
 * The usual precedence applies: exponentiation comes first and is
 * right-associative, then multiplication and floor division from left to
 * right, then addition and subtraction from left to right.
 *
 * The result can be far larger than PHP_INT_MAX, so it is computed exactly and
 * returned as a decimal string, as the bcmath functions do (for example "37",
 * "0" or "-12", with no leading zeros and no decimal point).
 *
 * Example:
 *
 *     do_algebra(['+', '*', '-'], [2, 3, 4, 5]); // 2 + 3 * 4 - 5 => "9"
 *
 * Notes:
 * - The number of operators is equal to the number of operands minus one.
 * - The operands are non-negative integers.
 * - There is at least one operator, and there are at least two operands.
 *
 * @param list<string> $operators the operators: '+', '-', '*', '//' or '**'
 * @param list<int>    $operands  the non-negative operands
 *
 * @return string the exact integer result, as a decimal string
 */
function do_algebra(array $operators, array $operands): string
{
    throw new \LogicException("not implemented");
}
