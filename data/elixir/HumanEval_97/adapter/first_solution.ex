defmodule Solution do
  @doc """
  Returns the product of the unit digits of the integers `a` and `b`.

  The unit digit of a negative integer is the unit digit of its absolute
  value. Assume the input is always valid.

  ## Examples

      iex> Solution.multiply(148, 412)
      16

      iex> Solution.multiply(19, 28)
      72

      iex> Solution.multiply(2020, 1851)
      0

      iex> Solution.multiply(14, -15)
      20

  """
  @spec multiply(integer(), integer()) :: non_neg_integer()
  def multiply(a, b) do
    unit_digit(a) * unit_digit(b)
  end

  defp unit_digit(n), do: n |> abs() |> rem(10)
end
