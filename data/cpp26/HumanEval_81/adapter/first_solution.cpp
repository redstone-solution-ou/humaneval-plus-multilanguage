#include <array>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

static std::string letter_for(double gpa) {
    static constexpr std::array<std::pair<double, const char*>, 11> table{{
        {3.7, "A"},
        {3.3, "A-"},
        {3.0, "B+"},
        {2.7, "B"},
        {2.3, "B-"},
        {2.0, "C+"},
        {1.7, "C"},
        {1.3, "C-"},
        {1.0, "D+"},
        {0.7, "D"},
        {0.0, "D-"},
    }};
    if (gpa == 4.0) {
        return "A+";
    }
    for (const auto& [bound, letter] : table) {
        if (gpa > bound) {
            return letter;
        }
    }
    return "E";
}

/// It is the last week of the semester and the teacher has to give the grades
/// to students. The teacher has been making her own algorithm for grading.
/// The only problem is, she has lost the code she used for grading.
/// She has given you a list of GPAs for some students and you have to write
/// a function that can output a list of letter grades using the following table:
///
///          GPA       |    Letter grade
///           4.0                A+
///         > 3.7                A
///         > 3.3                A-
///         > 3.0                B+
///         > 2.7                B
///         > 2.3                B-
///         > 2.0                C+
///         > 1.7                C
///         > 1.3                C-
///         > 1.0                D+
///         > 0.7                D
///         > 0.0                D-
///           0.0                E
///
/// Example:
///   numerical_letter_grade({4.0, 3, 1.7, 2, 3.5})
///     returns {"A+", "B", "C-", "C", "A-"}
std::vector<std::string> numerical_letter_grade(const std::vector<double>& grades) {
    std::vector<std::string> letters;
    letters.reserve(grades.size());
    for (double gpa : grades) {
        letters.push_back(letter_for(gpa));
    }
    return letters;
}
