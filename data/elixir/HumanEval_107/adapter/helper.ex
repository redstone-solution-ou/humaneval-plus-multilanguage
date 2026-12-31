defp check(c, n, expected) do
  got = Solution.even_odd_palindrome(n)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
