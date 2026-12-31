defmodule Solution do
  @doc """
  Encodes `message` by swapping the case of all letters and replacing every
  vowel in the message with the letter that appears 2 places ahead of that
  vowel in the English alphabet.

  Assume only letters.

  ## Examples

      iex> Solution.encode("test")
      "TGST"

      iex> Solution.encode("This is a message")
      "tHKS KS C MGSSCGG"

  """
  @spec encode(String.t()) :: String.t()
  def encode(message) do
    swapped =
      message
      |> String.codepoints()
      |> Enum.map_join(&swap_case/1)

    for <<char::utf8 <- swapped>>, into: "" do
      <<shift_vowel(char)::utf8>>
    end
  end

  defp swap_case(letter) do
    case String.downcase(letter) do
      ^letter -> String.upcase(letter)
      lower -> lower
    end
  end

  defp shift_vowel(char) when char in ~c"aeiouAEIOU", do: char + 2
  defp shift_vowel(char), do: char
end
