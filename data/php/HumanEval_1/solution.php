<?php

declare(strict_types=1);

/**
 * Separates a string of parenthesis groups into its top-level groups.
 *
 * The input contains multiple groups of nested parentheses. Each group is
 * balanced (every opening parenthesis is properly closed), and the groups are
 * not nested within each other. Returns each top-level group as a separate
 * string, in the order of the input. Spaces in the input are ignored.
 *
 * Example:
 *
 *     separate_paren_groups('( ) (( )) (( )( ))');
 *     // ['()', '(())', '(()())']
 *
 * @param string $parenString the groups of parentheses, possibly with spaces
 *
 * @return list<string> the top-level groups, without spaces
 */
function separate_paren_groups(string $parenString): array
{
    $groups = [];
    $current = '';
    $depth = 0;
    $length = strlen($parenString);

    for ($i = 0; $i < $length; $i++) {
        $char = $parenString[$i];

        if ($char === '(') {
            $depth++;
            $current .= $char;
        } elseif ($char === ')') {
            $depth--;
            $current .= $char;

            if ($depth === 0) {
                $groups[] = $current;
                $current = '';
            }
        }
    }

    return $groups;
}
