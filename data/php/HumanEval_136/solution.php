<?php

declare(strict_types=1);

/**
 * Returns a pair [$a, $b], where $a is the largest of the negative integers
 * and $b is the smallest of the positive integers in a list.
 *
 * If the list has no negative integers, $a is null. If it has no positive
 * integers, $b is null.
 *
 * Examples:
 *
 *     largest_smallest_integers([2, 4, 1, 3, 5, 7]) === [null, 1]
 *     largest_smallest_integers([]) === [null, null]
 *     largest_smallest_integers([0]) === [null, null]
 *
 * @param list<int> $numbers
 *
 * @return array{0: ?int, 1: ?int}
 */
function largest_smallest_integers(array $numbers): array
{
    $largestNegative = null;
    $smallestPositive = null;

    foreach ($numbers as $number) {
        if ($number < 0) {
            if ($largestNegative === null || $number > $largestNegative) {
                $largestNegative = $number;
            }
        } elseif ($number > 0) {
            if ($smallestPositive === null || $number < $smallestPositive) {
                $smallestPositive = $number;
            }
        }
    }

    return [$largestNegative, $smallestPositive];
}
