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
    raise "not implemented"
  end
end
