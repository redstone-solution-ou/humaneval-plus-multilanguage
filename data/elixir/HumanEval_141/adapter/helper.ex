defp check(c, file_name, expected) do
  got = Solution.file_name_check(file_name)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
