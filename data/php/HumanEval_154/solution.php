<?php

declare(strict_types=1);

/**
 * You are given 2 words. Return true if the second word or any of its
 * rotations is a substring of the first word, and false otherwise.
 *
 * Examples:
 *
 *     cycpattern_check("abcd", "abd");     // false
 *     cycpattern_check("hello", "ell");    // true
 *     cycpattern_check("whassup", "psus"); // false
 *     cycpattern_check("abab", "baa");     // true
 *     cycpattern_check("efef", "eeff");    // false
 *     cycpattern_check("himenss", "simen"); // true
 *
 * @param string $a The word to search in (UTF-8).
 * @param string $b The word whose rotations are searched for (UTF-8).
 */
function cycpattern_check(string $a, string $b): bool
{
    if ($b === "") {
        return true;
    }
    if (strlen($b) > strlen($a)) {
        return false;
    }

    $length = mb_strlen($b, "UTF-8");
    for ($i = 0; $i < $length; $i++) {
        $rotation = mb_substr($b, $i, null, "UTF-8") . mb_substr($b, 0, $i, "UTF-8");
        if (str_contains($a, $rotation)) {
            return true;
        }
    }

    return false;
}
