defmodule Solution do
  @doc """
  Returns a tuple `{a, b}`, where `a` is the largest of the negative integers
  and `b` is the smallest of the positive integers in `list`.

  If there are no negative or no positive integers, the corresponding element
  is `nil`.

  ## Examples

      iex> Solution.largest_smallest_integers([2, 4, 1, 3, 5, 7])
      {nil, 1}

      iex> Solution.largest_smallest_integers([])
      {nil, nil}

      iex> Solution.largest_smallest_integers([0])
      {nil, nil}

  """
  @spec largest_smallest_integers([integer()]) :: {integer() | nil, integer() | nil}
  def largest_smallest_integers(list) do
    raise "not implemented"
  end
end
