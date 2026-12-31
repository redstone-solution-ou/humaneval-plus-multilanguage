defmodule Solution do
  @doc """
  Sorts the given list of integers in ascending order according to the
  sum of their digits.

  Note: if there are several items with the same sum of their digits,
  order them based on their index in the original list.

  ## Examples

      iex> Solution.order_by_points([1, 11, -1, -11, -12])
      [-1, -11, 1, -12, 11]

      iex> Solution.order_by_points([])
      []

  """
  @spec order_by_points([integer()]) :: [integer()]
  def order_by_points(nums) do
    # Enum.sort_by/2 is stable, so ties keep their original order.
    Enum.sort_by(nums, &digit_sum/1)
  end

  # The leading digit of a negative number carries the minus sign.
  defp digit_sum(n) when n < 0 do
    [first | rest] = Integer.digits(-n)
    Enum.sum(rest) - first
  end

  defp digit_sum(n), do: n |> Integer.digits() |> Enum.sum()
end
