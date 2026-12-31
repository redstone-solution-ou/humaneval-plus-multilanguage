defmodule Solution do
  @doc """
  Returns the value of `x` if `n` is a prime number, and the value of `y`
  otherwise.

  ## Examples

      iex> Solution.x_or_y(7, 34, 12)
      34

      iex> Solution.x_or_y(15, 8, 5)
      5

  """
  @spec x_or_y(integer(), integer(), integer()) :: integer()
  def x_or_y(n, x, y) do
    if prime?(n), do: x, else: y
  end

  defp prime?(n) when n < 2, do: false
  defp prime?(n), do: no_divisor_from?(n, 2)

  defp no_divisor_from?(n, d) when d * d > n, do: true
  defp no_divisor_from?(n, d) when rem(n, d) == 0, do: false
  defp no_divisor_from?(n, d), do: no_divisor_from?(n, d + 1)
end
