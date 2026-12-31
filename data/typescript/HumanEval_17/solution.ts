/**
 * Parses a string of musical notes in a special ASCII format and returns an
 * array with the number of beats that each note lasts.
 *
 * Here is the legend:
 * - `"o"`: whole note, lasts four beats
 * - `"o|"`: half note, lasts two beats
 * - `".|"`: quarter note, lasts one beat
 *
 * The notes are separated by spaces. An empty string has no notes.
 *
 * @param musicString - The notes, separated by spaces.
 * @returns The number of beats of each note, in order.
 *
 * @example
 * ```ts
 * parseMusic("o o| .| o| o| .| .| .| .| o o");
 * // => [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
 * ```
 */
export function parseMusic(musicString: string): number[] {
  const notes: string[] = musicString.match(/o\||\.\||o/g) ?? [];
  return notes.map(beatsOf);
}

function beatsOf(note: string): number {
  switch (note) {
    case "o":
      return 4;
    case "o|":
      return 2;
    case ".|":
      return 1;
    default:
      throw new Error(`unknown note: ${note}`);
  }
}
