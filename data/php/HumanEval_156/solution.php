<?php

declare(strict_types=1);

/**
 * Given a positive integer, returns its Roman numeral equivalent
 * as a lowercase string.
 *
 * Restrictions: 1 <= $number <= 1000
 *
 * Examples:
 *
 *     int_to_mini_roman(19) === "xix"
 *     int_to_mini_roman(152) === "clii"
 *     int_to_mini_roman(426) === "cdxxvi"
 */
function int_to_mini_roman(int $number): string
{
    $numerals = [
        "m" => 1000,
        "cm" => 900,
        "d" => 500,
        "cd" => 400,
        "c" => 100,
        "xc" => 90,
        "l" => 50,
        "xl" => 40,
        "x" => 10,
        "ix" => 9,
        "v" => 5,
        "iv" => 4,
        "i" => 1,
    ];

    $roman = "";
    foreach ($numerals as $symbol => $value) {
        $roman .= str_repeat($symbol, intdiv($number, $value));
        $number %= $value;
    }

    return $roman;
}
