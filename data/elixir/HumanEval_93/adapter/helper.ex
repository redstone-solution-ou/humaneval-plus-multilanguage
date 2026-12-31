  defp check(c, message, expected) do
    got = Solution.encode(message)

    assert got === expected,
           "case #{c}: got #{inspect(got, printable_limit: :infinity)}, expected #{inspect(expected, printable_limit: :infinity)}"
  end
