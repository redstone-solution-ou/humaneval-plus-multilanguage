defmodule Solution do
  @doc """
  Returns the number of mango fruits in a basket.

  The basket contains apples, oranges and mangoes. The string `s` gives the
  number of apples and the number of oranges in the basket, and the integer `n`
  is the total number of fruits in the basket.

  ## Examples

      iex> Solution.fruit_distribution("5 apples and 6 oranges", 19)
      8

      iex> Solution.fruit_distribution("0 apples and 1 oranges", 3)
      2

      iex> Solution.fruit_distribution("2 apples and 3 oranges", 100)
      95

      iex> Solution.fruit_distribution("100 apples and 1 oranges", 120)
      19

  """
  @spec fruit_distribution(String.t(), integer()) :: integer()
  def fruit_distribution(s, n) do
    n - sum_of_numbers(s)
  end

  defp sum_of_numbers(s) do
    ~r/[0-9]+/
    |> Regex.scan(s)
    |> Enum.map(fn [digits] -> String.to_integer(digits) end)
    |> Enum.sum()
  end
end
