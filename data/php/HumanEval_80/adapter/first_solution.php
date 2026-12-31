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
    $chars = mb_str_split($s, 1, "UTF-8");
    $length = count($chars);

    if ($length < 3) {
        return false;
    }

    for ($i = 2; $i < $length; $i++) {
        if (
            $chars[$i] === $chars[$i - 1]
            || $chars[$i] === $chars[$i - 2]
            || $chars[$i - 1] === $chars[$i - 2]
        ) {
            return false;
        }
    }

    return true;
}
