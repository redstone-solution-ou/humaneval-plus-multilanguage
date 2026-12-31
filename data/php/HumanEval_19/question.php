<?php

/**
 * Sorts a space-delimited string of number words from smallest to largest.
 *
 * The valid words are 'zero', 'one', 'two', 'three', 'four', 'five', 'six',
 * 'seven', 'eight' and 'nine'.
 *
 * Example:
 *
 *     sort_numbers('three one five'); // 'one three five'
 *
 * @param string $numbers The number words, separated by single spaces.
 *
 * @return string The same words, sorted by numeric value and separated by single spaces.
 */
function sort_numbers(string $numbers): string
{
    throw new \LogicException("not implemented");
}
