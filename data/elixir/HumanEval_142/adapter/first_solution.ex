defmodule Solution do
  @doc """
  Transforms the entries of a list of integers by their (zero-based) index and
  returns the sum of all the resulting entries.

  An entry is squared if its index is a multiple of 3, and cubed if its index is
  a multiple of 4 and not a multiple of 3. Entries whose index is not a multiple
  of 3 or 4 are left unchanged.

  ## Examples

      iex> Solution.sum_squares([1, 2, 3])
      6

      iex> Solution.sum_squares([])
      0

      iex> Solution.sum_squares([-1, -5, 2, -1, -5])
      -126

  """
  @spec sum_squares([integer()]) :: integer()
  def sum_squares(numbers) do
    numbers
    |> Enum.with_index()
    |> Enum.reduce(0, fn {number, index}, sum -> sum + transform(number, index) end)
  end

  defp transform(number, index) when rem(index, 3) == 0, do: number * number
  defp transform(number, index) when rem(index, 4) == 0, do: number * number * number
  defp transform(number, _index), do: number
end
