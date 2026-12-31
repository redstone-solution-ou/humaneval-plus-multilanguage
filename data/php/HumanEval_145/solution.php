<?php

declare(strict_types=1);

/**
 * Sum of the digits of $n, where the first digit of a negative number is negative.
 */
function signed_digit_sum(int $n): int
{
    $digits = array_map(intval(...), str_split(ltrim((string) $n, '-')));
    if ($n < 0) {
        $digits[0] = -$digits[0];
    }

    return array_sum($digits);
}

/**
 * Write a function which sorts the given list of integers
 * in ascending order according to the sum of their digits.
 * Note: if there are several items with similar sum of their digits,
 * order them based on their index in the original list.
 *
 * For example:
 * order_by_points([1, 11, -1, -11, -12]) === [-1, -11, 1, -12, 11]
 * order_by_points([]) === []
 *
 * @param list<int> $nums
 * @return list<int>
 */
function order_by_points(array $nums): array
{
    // usort is stable since PHP 8.0, so ties keep their original order.
    usort($nums, fn(int $a, int $b): int => signed_digit_sum($a) <=> signed_digit_sum($b));

    return $nums;
}
