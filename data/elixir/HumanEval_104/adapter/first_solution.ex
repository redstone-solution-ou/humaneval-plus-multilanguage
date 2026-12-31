defmodule Solution do
  @doc """
  Given a list of positive integers `x`, returns a sorted list of all
  elements that do not have any even digit.

  Note: the returned list should be sorted in increasing order.

  ## Examples

      iex> Solution.unique_digits([15, 33, 1422, 1])
      [1, 15, 33]

      iex> Solution.unique_digits([152, 323, 1422, 10])
      []

  """
  @spec unique_digits([pos_integer()]) :: [pos_integer()]
  def unique_digits(x) do
    x
    |> Enum.filter(&all_digits_odd?/1)
    |> Enum.sort()
  end

  defp all_digits_odd?(n) do
    n
    |> Integer.digits()
    |> Enum.all?(&(rem(&1, 2) == 1))
  end
end
