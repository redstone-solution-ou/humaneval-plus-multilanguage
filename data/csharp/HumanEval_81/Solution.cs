public static class Solution
{
    /// <summary>
    /// It is the last week of the semester and the teacher has to give the grades
    /// to students. The teacher has been making her own algorithm for grading.
    /// The only problem is, she has lost the code she used for grading.
    /// She has given you a list of GPAs for some students and you have to write
    /// a method that returns a list of letter grades using the following table:
    /// <code>
    ///      GPA       |    Letter grade
    ///       4.0                A+
    ///     &gt; 3.7                A
    ///     &gt; 3.3                A-
    ///     &gt; 3.0                B+
    ///     &gt; 2.7                B
    ///     &gt; 2.3                B-
    ///     &gt; 2.0                C+
    ///     &gt; 1.7                C
    ///     &gt; 1.3                C-
    ///     &gt; 1.0                D+
    ///     &gt; 0.7                D
    ///     &gt; 0.0                D-
    ///       0.0                E
    /// </code>
    /// </summary>
    /// <param name="grades">The GPAs of the students.</param>
    /// <returns>The letter grade of each student, in the same order.</returns>
    /// <example>
    /// <code>
    /// NumericalLetterGrade([4.0, 3, 1.7, 2, 3.5]) // returns ["A+", "B", "C-", "C", "A-"]
    /// </code>
    /// </example>
    public static List<string> NumericalLetterGrade(List<double> grades)
    {
        return grades.Select(ToLetter).ToList();
    }

    private static string ToLetter(double gpa) => gpa switch
    {
        4.0 => "A+",
        > 3.7 => "A",
        > 3.3 => "A-",
        > 3.0 => "B+",
        > 2.7 => "B",
        > 2.3 => "B-",
        > 2.0 => "C+",
        > 1.7 => "C",
        > 1.3 => "C-",
        > 1.0 => "D+",
        > 0.7 => "D",
        > 0.0 => "D-",
        _ => "E",
    };
}
