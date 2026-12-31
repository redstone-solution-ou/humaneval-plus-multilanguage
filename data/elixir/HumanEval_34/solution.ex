defmodule Solution do
  @doc """
  Returns the sorted unique elements of a list.

  Elements that compare equal with `==` are duplicates (so `1` and `1.0` are
  the same element), and the first one in the list is kept.

  ## Examples

      iex> Solution.unique([5, 3, 5, 2, 3, 3, 9, 0, 123])
      [0, 2, 3, 5, 9, 123]

  """
  @spec unique([number()] | [String.t()] | [boolean()]) ::
          [number()] | [String.t()] | [boolean()]
  def unique(list) do
    # Enum.sort/1 is stable, so equal elements keep their original order.
    list
    |> Enum.sort()
    |> drop_equal()
  end

  # Enum.dedup/1 compares with ===, which keeps both 1 and 1.0.
  defp drop_equal([x, y | rest]) when x == y, do: drop_equal([x | rest])
  defp drop_equal([x | rest]), do: [x | drop_equal(rest)]
  defp drop_equal([]), do: []
end
