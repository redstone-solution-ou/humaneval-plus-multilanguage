defmodule Solution do
  @doc """
  Performs a binary XOR on two strings.

  The inputs `a` and `b` are strings that consist only of the characters
  `"1"` and `"0"`. The result is also returned as a string.

  ## Examples

      iex> Solution.string_xor("010", "110")
      "100"

  """
  @spec string_xor(String.t(), String.t()) :: String.t()
  def string_xor(a, b) do
    [String.codepoints(a), String.codepoints(b)]
    |> Enum.zip_with(fn [x, y] -> xor_char(x, y) end)
    |> Enum.join()
  end

  defp xor_char(same, same), do: "0"
  defp xor_char(_, _), do: "1"
end
