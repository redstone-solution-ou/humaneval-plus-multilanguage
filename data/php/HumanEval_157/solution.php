<?php

declare(strict_types=1);

/**
 * Given the lengths of the three sides of a triangle, returns true if the three
 * sides form a right-angled triangle, false otherwise.
 *
 * A right-angled triangle is a triangle in which one angle is a right angle, or
 * 90 degrees. The sides can be given in any order, and the lengths are compared
 * exactly, without a tolerance.
 *
 * Examples:
 *
 *     right_angle_triangle(3, 4, 5) === true
 *     right_angle_triangle(1, 2, 3) === false
 *
 * @param float $a length of the first side
 * @param float $b length of the second side
 * @param float $c length of the third side
 *
 * @return bool whether the triangle is right-angled
 */
function right_angle_triangle(float $a, float $b, float $c): bool
{
    $a2 = $a * $a;
    $b2 = $b * $b;
    $c2 = $c * $c;

    return $a2 === $b2 + $c2
        || $b2 === $a2 + $c2
        || $c2 === $a2 + $b2;
}
