<?php

declare(strict_types=1);

/**
 * Given a list of positive integers $x, return a sorted list of all
 * elements that don't have any even digit.
 *
 * Note: The returned list should be sorted in increasing order.
 * Elements that occur several times in $x are kept as many times in the result.
 *
 * For example:
 * >>> unique_digits([15, 33, 1422, 1])
 * [1, 15, 33]
 * >>> unique_digits([152, 323, 1422, 10])
 * []
 *
 * @param list<int> $x
 * @return list<int>
 */
function unique_digits(array $x): array
{
    $result = array_filter(
        $x,
        static fn(int $n): bool => strpbrk((string) $n, "02468") === false
    );
    sort($result);

    return $result;
}
