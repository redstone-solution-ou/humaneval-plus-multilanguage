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
    // Compare strings as bytes (never as numeric strings), and booleans as 0 and 1.
    $compare = static function (int|float|string|bool $a, int|float|string|bool $b): int {
        if (is_string($a) && is_string($b)) {
            return strcmp($a, $b);
        }
        $a = is_bool($a) ? (int) $a : $a;
        $b = is_bool($b) ? (int) $b : $b;
        return $a <=> $b;
    };

    // The sort is stable, so the first of several equal elements stays first.
    usort($l, $compare);

    $result = [];
    foreach ($l as $value) {
        if ($result === [] || $compare($result[count($result) - 1], $value) !== 0) {
            $result[] = $value;
        }
    }
    return $result;
}
