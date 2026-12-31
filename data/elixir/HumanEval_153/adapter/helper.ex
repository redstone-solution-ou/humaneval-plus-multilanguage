  defp check(c, class_name, extensions, expected) do
    got = Solution.strongest_extension(class_name, extensions)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
