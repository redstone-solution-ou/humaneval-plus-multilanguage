<?php

declare(strict_types=1);

/**
 * Encrypts a string by rotating the alphabet.
 *
 * The alphabet is rotated so that each letter shifts down by two
 * multiplied by two places (4 places), wrapping around from 'z' to 'a'.
 * Only the lowercase letters 'a' to 'z' are shifted; every other character
 * is left unchanged.
 *
 * Examples:
 *   encrypt("hi") returns "lm"
 *   encrypt("asdfghjkl") returns "ewhjklnop"
 *   encrypt("gf") returns "kj"
 *   encrypt("et") returns "ix"
 *
 * @param string $s the text to encrypt (UTF-8)
 * @return string the encrypted text
 */
function encrypt(string $s): string
{
    // Only ASCII bytes are replaced, so multi-byte UTF-8 characters stay intact.
    return strtr($s, 'abcdefghijklmnopqrstuvwxyz', 'efghijklmnopqrstuvwxyzabcd');
}
