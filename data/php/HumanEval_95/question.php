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
    throw new \LogicException("not implemented");
}
