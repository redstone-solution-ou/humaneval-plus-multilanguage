defmodule Solution do
  require Integer

  @doc """
  Given a non-empty list of integers, returns the sum of all of the odd
  elements that are in even positions (positions are counted from 0).

  ## Examples

      iex> Solution.solution([5, 8, 7, 1])
      12

      iex> Solution.solution([3, 3, 3, 3, 3])
      9

      iex> Solution.solution([30, 13, 24, 321])
      0

  """
  @spec solution([integer()]) :: integer()
  def solution(lst) do
    lst
    |> Enum.take_every(2)
    |> Enum.filter(&Integer.is_odd/1)
    |> Enum.sum()
  end
end
