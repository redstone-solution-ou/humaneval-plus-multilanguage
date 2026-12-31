<?php

declare(strict_types=1);

/**
 * Computes the area of a triangle from the lengths of its three sides.
 *
 * Returns the area rounded to 2 decimal places if the three sides form a
 * valid triangle, and -1.0 otherwise.
 *
 * Three sides form a valid triangle when the sum of any two sides is greater
 * than the third side.
 *
 * Examples:
 *
 *     triangle_area(3.0, 4.0, 5.0);  // 6.0
 *     triangle_area(1.0, 2.0, 10.0); // -1.0
 *
 * @param float $a The length of the first side.
 * @param float $b The length of the second side.
 * @param float $c The length of the third side.
 *
 * @return float The area rounded to 2 decimal places, or -1.0 if the triangle is not valid.
 */
function triangle_area(float $a, float $b, float $c): float
{
    if ($a + $b <= $c || $a + $c <= $b || $b + $c <= $a) {
        return -1.0;
    }

    // Heron's formula.
    $s = ($a + $b + $c) / 2;

    return round(sqrt($s * ($s - $a) * ($s - $b) * ($s - $c)), 2);
}
