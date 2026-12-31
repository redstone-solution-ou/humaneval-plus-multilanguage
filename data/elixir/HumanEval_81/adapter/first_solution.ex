defmodule Solution do
  @doc """
  It is the last week of the semester and the teacher has to give the grades
  to students. The teacher has been making her own algorithm for grading.
  The only problem is, she has lost the code she used for grading.
  She has given you a list of GPAs for some students and you have to write
  a function that returns a list of letter grades using the following table:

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

  The GPAs can be floats or integers.

  ## Examples

      iex> Solution.numerical_letter_grade([4.0, 3, 1.7, 2, 3.5])
      ["A+", "B", "C-", "C", "A-"]

  """
  @spec numerical_letter_grade([number()]) :: [String.t()]
  def numerical_letter_grade(grades) do
    Enum.map(grades, &letter_grade/1)
  end

  defp letter_grade(gpa) do
    cond do
      gpa == 4.0 -> "A+"
      gpa > 3.7 -> "A"
      gpa > 3.3 -> "A-"
      gpa > 3.0 -> "B+"
      gpa > 2.7 -> "B"
      gpa > 2.3 -> "B-"
      gpa > 2.0 -> "C+"
      gpa > 1.7 -> "C"
      gpa > 1.3 -> "C-"
      gpa > 1.0 -> "D+"
      gpa > 0.7 -> "D"
      gpa > 0.0 -> "D-"
      true -> "E"
    end
  end
end
