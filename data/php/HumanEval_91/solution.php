<?php

declare(strict_types=1);

/**
 * You'll be given a string of words, and your task is to count the number
 * of boredoms. A boredom is a sentence that starts with the word "I".
 * Sentences are delimited by '.', '?' or '!'.
 *
 * For example:
 *
 *     is_bored("Hello world"); // 0
 *     is_bored("The sky is blue. The sun is shining. I love this weather"); // 1
 *
 * @param string $text the text to analyse, in UTF-8
 *
 * @return int the number of boredoms
 */
function is_bored(string $text): int
{
    // The white space around a sentence is not a part of it.
    $space = '[\s\x{1c}-\x{1f}\x{85}\x{a0}\x{1680}\x{2000}-\x{200a}\x{2028}\x{2029}\x{202f}\x{205f}\x{3000}]';
    $count = 0;
    foreach (preg_split('/[.?!]/u', $text) as $sentence) {
        $sentence = preg_replace('/^' . $space . '+|' . $space . '+$/u', '', $sentence);
        if (str_starts_with($sentence, 'I ')) {
            $count++;
        }
    }

    return $count;
}
