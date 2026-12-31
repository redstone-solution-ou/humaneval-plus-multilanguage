<?php

declare(strict_types=1);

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
    throw new \LogicException("not implemented");
}
