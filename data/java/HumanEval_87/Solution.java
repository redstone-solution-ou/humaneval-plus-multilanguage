import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * A position in the data: the index of the row and the index of the column,
     * both starting with 0.
     */
    public record Coordinate(long row, long column) {}

    /**
     * Finds every occurrence of an integer in two-dimensional data.
     *
     * <p>The data is given as an array of rows, which is similar to a matrix.
     * However, unlike in a matrix, each row may contain a different number of
     * columns (and a row may be empty).
     *
     * <p>Given {@code lst} and an integer {@code x}, find the integers equal to
     * {@code x} in the data, and return the list of their coordinates
     * (row, column), starting with 0. The coordinates are sorted by row in
     * ascending order, and the coordinates of the same row are sorted by column
     * in descending order.
     *
     * <p>Examples:
     * <pre>{@code
     * getRow(new long[][] {
     *     {1, 2, 3, 4, 5, 6},
     *     {1, 2, 3, 4, 1, 6},
     *     {1, 2, 3, 4, 5, 1}
     * }, 1)
     *     // returns [(0, 0), (1, 4), (1, 0), (2, 5), (2, 0)]
     * getRow(new long[][] {}, 1)
     *     // returns []
     * getRow(new long[][] {{}, {1}, {1, 2, 3}}, 3)
     *     // returns [(2, 2)]
     * }</pre>
     * where {@code (r, c)} stands for {@code new Coordinate(r, c)}.
     *
     * @param lst the rows of the data
     * @param x the integer to find
     * @return the sorted list of the coordinates of {@code x}, empty if there are none
     */
    public static List<Coordinate> getRow(long[][] lst, long x) {
        List<Coordinate> coordinates = new ArrayList<>();
        for (int row = 0; row < lst.length; row++) {
            for (int column = lst[row].length - 1; column >= 0; column--) {
                if (lst[row][column] == x) {
                    coordinates.add(new Coordinate(row, column));
                }
            }
        }
        return coordinates;
    }
}
