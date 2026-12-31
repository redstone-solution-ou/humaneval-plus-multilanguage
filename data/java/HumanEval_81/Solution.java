import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * It is the last week of the semester and the teacher has to give the grades
     * to students. The teacher has been making her own algorithm for grading.
     * The only problem is, she has lost the code she used for grading.
     * She has given you a list of GPAs for some students and you have to write
     * a method that returns a list of letter grades using the following table:
     *
     * <pre>{@code
     *      GPA       |    Letter grade
     *       4.0                A+
     *     > 3.7                A
     *     > 3.3                A-
     *     > 3.0                B+
     *     > 2.7                B
     *     > 2.3                B-
     *     > 2.0                C+
     *     > 1.7                C
     *     > 1.3                C-
     *     > 1.0                D+
     *     > 0.7                D
     *     > 0.0                D-
     *       0.0                E
     * }</pre>
     *
     * <p>Example:
     * <pre>{@code
     * numericalLetterGrade(List.of(4.0, 3.0, 1.7, 2.0, 3.5))
     *     // returns ["A+", "B", "C-", "C", "A-"]
     * }</pre>
     *
     * @param grades the GPAs of the students
     * @return the letter grades, in the same order as the GPAs
     */
    public static List<String> numericalLetterGrade(List<Double> grades) {
        List<String> letters = new ArrayList<>(grades.size());
        for (double gpa : grades) {
            letters.add(letterFor(gpa));
        }
        return letters;
    }

    private static String letterFor(double gpa) {
        if (gpa == 4.0) return "A+";
        if (gpa > 3.7) return "A";
        if (gpa > 3.3) return "A-";
        if (gpa > 3.0) return "B+";
        if (gpa > 2.7) return "B";
        if (gpa > 2.3) return "B-";
        if (gpa > 2.0) return "C+";
        if (gpa > 1.7) return "C";
        if (gpa > 1.3) return "C-";
        if (gpa > 1.0) return "D+";
        if (gpa > 0.7) return "D";
        if (gpa > 0.0) return "D-";
        return "E";
    }
}
