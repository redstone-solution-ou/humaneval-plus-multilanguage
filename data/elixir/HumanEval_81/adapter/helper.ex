  defp check(c, grades, expected) do
    got = Solution.numerical_letter_grade(grades)

    assert got == expected,
           "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
  end
