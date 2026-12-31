<?php

declare(strict_types=1);

/**
 * Tells whether all the parentheses of $s are balanced.
 */
function is_balanced(string $s): bool
{
    $depth = 0;
    $length = strlen($s);
    for ($i = 0; $i < $length; $i++) {
        $depth += $s[$i] === '(' ? 1 : -1;
        if ($depth < 0) {
            return false;
        }
    }

    return $depth === 0;
}

/**
 * You are given an array of two strings, both of which consist of open
 * parentheses '(' or close parentheses ')' only.
 * Your job is to check if it is possible to concatenate the two strings in
 * some order, so that the resulting string is good.
 * A string S is considered to be good if and only if all parentheses in S
 * are balanced. For example: the string '(())()' is good, while the string
 * '())' is not.
 * Return 'Yes' if there is a way to make a good string, and 'No' otherwise.
 *
 * Examples:
 *
 *     match_parens(['()(', ')']) === 'Yes'
 *     match_parens([')', ')']) === 'No'
 *
 * @param list<string> $lst The two strings of parentheses.
 *
 * @return string 'Yes' or 'No'.
 */
function match_parens(array $lst): string
{
    $isGood = is_balanced(implode('', $lst))
        || is_balanced(implode('', array_reverse($lst)));

    return $isGood ? 'Yes' : 'No';
}
