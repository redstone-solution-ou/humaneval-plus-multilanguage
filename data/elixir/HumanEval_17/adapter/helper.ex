defp check(c, music_string, expected) do
  got = Solution.parse_music(music_string)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
end
