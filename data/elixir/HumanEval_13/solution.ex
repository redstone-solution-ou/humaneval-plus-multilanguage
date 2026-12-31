defmodule Solution do
  @doc """
  Returns the greatest common divisor of two integers `a` and `b`.

  ## Examples

      iex> Solution.greatest_common_divisor(3, 5)
      1

      iex> Solution.greatest_common_divisor(25, 15)
      5

  """
  @spec greatest_common_divisor(integer(), integer()) :: integer()
  def greatest_common_divisor(a, b) do
    gcd(abs(a), abs(b))
  end

  defp gcd(a, 0), do: a
  defp gcd(a, b), do: gcd(b, rem(a, b))
end
