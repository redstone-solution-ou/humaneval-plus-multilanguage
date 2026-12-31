<?php

/**
 * Finds the minimum path of length $k in a grid.
 *
 * Given a grid with N rows and N columns (N >= 2) and a positive integer $k,
 * each cell of the grid contains a value. Every integer in the range
 * [1, N * N] inclusive appears exactly once on the cells of the grid.
 *
 * You have to find the minimum path of length $k in the grid. You can start
 * from any cell, and in each step you can move to any of the neighbor cells,
 * in other words, you can go to cells which share an edge with your current
 * cell.
 * Please note that a path of length $k means visiting exactly $k cells (not
 * necessarily distinct).
 * You CANNOT go off the grid.
 *
 * A path A (of length $k) is considered less than a path B (of length $k) if,
 * after making the ordered lists of the values on the cells that A and B go
 * through (let's call them $a and $b), $a is lexicographically less than $b.
 * In other words, there exists an index $i (0 <= $i < $k) such that
 * $a[$i] < $b[$i], and for any $j (0 <= $j < $i) we have $a[$j] === $b[$j].
 *
 * It is guaranteed that the answer is unique.
 * Return an ordered list of the values on the cells that the minimum path
 * goes through.
 *
 * Examples:
 *
 *     min_path([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3); // [1, 2, 1]
 *     min_path([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1); // [1]
 *
 * @param list<list<int>> $grid the N x N grid of values
 * @param int $k the number of cells to visit
 * @return list<int> the values on the cells of the minimum path, in order
 */
function min_path(array $grid, int $k): array
{
    // The minimum path starts at 1, and alternates between 1 and its
    // smallest neighbor.
    $smallest = PHP_INT_MAX;
    foreach ($grid as $r => $row) {
        foreach ($row as $c => $value) {
            if ($value !== 1) {
                continue;
            }
            foreach ([[-1, 0], [1, 0], [0, -1], [0, 1]] as [$dr, $dc]) {
                $smallest = min($smallest, $grid[$r + $dr][$c + $dc] ?? PHP_INT_MAX);
            }
        }
    }

    $path = [];
    for ($i = 0; $i < $k; $i++) {
        $path[] = $i % 2 === 0 ? 1 : $smallest;
    }

    return $path;
}
