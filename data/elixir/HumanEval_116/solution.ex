defmodule Solution do
  @moduledoc false

  @doc """
  Sorts a list of integers in ascending order by the number of ones in their
  binary representation.

  Integers with the same number of ones are sorted by their decimal value, in
  ascending order. For a negative integer, count the ones in the binary
  representation of its absolute value.

  ## Examples

      iex> Solution.sort_array([1, 5, 2, 3, 4])
      [1, 2, 4, 3, 5]

      iex> Solution.sort_array([-2, -3, -4, -5, -6])
      [-4, -2, -6, -5, -3]

      iex> Solution.sort_array([1, 0, 2, 3, 4])
      [0, 1, 2, 4, 3]

  """
  @spec sort_array([integer()]) :: [integer()]
  def sort_array(arr) do
    Enum.sort_by(arr, fn n -> {count_ones(n), n} end)
  end

  defp count_ones(n) do
    n
    |> abs()
    |> Integer.digits(2)
    |> Enum.sum()
  end
end
