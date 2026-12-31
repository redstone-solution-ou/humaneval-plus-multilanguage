defmodule Solution do
  @doc """
  Returns `true` if the given number is the product of 3 prime numbers
  and `false` otherwise.

  Assume that `a` is less than 100.

  ## Examples

      iex> Solution.multiply_prime?(30)
      true

  since 30 = 2 * 3 * 5.
  """
  @spec multiply_prime?(integer()) :: boolean()
  def multiply_prime?(a) do
    a > 1 and count_prime_factors(a, 2) == 3
  end

  # Counts the prime factors of n with multiplicity, trying divisors from p up.
  defp count_prime_factors(1, _p), do: 0
  defp count_prime_factors(n, p) when p * p > n, do: 1

  defp count_prime_factors(n, p) when rem(n, p) == 0 do
    1 + count_prime_factors(div(n, p), p)
  end

  defp count_prime_factors(n, p), do: count_prime_factors(n, p + 1)
end
