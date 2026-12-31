defmodule Solution do
  @doc """
  Given a string that represents lowercase letters separated by spaces, returns
  a map of the letter with the most repetitions to its count.

  If several letters have the same highest count, returns all of them.

  Only the space character (`" "`) is a separator, and extra spaces are ignored.
  The string can have non-ASCII text: a character is a Unicode code point, not
  a byte or a grapheme.

  ## Examples

      iex> Solution.histogram("a b c")
      %{"a" => 1, "b" => 1, "c" => 1}

      iex> Solution.histogram("a b b a")
      %{"a" => 2, "b" => 2}

      iex> Solution.histogram("a b c a b")
      %{"a" => 2, "b" => 2}

      iex> Solution.histogram("b b b b a")
      %{"b" => 4}

      iex> Solution.histogram("")
      %{}

  """
  @spec histogram(String.t()) :: %{String.t() => pos_integer()}
  def histogram(letters) do
    counts =
      letters
      |> String.split(" ", trim: true)
      |> Enum.frequencies()

    highest = counts |> Map.values() |> Enum.max(fn -> 0 end)

    Map.filter(counts, fn {_letter, count} -> count == highest end)
  end
end
