  defp check(c, letters, expected) do
    got = Solution.histogram(letters)

    assert got === expected,
           "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
  end
