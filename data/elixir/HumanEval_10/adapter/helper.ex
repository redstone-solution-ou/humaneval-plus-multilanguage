defp check(c, string, expected) do
  got = Solution.make_palindrome(string)

  assert got == expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
