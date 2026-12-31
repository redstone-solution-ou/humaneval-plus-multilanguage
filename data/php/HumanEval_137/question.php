<?php

declare(strict_types=1);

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
    throw new \LogicException("not implemented");
}
