<?php

declare(strict_types=1);

/**
 * The input to this function is a string that contains multiple groups of nested
 * parentheses, separated by spaces.
 * For each group, return the deepest level of nesting of its parentheses.
 * E.g. (()()) has a maximum of two levels of nesting, while ((())) has three.
 *
 * Example:
 *
 *     parse_nested_parens('(()()) ((())) () ((())()())'); // [2, 3, 1, 3]
 *
 * @param string $parenString the groups of parentheses, separated by spaces
 *
 * @return list<int> the maximum nesting depth of each group, in order
 */
function parse_nested_parens(string $parenString): array
{
    throw new \LogicException("not implemented");
}
