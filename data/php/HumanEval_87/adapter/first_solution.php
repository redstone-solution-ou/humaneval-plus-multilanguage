<?php

declare(strict_types=1);

/**
 * You are given two-dimensional data as an array of rows. It is similar to a
 * matrix but, unlike in a matrix, each row may contain a different number of
 * columns.
 *
 * Given $rows and an integer $x, find all the occurrences of $x in the rows,
 * and return a list of coordinates [[$row1, $column1], [$row2, $column2], ...],
 * where each coordinate is a [row, column] pair, with indexes starting at 0.
 *
 * Sort the coordinates by row in ascending order. Within the same row, sort
 * them by column in descending order.
 *
 * Examples:
 *
 *     get_row([
 *         [1, 2, 3, 4, 5, 6],
 *         [1, 2, 3, 4, 1, 6],
 *         [1, 2, 3, 4, 5, 1],
 *     ], 1) === [[0, 0], [1, 4], [1, 0], [2, 5], [2, 0]]
 *     get_row([], 1) === []
 *     get_row([[], [1], [1, 2, 3]], 3) === [[2, 2]]
 *
 * @param list<list<int>> $rows
 * @param int $x
 * @return list<array{int, int}>
 */
function get_row(array $rows, int $x): array
{
    $coordinates = [];
    foreach ($rows as $i => $row) {
        for ($j = count($row) - 1; $j >= 0; $j--) {
            if ($row[$j] === $x) {
                $coordinates[] = [$i, $j];
            }
        }
    }

    return $coordinates;
}
