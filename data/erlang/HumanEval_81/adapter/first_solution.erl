-module(solution).
-export([numerical_letter_grade/1]).

-doc """
It is the last week of the semester and the teacher has to give the grades
to students. The teacher has been making her own algorithm for grading.
The only problem is, she has lost the code she used for grading.
She has given you a list of GPAs for some students and you have to write
a function that can output a list of letter grades using the following table:

```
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
```

A GPA is an integer or a float.

Example:

```
1> solution:numerical_letter_grade([4.0, 3, 1.7, 2, 3.5]).
["A+","B","C-","C","A-"]
```
""".
-spec numerical_letter_grade(Grades :: [number()]) -> [string()].
numerical_letter_grade(Grades) ->
    [letter(Gpa) || Gpa <- Grades].

-spec letter(number()) -> string().
letter(Gpa) when Gpa == 4.0 -> "A+";
letter(Gpa) when Gpa > 3.7 -> "A";
letter(Gpa) when Gpa > 3.3 -> "A-";
letter(Gpa) when Gpa > 3.0 -> "B+";
letter(Gpa) when Gpa > 2.7 -> "B";
letter(Gpa) when Gpa > 2.3 -> "B-";
letter(Gpa) when Gpa > 2.0 -> "C+";
letter(Gpa) when Gpa > 1.7 -> "C";
letter(Gpa) when Gpa > 1.3 -> "C-";
letter(Gpa) when Gpa > 1.0 -> "D+";
letter(Gpa) when Gpa > 0.7 -> "D";
letter(Gpa) when Gpa > 0.0 -> "D-";
letter(_Gpa) -> "E".
