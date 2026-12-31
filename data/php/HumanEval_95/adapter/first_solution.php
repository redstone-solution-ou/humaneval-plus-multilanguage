<?php

/**
 * Given an associative array, return true if all keys are strings in lower
 * case or all keys are strings in upper case, else return false.
 * The function should return false if the given array is empty.
 *
 * Characters without case (digits, underscores, spaces, ...) are ignored, but
 * each key must contain at least one letter that has a case.
 *
 * Examples:
 * check_dict_case(["a" => "apple", "b" => "banana"]) should return true.
 * check_dict_case(["a" => "apple", "A" => "banana", "B" => "banana"]) should return false.
 * check_dict_case(["a" => "apple", 8 => "banana"]) should return false.
 * check_dict_case(["Name" => "John", "Age" => "36", "City" => "Houston"]) should return false.
 * check_dict_case(["STATE" => "NC", "ZIP" => "12345"]) should return true.
 *
 * @param array<int|string, mixed> $dict
 */
function check_dict_case(array $dict): bool
{
    if ($dict === []) {
        return false;
    }

    $allLower = true;
    $allUpper = true;
    foreach (array_keys($dict) as $key) {
        if (!is_string($key)) {
            return false;
        }

        $hasLower = preg_match('/\p{Ll}/u', $key) === 1;
        $hasUpper = preg_match('/\p{Lu}/u', $key) === 1;
        $hasTitle = preg_match('/\p{Lt}/u', $key) === 1;

        $allLower = $allLower && $hasLower && !$hasUpper && !$hasTitle;
        $allUpper = $allUpper && $hasUpper && !$hasLower && !$hasTitle;
        if (!$allLower && !$allUpper) {
            return false;
        }
    }

    return true;
}
