  defp check(c, arr, k, expected) do
    got = Solution.add_elements(arr, k)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
