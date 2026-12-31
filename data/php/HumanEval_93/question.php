<?php

/**
 * Encodes a message by swapping the case of all its letters, and then
 * replacing every vowel with the letter that appears 2 places after that
 * vowel in the English alphabet.
 *
 * You may assume that the message contains only letters (and spaces between
 * the words, which stay unchanged).
 *
 * Examples:
 *
 *     encode('test');              // 'TGST'
 *     encode('This is a message'); // 'tHKS KS C MGSSCGG'
 *
 * @param string $message the message to encode, in UTF-8
 *
 * @return string the encoded message
 */
function encode(string $message): string
{
    throw new \LogicException("not implemented");
}
