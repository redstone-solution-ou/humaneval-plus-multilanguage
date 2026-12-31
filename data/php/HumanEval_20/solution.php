<?php

declare(strict_types=1);

/**
 * From a supplied list of numbers (of length at least two), select and return the two
 * that are the closest to each other, in order (smaller number, larger number).
 *
 * Examples:
 *
 *     find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]); // [2.0, 2.2]
 *     find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]); // [2.0, 2.0]
 *
 * @param list<float> $numbers
 * @return array{float, float}
 */
function find_closest_elements(array $numbers): array
{
    sort($numbers);

    $closest = [$numbers[0], $numbers[1]];
    $minDistance = $numbers[1] - $numbers[0];

    for ($i = 2, $n = count($numbers); $i < $n; $i++) {
        $distance = $numbers[$i] - $numbers[$i - 1];
        if ($distance < $minDistance) {
            $minDistance = $distance;
            $closest = [$numbers[$i - 1], $numbers[$i]];
        }
    }

    return $closest;
}
