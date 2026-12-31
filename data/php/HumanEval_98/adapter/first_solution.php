<?php

declare(strict_types=1);

/**
 * Given a string $s, count the number of uppercase vowels in even indices.
 *
 * Indices are 0-based and count the characters of the UTF-8 string, not its bytes.
 *
 * For example:
 * count_upper("aBCdEf") returns 1
 * count_upper("abcdefg") returns 0
 * count_upper("dBBE") returns 0
 *
 * @param string $s the string to examine, in UTF-8
 * @return int the number of uppercase vowels in even indices
 */
function count_upper(string $s): int
{
    $count = 0;
    foreach (mb_str_split($s, 1, "UTF-8") as $i => $char) {
        if ($i % 2 === 0 && in_array($char, ["A", "E", "I", "O", "U"], true)) {
            $count++;
        }
    }

    return $count;
}
