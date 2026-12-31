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
    raise "not implemented"
  end
end
