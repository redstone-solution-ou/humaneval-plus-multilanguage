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
    $depths = [];
    foreach (explode(' ', $parenString) as $group) {
        if ($group === '') {
            continue;
        }
        $depths[] = max_nesting_depth($group);
    }

    return $depths;
}

/**
 * Returns the maximum nesting depth of one group of parentheses.
 */
function max_nesting_depth(string $group): int
{
    $depth = 0;
    $maxDepth = 0;
    $length = strlen($group);
    for ($i = 0; $i < $length; $i++) {
        if ($group[$i] === '(') {
            $depth++;
            $maxDepth = max($maxDepth, $depth);
        } elseif ($group[$i] === ')') {
            $depth--;
        }
    }

    return $maxDepth;
}
