defmodule Solution do
  @doc """
  Returns `true` if the elements of `list` are monotonically increasing or decreasing.

  ## Examples

      iex> Solution.monotonic?([1, 2, 4, 20])
      true

      iex> Solution.monotonic?([1, 20, 4, 10])
      false

      iex> Solution.monotonic?([4, 1, 0, -10])
      true

  """
  @spec monotonic?([number()]) :: boolean()
  def monotonic?(list) do
    raise "not implemented"
  end
end
