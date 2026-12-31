<?php

declare(strict_types=1);

/**
 * In this problem, you will implement a function that takes two lists of numbers,
 * and determines whether it is possible to perform an exchange of elements
 * between them to make $lst1 a list of only even numbers.
 * There is no limit on the number of exchanged elements between $lst1 and $lst2.
 * If it is possible to exchange elements between $lst1 and $lst2 to make
 * all the elements of $lst1 even, return "YES".
 * Otherwise, return "NO".
 *
 * For example:
 *
 *     exchange([1, 2, 3, 4], [1, 2, 3, 4]) // => "YES"
 *     exchange([1, 2, 3, 4], [1, 5, 3, 4]) // => "NO"
 *
 * It is assumed that the input lists will be non-empty.
 *
 * @param list<int> $lst1
 * @param list<int> $lst2
 * @return string "YES" or "NO"
 */
function exchange(array $lst1, array $lst2): string
{
    $odd = count(array_filter($lst1, fn(int $n): bool => $n % 2 !== 0));
    $even = count(array_filter($lst2, fn(int $n): bool => $n % 2 === 0));

    return $even >= $odd ? "YES" : "NO";
}
