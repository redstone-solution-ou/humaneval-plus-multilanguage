defmodule Solution do
  @doc """
  Given a non-empty list of integers `arr` and an integer `k`, returns
  the sum of the elements with at most two digits from the first `k`
  elements of `arr`.

  The minus sign of a negative number does not count as a digit.

  ## Examples

      iex> Solution.add_elements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4)
      24

  The result is the sum of 21 + 3.

  ## Constraints

    1. `1 <= length(arr) <= 100`
    2. `1 <= k <= length(arr)`
  """
  @spec add_elements([integer()], pos_integer()) :: integer()
  def add_elements(arr, k) do
    arr
    |> Enum.take(k)
    |> Enum.filter(&two_digits_at_most?/1)
    |> Enum.sum()
  end

  defp two_digits_at_most?(n), do: abs(n) < 100
end
