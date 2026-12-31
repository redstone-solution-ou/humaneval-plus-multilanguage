<?php

declare(strict_types=1);

/**
 * Parses a string of musical notes written in a special ASCII format, and
 * returns the list of the number of beats that each note lasts.
 *
 * Here is the legend:
 * - 'o'  - whole note, lasts four beats
 * - 'o|' - half note, lasts two beats
 * - '.|' - quarter note, lasts one beat
 *
 * The notes are separated by spaces. An empty string holds no notes.
 *
 * Example:
 *
 *     parse_music('o o| .| o| o| .| .| .| .| o o');
 *     // [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
 *
 * @param string $musicString the notes, separated by spaces
 *
 * @return list<int> the number of beats of each note, in order
 */
function parse_music(string $musicString): array
{
    throw new \LogicException("not implemented");
}
