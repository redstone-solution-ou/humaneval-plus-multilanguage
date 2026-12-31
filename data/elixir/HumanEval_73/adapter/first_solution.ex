defmodule Solution do
  @doc """
  Given a list `arr` of integers, returns the minimum number of elements that
  need to be changed to make the list palindromic. A palindromic list is a list
  that reads the same backwards and forwards. In one change, you can change one
  element to any other element.

  ## Examples

      iex> Solution.smallest_change([1, 2, 3, 5, 4, 7, 9, 6])
      4

      iex> Solution.smallest_change([1, 2, 3, 4, 3, 2, 2])
      1

      iex> Solution.smallest_change([1, 2, 3, 2, 1])
      0

  """
  @spec smallest_change([integer()]) :: non_neg_integer()
  def smallest_change(arr) do
    arr
    |> Enum.zip(Enum.reverse(arr))
    |> Enum.take(div(length(arr), 2))
    |> Enum.count(fn {a, b} -> a != b end)
  end
end
