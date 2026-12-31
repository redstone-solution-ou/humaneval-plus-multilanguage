defmodule Solution do
  @doc """
  Given a list of integers `nums`, finds the minimum sum of any non-empty
  contiguous sub-list of `nums`.

  ## Examples

      iex> Solution.min_sub_array_sum([2, 3, 4, 1, 2, 4])
      1

      iex> Solution.min_sub_array_sum([-1, -2, -3])
      -6

  """
  @spec min_sub_array_sum([integer()]) :: integer()
  def min_sub_array_sum(nums) do
    [first | rest] = nums

    {_current, best} =
      Enum.reduce(rest, {first, first}, fn num, {current, best} ->
        current = min(num, current + num)
        {current, min(best, current)}
      end)

    best
  end
end
