#include <stddef.h>
#include <stdlib.h>

static const char *letter_for_gpa(double gpa)
{
    static const struct {
        double above;
        const char *letter;
    } table[] = {
        {3.7, "A"},  {3.3, "A-"}, {3.0, "B+"}, {2.7, "B"},
        {2.3, "B-"}, {2.0, "C+"}, {1.7, "C"},  {1.3, "C-"},
        {1.0, "D+"}, {0.7, "D"},  {0.0, "D-"},
    };

    if (gpa == 4.0) {
        return "A+";
    }
    for (size_t i = 0; i < sizeof table / sizeof table[0]; i++) {
        if (gpa > table[i].above) {
            return table[i].letter;
        }
    }
    return "E";
}

/*
 * It is the last week of the semester and the teacher has to give the grades
 * to students. The teacher has been making her own algorithm for grading.
 * The only problem is, she has lost the code she used for grading.
 * She has given you an array of GPAs for some students and you have to write
 * a function that returns an array of letter grades using the following table:
 *
 *          GPA       |    Letter grade
 *           4.0                A+
 *         > 3.7                A
 *         > 3.3                A-
 *         > 3.0                B+
 *         > 2.7                B
 *         > 2.3                B-
 *         > 2.0                C+
 *         > 1.7                C
 *         > 1.3                C-
 *         > 1.0                D+
 *         > 0.7                D
 *         > 0.0                D-
 *           0.0                E
 *
 * grades points to grades_len GPAs. The result holds one letter grade for each
 * GPA, in the same order, and its length is stored in *result_len.
 *
 * The returned array is allocated with malloc and the caller frees it. Its
 * strings are string literals, which the caller must not free. The result may
 * be NULL when it is empty.
 *
 * Example:
 *   double grades[] = {4.0, 3, 1.7, 2, 3.5};
 *   size_t len;
 *   numerical_letter_grade(grades, 5, &len)
 *       ==> {"A+", "B", "C-", "C", "A-"}, len == 5
 */
const char **numerical_letter_grade(const double *grades, size_t grades_len, size_t *result_len)
{
    *result_len = 0;
    if (grades_len == 0) {
        return NULL;
    }

    const char **letters = malloc(grades_len * sizeof *letters);
    if (letters == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < grades_len; i++) {
        letters[i] = letter_for_gpa(grades[i]);
    }
    *result_len = grades_len;
    return letters;
}
