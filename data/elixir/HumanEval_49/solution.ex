defmodule Solution do
  @doc """
  Returns 2^n modulo `p` (be aware of numerics).

  ## Examples

      iex> Solution.modp(3, 5)
      3

      iex> Solution.modp(1101, 101)
      2

      iex> Solution.modp(0, 101)
      1

      iex> Solution.modp(3, 11)
      8

      iex> Solution.modp(100, 101)
      1

  """
  @spec modp(non_neg_integer(), pos_integer()) :: non_neg_integer()
  def modp(n, p) do
    pow_mod(rem(2, p), n, p, rem(1, p))
  end

  # Binary exponentiation: the accumulator and the base stay below p.
  defp pow_mod(_base, 0, _p, acc), do: acc

  defp pow_mod(base, exp, p, acc) do
    acc = if rem(exp, 2) == 1, do: rem(acc * base, p), else: acc
    pow_mod(rem(base * base, p), div(exp, 2), p, acc)
  end
end
