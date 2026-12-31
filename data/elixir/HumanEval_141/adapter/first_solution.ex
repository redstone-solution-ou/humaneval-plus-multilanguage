defmodule Solution do
  @doc """
  Takes a string representing a file's name, and returns `"Yes"` if the
  file's name is valid, and `"No"` otherwise.

  A file's name is considered to be valid if and only if all the following
  conditions are met:

    * There should not be more than three digits (`0`-`9`) in the file's name.
    * The file's name contains exactly one dot `.`
    * The substring before the dot should not be empty, and it starts with a
      letter from the Latin alphabet (`a`-`z` and `A`-`Z`).
    * The substring after the dot should be one of these:
      `["txt", "exe", "dll"]`

  The file's name may contain non-ASCII text. A character is a Unicode code
  point, not a byte or a grapheme cluster.

  ## Examples

      iex> Solution.file_name_check("example.txt")
      "Yes"

      iex> Solution.file_name_check("1example.dll") # the name should start with a Latin letter
      "No"

  """
  @spec file_name_check(String.t()) :: String.t()
  def file_name_check(file_name) do
    with [name, extension] <- String.split(file_name, "."),
         true <- extension in ["txt", "exe", "dll"],
         true <- starts_with_letter?(name),
         true <- count_digits(file_name) <= 3 do
      "Yes"
    else
      _ -> "No"
    end
  end

  defp starts_with_letter?(<<c::utf8, _rest::binary>>) when c in ?a..?z or c in ?A..?Z, do: true
  defp starts_with_letter?(_name), do: false

  defp count_digits(text) do
    text
    |> String.codepoints()
    |> Enum.count(fn <<c, _rest::binary>> -> c in ?0..?9 end)
  end
end
