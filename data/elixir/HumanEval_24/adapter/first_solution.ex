defmodule Solution do
  @doc """
  For a given number `n`, finds the largest number that divides `n` evenly and is smaller than `n`.

  ## Examples

      iex> Solution.largest_divisor(15)
      5

  """
  @spec largest_divisor(integer()) :: integer()
  def largest_divisor(n) do
    div(n, smallest_factor(n, 2))
  end

  # Smallest factor of n that is at least d, or n itself when n is prime.
  defp smallest_factor(n, d) when d * d > n, do: n
  defp smallest_factor(n, d) when rem(n, d) == 0, do: d
  defp smallest_factor(n, d), do: smallest_factor(n, d + 1)
end
