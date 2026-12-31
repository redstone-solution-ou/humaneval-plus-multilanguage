<?php

declare(strict_types=1);

/**
 * Returns true if the object $q will fly, and false otherwise.
 *
 * The object $q will fly if it is balanced (the list is a palindrome) and the
 * sum of its elements is less than or equal to the maximum possible weight $w.
 *
 * Examples:
 *
 *     will_it_fly([1, 2], 5); // false
 *     // 1+2 is less than the maximum possible weight, but it's unbalanced.
 *
 *     will_it_fly([3, 2, 3], 1); // false
 *     // It's balanced, but 3+2+3 is more than the maximum possible weight.
 *
 *     will_it_fly([3, 2, 3], 9); // true
 *     // 3+2+3 is less than the maximum possible weight, and it's balanced.
 *
 *     will_it_fly([3], 5); // true
 *     // 3 is less than the maximum possible weight, and it's balanced.
 *
 * @param list<int|float> $q the elements of the object
 * @param int $w the maximum possible weight
 */
function will_it_fly(array $q, int $w): bool
{
    if (array_sum($q) > $w) {
        return false;
    }

    // Loose comparison, so that an int equals a float of the same value.
    return $q == array_reverse($q);
}
