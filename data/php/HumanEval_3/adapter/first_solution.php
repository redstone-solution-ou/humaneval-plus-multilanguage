<?php

declare(strict_types=1);

/**
 * You're given a list of deposit and withdrawal operations on a bank account
 * that starts with a zero balance. Your task is to detect whether at any point
 * the balance of the account falls below zero, and at that point the function
 * should return true. Otherwise it should return false.
 *
 * Examples:
 *
 *     below_zero([1, 2, 3]);     // false
 *     below_zero([1, 2, -4, 5]); // true
 *
 * @param list<int> $operations
 * @return bool
 */
function below_zero(array $operations): bool
{
    $balance = 0;
    foreach ($operations as $operation) {
        $balance += $operation;
        if ($balance < 0) {
            return true;
        }
    }

    return false;
}
