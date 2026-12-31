<?php

declare(strict_types=1);

/**
 * Returns true if the elements of the list are monotonically increasing or
 * decreasing (equal neighbours are allowed).
 *
 * Examples:
 *
 *     monotonic([1, 2, 4, 20]);  // true
 *     monotonic([1, 20, 4, 10]); // false
 *     monotonic([4, 1, 0, -10]); // true
 *
 * @param list<int|float> $numbers
 */
function monotonic(array $numbers): bool
{
    $increasing = true;
    $decreasing = true;

    for ($i = 1, $n = count($numbers); $i < $n; $i++) {
        if ($numbers[$i] < $numbers[$i - 1]) {
            $increasing = false;
        } elseif ($numbers[$i] > $numbers[$i - 1]) {
            $decreasing = false;
        }
    }

    return $increasing || $decreasing;
}
