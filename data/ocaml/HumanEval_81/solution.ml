let letter_of_gpa (gpa : float) : string =
  if gpa = 4.0 then "A+"
  else if gpa > 3.7 then "A"
  else if gpa > 3.3 then "A-"
  else if gpa > 3.0 then "B+"
  else if gpa > 2.7 then "B"
  else if gpa > 2.3 then "B-"
  else if gpa > 2.0 then "C+"
  else if gpa > 1.7 then "C"
  else if gpa > 1.3 then "C-"
  else if gpa > 1.0 then "D+"
  else if gpa > 0.7 then "D"
  else if gpa > 0.0 then "D-"
  else "E"

(** It is the last week of the semester and the teacher has to give the grades
    to students. The teacher has been making her own algorithm for grading.
    The only problem is, she has lost the code she used for grading.
    She has given you a list of GPAs for some students and you have to write
    a function that returns the list of letter grades, in the same order,
    using the following table (the first row that matches applies):

    {v
         GPA       |    Letter grade
          4.0                A+
        > 3.7                A
        > 3.3                A-
        > 3.0                B+
        > 2.7                B
        > 2.3                B-
        > 2.0                C+
        > 1.7                C
        > 1.3                C-
        > 1.0                D+
        > 0.7                D
        > 0.0                D-
          0.0                E
    v}

    Example:
    [numerical_letter_grade [4.0; 3.0; 1.7; 2.0; 3.5]] returns
    [["A+"; "B"; "C-"; "C"; "A-"]]. *)
let numerical_letter_grade (grades : float list) : string list =
  List.map letter_of_gpa grades
