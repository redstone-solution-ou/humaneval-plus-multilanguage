defmodule Solution do
  @doc """
  You are given two-dimensional data as a nested list, which is similar to a
  matrix. However, unlike in a matrix, each row may contain a different number
  of columns.

  Given `lst` and an integer `x`, find the integers equal to `x` in the list and
  return a list of tuples, `[{x1, y1}, {x2, y2}, ...]`, such that each tuple is a
  coordinate `{row, column}`, starting with 0.

  Sort the coordinates initially by rows in ascending order. Also, sort the
  coordinates of each row by columns in descending order.

  ## Examples

      iex> Solution.get_row([
      ...>   [1, 2, 3, 4, 5, 6],
      ...>   [1, 2, 3, 4, 1, 6],
      ...>   [1, 2, 3, 4, 5, 1]
      ...> ], 1)
      [{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}]

      iex> Solution.get_row([], 1)
      []

      iex> Solution.get_row([[], [1], [1, 2, 3]], 3)
      [{2, 2}]

  """
  @spec get_row([[integer()]], integer()) :: [{non_neg_integer(), non_neg_integer()}]
  def get_row(lst, x) do
    for {row, i} <- Enum.with_index(lst),
        {value, j} <- row |> Enum.with_index() |> Enum.reverse(),
        value == x do
      {i, j}
    end
  end
end
