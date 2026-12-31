<?php

declare(strict_types=1);

/**
 * Find how many times a given substring can be found in the original string.
 * Count overlapping cases.
 *
 * >>> how_many_times('', 'a')
 * 0
 * >>> how_many_times('aaa', 'a')
 * 3
 * >>> how_many_times('aaaa', 'aa')
 * 3
 */
function how_many_times(string $string, string $substring): int
{
    if ($substring === '') {
        // The empty string occurs at each character boundary.
        return mb_strlen($string, 'UTF-8') + 1;
    }

    // UTF-8 is self-synchronizing: a byte search only matches whole characters.
    $times = 0;
    $offset = 0;
    while (($position = strpos($string, $substring, $offset)) !== false) {
        $times++;
        $offset = $position + 1;
    }

    return $times;
}
