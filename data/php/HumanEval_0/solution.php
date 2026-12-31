<?php

declare(strict_types=1);

/**
 * Checks whether any two numbers in the given list are closer to each other
 * than the given threshold.
 *
 * Examples:
 *
 *     has_close_elements([1.0, 2.0, 3.0], 0.5); // false
 *     has_close_elements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3); // true
 *
 * @param list<float> $numbers
 */
function has_close_elements(array $numbers, float $threshold): bool
{
    $count = count($numbers);
    for ($i = 0; $i < $count; $i++) {
        for ($j = $i + 1; $j < $count; $j++) {
            if (abs($numbers[$i] - $numbers[$j]) < $threshold) {
                return true;
            }
        }
    }

    return false;
}
