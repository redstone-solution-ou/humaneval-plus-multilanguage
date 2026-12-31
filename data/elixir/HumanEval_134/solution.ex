defmodule Solution do
  @doc """
  Returns `true` if the last character of the given string is an alphabetical
  character (`a-z` or `A-Z`) and is not a part of a word, and `false` otherwise.

  Note: a "word" is a group of characters separated by space.

  ## Examples

      iex> Solution.last_char_is_a_letter?("apple pie")
      false

      iex> Solution.last_char_is_a_letter?("apple pi e")
      true

      iex> Solution.last_char_is_a_letter?("apple pi e ")
      false

      iex> Solution.last_char_is_a_letter?("")
      false

  """
  @spec last_char_is_a_letter?(String.t()) :: boolean()
  def last_char_is_a_letter?(txt) do
    txt
    |> String.split(" ")
    |> List.last()
    |> single_letter?()
  end

  defp single_letter?(<<c>>) when c in ?a..?z or c in ?A..?Z, do: true
  defp single_letter?(_), do: false
end
