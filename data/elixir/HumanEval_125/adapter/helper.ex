  defp check(c, txt, expected) do
    got = Solution.split_words(txt)

    assert got === expected,
           "case #{c}: got #{inspect(got, limit: :infinity, printable_limit: :infinity)}, " <>
             "expected #{inspect(expected, limit: :infinity, printable_limit: :infinity)}"
  end
