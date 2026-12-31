<?php

declare(strict_types=1);

/**
 * Converts an integer, a float, or a numeric string (with "." or "," as the
 * decimal separator) to a float.
 */
function to_real(int|float|string $value): float
{
    return is_string($value)
        ? (float) str_replace(",", ".", $value)
        : (float) $value;
}

/**
 * Takes two values, each an integer, a float, or a string representing a real
 * number, and returns the larger one, unchanged and in its given type.
 * Returns null if the values are equal.
 *
 * Note: if a real number is represented as a string, the decimal separator
 * might be "." or ",".
 *
 * Examples:
 *
 *     compare_one(1, 2.5);     // 2.5
 *     compare_one(1, "2,3");   // "2,3"
 *     compare_one("5,1", "6"); // "6"
 *     compare_one("1", 1);     // null
 */
function compare_one(int|float|string $a, int|float|string $b): int|float|string|null
{
    $x = to_real($a);
    $y = to_real($b);

    if ($x === $y) {
        return null;
    }

    return $x > $y ? $a : $b;
}
