/// It is the last week of the semester and the teacher has to give the grades
/// to students. The teacher has been making her own algorithm for grading.
/// The only problem is, she has lost the code she used for grading.
/// She has given you a slice of GPAs for some students and you have to write
/// a function that returns a vector of letter grades using the following table:
///
/// ```text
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
/// ```
///
/// # Examples
///
/// ```
/// assert_eq!(
///     numerical_letter_grade(&[4.0, 3.0, 1.7, 2.0, 3.5]),
///     vec!["A+", "B", "C-", "C", "A-"]
/// );
/// ```
pub fn numerical_letter_grade(grades: &[f64]) -> Vec<&'static str> {
    grades.iter().map(|&gpa| letter_grade(gpa)).collect()
}

/// Lower bounds (exclusive) of the grades below "A+", from high to low.
const THRESHOLDS: [(f64, &str); 11] = [
    (3.7, "A"),
    (3.3, "A-"),
    (3.0, "B+"),
    (2.7, "B"),
    (2.3, "B-"),
    (2.0, "C+"),
    (1.7, "C"),
    (1.3, "C-"),
    (1.0, "D+"),
    (0.7, "D"),
    (0.0, "D-"),
];

fn letter_grade(gpa: f64) -> &'static str {
    if gpa == 4.0 {
        return "A+";
    }
    THRESHOLDS
        .iter()
        .find(|&&(bound, _)| gpa > bound)
        .map_or("E", |&(_, letter)| letter)
}
