defmodule Solution do
  @doc """
  Returns the sum of the squares of the given list of numbers.

  Each element of the list is first rounded up to the nearest integer
  (its ceiling), and then squared.

  ## Examples

      iex> Solution.sum_squares([1, 2, 3])
      14

      iex> Solution.sum_squares([1, 4, 9])
      98

      iex> Solution.sum_squares([1, 3, 5, 7])
      84

      iex> Solution.sum_squares([1.4, 4.2, 0])
      29

      iex> Solution.sum_squares([-2.4, 1, 1])
      6

  """
  @spec sum_squares([number()]) :: integer()
  def sum_squares(numbers) do
    numbers
    |> Enum.map(fn number ->
      rounded = ceil(number)
      rounded * rounded
    end)
    |> Enum.sum()
  end
end
