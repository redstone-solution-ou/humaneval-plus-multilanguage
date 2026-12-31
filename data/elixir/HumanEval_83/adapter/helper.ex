defp check(c, n, expected) do
  got = Solution.starts_one_ends(n)

  if got !== expected do
    flunk("case #{c}: got #{inspect(got)}, expected #{inspect(expected)}")
  end
end
