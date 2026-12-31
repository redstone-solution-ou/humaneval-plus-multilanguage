import java.util.*;

public class Solution {

    /**
     * Parses a string that represents musical notes in a special ASCII format, and returns
     * the list of the number of beats that each note lasts, in order.
     *
     * <p>Here is a legend:
     * <ul>
     *   <li>{@code "o"} - whole note, lasts four beats</li>
     *   <li>{@code "o|"} - half note, lasts two beats</li>
     *   <li>{@code ".|"} - quarter note, lasts one beat</li>
     * </ul>
     *
     * <p>The notes are separated by spaces. An empty string gives an empty list.
     *
     * <p>Example:
     * <pre>{@code
     * parseMusic("o o| .| o| o| .| .| .| .| o o")
     *     // returns [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
     * }</pre>
     *
     * @param musicString the notes, separated by spaces
     * @return the number of beats of each note
     */
    public static List<Long> parseMusic(String musicString) {
        List<Long> beats = new ArrayList<>();
        StringTokenizer notes = new StringTokenizer(musicString);
        while (notes.hasMoreTokens()) {
            beats.add(beatsOf(notes.nextToken()));
        }
        return beats;
    }

    private static long beatsOf(String note) {
        return switch (note) {
            case "o" -> 4L;
            case "o|" -> 2L;
            case ".|" -> 1L;
            default -> throw new IllegalArgumentException("unknown note: " + note);
        };
    }
}
