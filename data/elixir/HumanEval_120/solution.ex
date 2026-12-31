defmodule Solution do
  @doc """
  Given a list `arr` of integers and a non-negative integer `k`, returns a list
  of length `k` with the `k` largest numbers of `arr`, sorted in ascending order.

  ## Examples

      iex> Solution.maximum([-3, -4, 5], 3)
      [-4, -3, 5]

      iex> Solution.maximum([4, -4, 4], 2)
      [4, 4]

      iex> Solution.maximum([-3, 2, 1, 2, -1, -2, 1], 1)
      [2]

  ## Notes

    1. The length of the list is in the range `1..1000`.
    2. The elements of the list are in the range `-1000..1000`.
    3. `0 <= k <= length(arr)`
  """
  @spec maximum([integer()], non_neg_integer()) :: [integer()]
  def maximum(arr, k) do
    arr
    |> Enum.sort()
    |> Enum.take(-k)
  end
end
