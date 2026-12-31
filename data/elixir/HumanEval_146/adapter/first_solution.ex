defmodule Solution do
  @moduledoc false

  @doc """
  Returns the number of elements of `nums` that are greater than 10 and whose
  first and last digits are both odd (1, 3, 5, 7, 9).

  ## Examples

      iex> Solution.special_filter([15, -73, 14, -15])
      1

      iex> Solution.special_filter([33, -2, -3, 45, 21, 109])
      2

  """
  @spec special_filter([integer()]) :: non_neg_integer()
  def special_filter(nums) do
    Enum.count(nums, &special?/1)
  end

  defp special?(n) when n > 10 do
    rem(n, 2) == 1 and rem(first_digit(n), 2) == 1
  end

  defp special?(_n), do: false

  defp first_digit(n) when n < 10, do: n
  defp first_digit(n), do: n |> div(10) |> first_digit()
end
