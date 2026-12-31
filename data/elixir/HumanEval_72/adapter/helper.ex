  defp check(c, q, w, expected) do
    got = Solution.will_it_fly?(q, w)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
