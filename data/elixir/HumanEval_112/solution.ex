defmodule Solution do
  @doc """
  Deletes from the string `s` every character that is equal to any character
  in the string `c`, then checks whether the resulting string is a palindrome.

  A string is called a palindrome if it reads the same backward as forward.

  Returns a tuple `{result, palindrome?}` that contains the resulting string
  and `true` or `false` for the check.

  ## Examples

      iex> Solution.reverse_delete("abcde", "ae")
      {"bcd", false}

      iex> Solution.reverse_delete("abcdef", "b")
      {"acdef", false}

      iex> Solution.reverse_delete("abcdedcba", "ab")
      {"cdedc", true}

  """
  @spec reverse_delete(String.t(), String.t()) :: {String.t(), boolean()}
  def reverse_delete(s, c) do
    deleted = String.codepoints(c)
    kept = s |> String.codepoints() |> Enum.reject(&(&1 in deleted))

    {Enum.join(kept), kept == Enum.reverse(kept)}
  end
end
