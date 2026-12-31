<?php

/**
 * Returns the sorted unique elements of a list.
 *
 * The elements of a list are either all numbers, all strings or all booleans.
 * Numbers are ordered by value (an int and a float of the same value are
 * duplicates, and the first one is kept), strings are ordered byte by byte,
 * and false comes before true.
 *
 * The result is a list: its keys are 0, 1, 2, ...
 *
 * Example:
 *
 *     unique([5, 3, 5, 2, 3, 3, 9, 0, 123]); // [0, 2, 3, 5, 9, 123]
 *
 * @param list<int|float|string|bool> $l
 * @return list<int|float|string|bool>
 */
function unique(array $l): array
{
    throw new \LogicException("not implemented");
}
