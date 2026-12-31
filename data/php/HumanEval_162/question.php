<?php

declare(strict_types=1);

/**
 * Returns the MD5 hash of the string $text, as a string of 32 lowercase
 * hexadecimal digits. The hash is computed on the UTF-8 bytes of the string.
 *
 * If $text is an empty string, returns null.
 *
 * Examples:
 *
 *     string_to_md5("Hello world") === "3e25960a79dbc69b674cd4ec67a72c62"
 *     string_to_md5("") === null
 *
 * @param string $text the text to hash, in UTF-8
 * @return string|null the MD5 hash, or null if $text is empty
 */
function string_to_md5(string $text): ?string
{
    throw new \LogicException("not implemented");
}
