<?php

declare(strict_types=1);

/**
 * Checks whether a string is a valid file name.
 *
 * Returns 'Yes' if the file's name is valid, and 'No' otherwise.
 *
 * A file's name is considered to be valid if and only if all the following
 * conditions are met:
 * - There are not more than three digits ('0'-'9') in the file's name.
 * - The file's name contains exactly one dot '.'.
 * - The substring before the dot is not empty, and it starts with a letter
 *   from the Latin alphabet ('a'-'z' and 'A'-'Z').
 * - The substring after the dot is one of these: 'txt', 'exe', 'dll'.
 *
 * The string is encoded in UTF-8 and may contain non-ASCII text. A character
 * is a Unicode code point, not a byte.
 *
 * Examples:
 *
 *     file_name_check('example.txt');  // => 'Yes'
 *     file_name_check('1example.dll'); // => 'No' (the name should start with a Latin alphabet letter)
 *
 * @param string $fileName the file's name, in UTF-8
 *
 * @return string 'Yes' or 'No'
 */
function file_name_check(string $fileName): string
{
    // Every character that matters here is ASCII, and an ASCII byte never
    // occurs inside a multi-byte UTF-8 sequence, so byte matching is safe.
    $parts = explode('.', $fileName);
    if (count($parts) !== 2) {
        return 'No';
    }

    [$name, $extension] = $parts;
    if (!in_array($extension, ['txt', 'exe', 'dll'], true)) {
        return 'No';
    }

    if (preg_match('/\A[a-zA-Z]/', $name) !== 1) {
        return 'No';
    }

    return preg_match_all('/[0-9]/', $fileName) <= 3 ? 'Yes' : 'No';
}
