defmodule Solution do
  @doc """
  Given a list of non-negative integers, returns a sorted copy of the list.

  The list is sorted in ascending order if the sum of its first and last
  elements is odd, and in descending order if that sum is even. An empty list
  gives an empty list.

  ## Examples

      iex> Solution.sort_array([])
      []

      iex> Solution.sort_array([5])
      [5]

      iex> Solution.sort_array([2, 4, 3, 0, 1, 5])
      [0, 1, 2, 3, 4, 5]

      iex> Solution.sort_array([2, 4, 3, 0, 1, 5, 6])
      [6, 5, 4, 3, 2, 1, 0]

  """
  @spec sort_array([non_neg_integer()]) :: [non_neg_integer()]
  def sort_array(array) do
    case array do
      [] -> []
      [first | _] -> Enum.sort(array, sort_order(first + List.last(array)))
    end
  end

  defp sort_order(sum) when rem(sum, 2) == 0, do: :desc
  defp sort_order(_sum), do: :asc
end
