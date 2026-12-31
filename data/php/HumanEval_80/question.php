<?php

declare(strict_types=1);

/**
 * Checks whether a string is happy.
 *
 * A string is happy if its length is at least 3 characters and every
 * 3 consecutive characters are distinct.
 *
 * The string is encoded in UTF-8.
 *
 * Examples:
 *
 *     is_happy("a");    // false
 *     is_happy("aa");   // false
 *     is_happy("abcd"); // true
 *     is_happy("aabb"); // false
 *     is_happy("adb");  // true
 *     is_happy("xyy");  // false
 *
 * @param string $s The string to check.
 *
 * @return bool True if the string is happy, false otherwise.
 */
function is_happy(string $s): bool
{
    throw new \LogicException("not implemented");
}
