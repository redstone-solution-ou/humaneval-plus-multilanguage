defmodule Solution do
  @doc """
  Inserts the number `delimiter` between every two consecutive elements of the
  input list `numbers`.

  ## Examples

      iex> Solution.intersperse([], 4)
      []

      iex> Solution.intersperse([1, 2, 3], 4)
      [1, 4, 2, 4, 3]

  """
  @spec intersperse([integer()], integer()) :: [integer()]
  def intersperse(numbers, delimiter) do
    Enum.intersperse(numbers, delimiter)
  end
end
