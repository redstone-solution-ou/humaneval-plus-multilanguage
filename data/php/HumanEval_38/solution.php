<?php

declare(strict_types=1);

/**
 * Returns the string encoded by cycling groups of three characters.
 *
 * The string is split into groups of three characters (UTF-8), and the first
 * character of each group moves to the end of the group. A last group of fewer
 * than three characters is left unchanged.
 */
function encode_cyclic(string $s): string
{
    $encoded = '';
    foreach (mb_str_split($s, 3, 'UTF-8') as $group) {
        $encoded .= mb_strlen($group, 'UTF-8') === 3
            ? mb_substr($group, 1, null, 'UTF-8') . mb_substr($group, 0, 1, 'UTF-8')
            : $group;
    }

    return $encoded;
}

/**
 * Takes as input a string encoded with the encode_cyclic() function.
 * Returns the decoded string.
 */
function decode_cyclic(string $s): string
{
    $decoded = '';
    foreach (mb_str_split($s, 3, 'UTF-8') as $group) {
        $decoded .= mb_strlen($group, 'UTF-8') === 3
            ? mb_substr($group, 2, 1, 'UTF-8') . mb_substr($group, 0, 2, 'UTF-8')
            : $group;
    }

    return $decoded;
}
