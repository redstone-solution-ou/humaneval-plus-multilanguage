#!/usr/bin/env bash

# It is the last week of the semester and the teacher has to give the grades
# to students. The teacher has been making her own algorithm for grading.
# The only problem is, she has lost the code she used for grading.
# She has given you a list of GPAs for some students and you have to write
# a function that can output a list of letter grades using the following table:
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
# Usage: numerical_letter_grade [GPA...]
#
# Each argument is one GPA, an integer or a decimal number, compared as a
# double. Writes the letter grades to stdout, one per line, in the order of the
# arguments. Writes nothing when there are no arguments.
#
# Example:
#   $ numerical_letter_grade 4.0 3 1.7 2 3.5
#   A+
#   B
#   C-
#   C
#   A-
numerical_letter_grade() {
  gawk -- '
    function letter(gpa) {
      if (gpa == 4.0) return "A+"
      if (gpa > 3.7) return "A"
      if (gpa > 3.3) return "A-"
      if (gpa > 3.0) return "B+"
      if (gpa > 2.7) return "B"
      if (gpa > 2.3) return "B-"
      if (gpa > 2.0) return "C+"
      if (gpa > 1.7) return "C"
      if (gpa > 1.3) return "C-"
      if (gpa > 1.0) return "D+"
      if (gpa > 0.7) return "D"
      if (gpa > 0.0) return "D-"
      return "E"
    }
    BEGIN {
      for (i = 1; i < ARGC; i++) print letter(ARGV[i] + 0)
    }
  ' "$@"
}
