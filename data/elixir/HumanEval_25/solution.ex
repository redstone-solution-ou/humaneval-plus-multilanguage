defmodule Solution do
  @doc """
  Returns the list of prime factors of the given integer, ordered from smallest to largest.

  Each factor is listed as many times as it appears in the factorization.
  The input number is equal to the product of all the factors.

  ## Examples

      iex> Solution.factorize(8)
      [2, 2, 2]

      iex> Solution.factorize(25)
      [5, 5]

      iex> Solution.factorize(70)
      [2, 5, 7]

  """
  @spec factorize(pos_integer()) :: [pos_integer()]
  def factorize(n) do
    do_factorize(n, 2, [])
  end

  defp do_factorize(1, _divisor, acc), do: Enum.reverse(acc)

  defp do_factorize(n, divisor, acc) when divisor * divisor > n do
    Enum.reverse([n | acc])
  end

  defp do_factorize(n, divisor, acc) when rem(n, divisor) == 0 do
    do_factorize(div(n, divisor), divisor, [divisor | acc])
  end

  defp do_factorize(n, 2, acc), do: do_factorize(n, 3, acc)
  defp do_factorize(n, divisor, acc), do: do_factorize(n, divisor + 2, acc)
end
