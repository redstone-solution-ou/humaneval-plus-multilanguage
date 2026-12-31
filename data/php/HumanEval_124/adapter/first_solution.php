<?php

declare(strict_types=1);

/**
 * Validates a given date string: returns true if the date is valid, and false otherwise.
 *
 * The date is valid if all of the following rules are satisfied:
 * 1. The date string is not empty.
 * 2. The number of days is not less than 1 or higher than 31 for months 1, 3, 5, 7, 8, 10, 12.
 *    The number of days is not less than 1 or higher than 30 for months 4, 6, 9, 11.
 *    The number of days is not less than 1 or higher than 29 for month 2.
 * 3. The month is not less than 1 or higher than 12.
 * 4. The date is in the format mm-dd-yyyy.
 *
 * Examples:
 *
 *     valid_date('03-11-2000') // true
 *     valid_date('15-01-2012') // false
 *     valid_date('04-0-2040')  // false
 *     valid_date('06-04-2020') // true
 *     valid_date('06/04/2020') // false
 *
 * @param string $date the date string to validate
 * @return bool whether the date is valid
 */
function valid_date(string $date): bool
{
    if (preg_match('/\A([0-9]{2})-([0-9]{2})-[0-9]{4}\z/', $date, $matches) !== 1) {
        return false;
    }

    $month = (int) $matches[1];
    $day = (int) $matches[2];

    $maxDay = match ($month) {
        1, 3, 5, 7, 8, 10, 12 => 31,
        4, 6, 9, 11 => 30,
        2 => 29,
        default => 0,
    };

    return $day >= 1 && $day <= $maxDay;
}
