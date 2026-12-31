defmodule Solution do
  @doc """
  Returns `true` if the given number is prime, and `false` otherwise.

  ## Examples

      iex> Solution.prime?(6)
      false

      iex> Solution.prime?(101)
      true

      iex> Solution.prime?(11)
      true

      iex> Solution.prime?(13441)
      true

      iex> Solution.prime?(61)
      true

      iex> Solution.prime?(4)
      false

      iex> Solution.prime?(1)
      false

  """
  @spec prime?(integer()) :: boolean()
  def prime?(n) do
    cond do
      n < 2 -> false
      n < 4 -> true
      rem(n, 2) == 0 -> false
      true -> no_odd_divisor?(n, 3)
    end
  end

  defp no_odd_divisor?(n, d) when d * d > n, do: true
  defp no_odd_divisor?(n, d) when rem(n, d) == 0, do: false
  defp no_odd_divisor?(n, d), do: no_odd_divisor?(n, d + 2)
end
