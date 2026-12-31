defmodule Solution do
  @doc """
  Determines whether a list can be sorted by rotating it to the right.

  The list `arr` holds N integers in random order. Return `true` if it is
  possible to get a list sorted in non-decreasing order by performing the
  following operation on `arr` any number of times (including zero):

    * a right shift, which moves every element of the list by one position to
      the right. The last element of the list moves to the first position,
      i.e. index 0.

  Return `false` if it is not possible. If the given list is empty, return
  `true`.

  Note: the given list is guaranteed to have unique elements.

  ## Examples

      iex> Solution.move_one_ball([3, 4, 5, 1, 2])
      true

  Explanation: by performing 2 right shift operations, non-decreasing order can
  be achieved for the given list.

      iex> Solution.move_one_ball([3, 5, 4, 1, 2])
      false

  Explanation: it is not possible to get non-decreasing order for the given
  list by performing any number of right shift operations.
  """
  @spec move_one_ball([integer()]) :: boolean()
  def move_one_ball(arr) do
    # A list is a rotation of a sorted list exactly when, read as a circle,
    # it has at most one position where the next element is smaller.
    successors = Enum.drop(arr, 1) ++ Enum.take(arr, 1)

    descents =
      arr
      |> Enum.zip(successors)
      |> Enum.count(fn {current, next} -> current > next end)

    descents <= 1
  end
end
