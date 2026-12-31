const BEATS = new Map([
  ["o", 4],
  ["o|", 2],
  [".|", 1],
]);

/**
 * Parses a string of musical notes in a special ASCII format and returns
 * an array with the number of beats that each note lasts.
 *
 * The notes in the string are separated by spaces. Here is the legend:
 * - `'o'`: whole note, lasts four beats
 * - `'o|'`: half note, lasts two beats
 * - `'.|'`: quarter note, lasts one beat
 *
 * An empty string has no notes, so the result is an empty array.
 *
 * @example
 * parseMusic('o o| .| o| o| .| .| .| .| o o');
 * // => [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
 *
 * @param {string} musicString - the notes, separated by spaces
 * @returns {number[]} the number of beats of each note, in order
 */
export function parseMusic(musicString) {
  return musicString
    .split(/\s+/)
    .filter((note) => note !== "")
    .map((note) => BEATS.get(note));
}
