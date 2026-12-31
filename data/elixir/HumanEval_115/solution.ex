defmodule Solution do
  @doc """
  You are given a rectangular grid of wells. Each row represents a single well,
  and each 1 in a row represents a single unit of water.

  Each well has a corresponding bucket that can be used to extract water from it,
  and all buckets have the same capacity.

  Your task is to use the buckets to empty the wells.
  Return the number of times you need to lower the buckets.

  ## Examples

      iex> Solution.max_fill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1)
      6

      iex> Solution.max_fill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2)
      5

      iex> Solution.max_fill([[0, 0, 0], [0, 0, 0]], 5)
      0

  ## Constraints

    * all wells have the same length
    * the number of wells is between 1 and 100
    * the length of each well is between 1 and 100
    * each element of `grid` is `0` or `1`
    * `1 <= capacity <= 10`
  """
  @spec max_fill([[0 | 1]], pos_integer()) :: non_neg_integer()
  def max_fill(grid, capacity) do
    Enum.sum_by(grid, fn well -> div(Enum.sum(well) + capacity - 1, capacity) end)
  end
end
