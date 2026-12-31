<?php

declare(strict_types=1);

/**
 * Returns the sum of the character codes of the uppercase characters of a string.
 *
 * All other characters are ignored. The code of a character is its ASCII code,
 * or its Unicode code point for an uppercase character outside of ASCII.
 *
 * Examples:
 *     digit_sum("") => 0
 *     digit_sum("abAB") => 131
 *     digit_sum("abcCd") => 67
 *     digit_sum("helloE") => 69
 *     digit_sum("woArBld") => 131
 *     digit_sum("aAaaaXa") => 153
 *
 * @param string $s a UTF-8 string
 * @return int the sum of the codes of the uppercase characters, 0 if there are none
 */
function digit_sum(string $s): int
{
    throw new \LogicException("not implemented");
}
