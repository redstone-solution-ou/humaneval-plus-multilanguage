<?php

declare(strict_types=1);

/**
 * Tells whether an integer is the cube of some integer.
 *
 * The integer may be negative, zero or positive. You may assume that the
 * input is always valid.
 *
 * Examples:
 *
 *     is_cube(1);   // true
 *     is_cube(2);   // false
 *     is_cube(-1);  // true
 *     is_cube(64);  // true
 *     is_cube(0);   // true
 *     is_cube(180); // false
 *
 * @param int $a The integer to check.
 *
 * @return bool true if $a is the cube of an integer, false otherwise.
 */
function is_cube(int $a): bool
{
    $root = (int) round(abs($a) ** (1 / 3));
    if ($a < 0) {
        $root = -$root;
    }

    // On overflow the product is a float, which is never identical to an int.
    return $root * $root * $root === $a;
}
