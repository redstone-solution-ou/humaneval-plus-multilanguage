<?php

declare(strict_types=1);

/**
 * Given a list of numbers (of at least two elements), applies a linear transform
 * to that list, such that the smallest number becomes 0 and the largest becomes 1.
 *
 * Example:
 *
 *     rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0]); // [0.0, 0.25, 0.5, 0.75, 1.0]
 *
 * @param list<float> $numbers
 * @return list<float>
 */
function rescale_to_unit(array $numbers): array
{
    $min = min($numbers);
    $max = max($numbers);
    $range = $max - $min;

    return array_map(
        static fn (float $x): float => ($x - $min) / $range,
        $numbers,
    );
}
