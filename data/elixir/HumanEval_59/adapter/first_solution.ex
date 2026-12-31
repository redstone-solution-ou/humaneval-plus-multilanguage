defmodule Solution do
  @doc """
  Returns the largest prime factor of `n`.

  Assumes that `n > 1` and that `n` is not a prime.

  ## Examples

      iex> Solution.largest_prime_factor(13195)
      29

      iex> Solution.largest_prime_factor(2048)
      2

  """
  @spec largest_prime_factor(pos_integer()) :: pos_integer()
  def largest_prime_factor(n) do
    divide_out(n, 2)
  end

  # Every factor smaller than `factor` is already divided out of `n`,
  # so `n` is prime as soon as `factor * factor > n`.
  defp divide_out(n, factor) when factor * factor > n, do: n
  defp divide_out(n, factor) when rem(n, factor) == 0, do: divide_out(div(n, factor), factor)
  defp divide_out(n, factor), do: divide_out(n, factor + 1)
end
