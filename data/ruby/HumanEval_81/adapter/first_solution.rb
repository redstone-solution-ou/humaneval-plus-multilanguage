# frozen_string_literal: true

# It is the last week of the semester and the teacher has to give the grades
# to students. The teacher has been making her own algorithm for grading.
# The only problem is, she has lost the code she used for grading.
# She has given you an array of GPAs for some students and you have to write
# a method that returns an array of letter grades using the following table:
#
#          GPA       |    Letter grade
#           4.0                A+
#         > 3.7                A
#         > 3.3                A-
#         > 3.0                B+
#         > 2.7                B
#         > 2.3                B-
#         > 2.0                C+
#         > 1.7                C
#         > 1.3                C-
#         > 1.0                D+
#         > 0.7                D
#         > 0.0                D-
#           0.0                E
#
# @param grades [Array<Float>] the GPAs of the students
# @return [Array<String>] the letter grade of each student, in the same order
#
# @example
#   numerical_letter_grade([4.0, 3.0, 1.7, 2.0, 3.5]) # => ["A+", "B", "C-", "C", "A-"]
def numerical_letter_grade(grades)
  grades.map do |gpa|
    if gpa == 4.0 then "A+"
    elsif gpa > 3.7 then "A"
    elsif gpa > 3.3 then "A-"
    elsif gpa > 3.0 then "B+"
    elsif gpa > 2.7 then "B"
    elsif gpa > 2.3 then "B-"
    elsif gpa > 2.0 then "C+"
    elsif gpa > 1.7 then "C"
    elsif gpa > 1.3 then "C-"
    elsif gpa > 1.0 then "D+"
    elsif gpa > 0.7 then "D"
    elsif gpa > 0.0 then "D-"
    else "E"
    end
  end
end
