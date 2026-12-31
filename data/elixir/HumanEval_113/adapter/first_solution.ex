defmodule Solution do
  @doc """
  Given a list of strings, where each string consists of only digits, returns a list.

  Each element `i` of the output should be "the number of odd elements in the
  string i of the input." where all the i's should be replaced by the number
  of odd digits in the i'th string of the input.

  ## Examples

      iex> Solution.odd_count(["1234567"])
      ["the number of odd elements 4n the str4ng 4 of the 4nput."]

      iex> Solution.odd_count(["3", "11111111"])
      ["the number of odd elements 1n the str1ng 1 of the 1nput.",
       "the number of odd elements 8n the str8ng 8 of the 8nput."]

  """
  @spec odd_count([String.t()]) :: [String.t()]
  def odd_count(strings) do
    Enum.map(strings, fn string ->
      n = count_odd_digits(string)
      "the number of odd elements #{n}n the str#{n}ng #{n} of the #{n}nput."
    end)
  end

  defp count_odd_digits(string) do
    string
    |> String.codepoints()
    |> Enum.count(&(&1 in ["1", "3", "5", "7", "9"]))
  end
end
