defmodule Solution do
  @doc """
  Given a list of numbers, returns the sum of the squares of the odd integers
  in the list. Numbers that are negative or that are not integers are ignored.

  A float is never an integer here, even when its fractional part is zero
  (for example, `3.0` is ignored).

  If the list is empty, returns `0`.

  ## Examples

      iex> Solution.double_the_difference([1, 3, 2, 0])
      10

      iex> Solution.double_the_difference([-1, -2, 0])
      0

      iex> Solution.double_the_difference([9, -2])
      81

      iex> Solution.double_the_difference([0])
      0

  """
  @spec double_the_difference([number()]) :: non_neg_integer()
  def double_the_difference(numbers) do
    numbers
    |> Enum.filter(&positive_odd?/1)
    |> Enum.map(&(&1 * &1))
    |> Enum.sum()
  end

  defp positive_odd?(n) when is_integer(n) and n > 0, do: rem(n, 2) == 1
  defp positive_odd?(_), do: false
end
