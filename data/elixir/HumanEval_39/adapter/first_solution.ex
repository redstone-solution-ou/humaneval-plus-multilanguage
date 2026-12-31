defmodule Solution do
  # Miller-Rabin with these bases is deterministic for every number below 3.3e24.
  @bases [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]

  @doc """
  Returns the `n`-th number that is both a Fibonacci number and a prime number.

  ## Examples

      iex> Solution.prime_fib(1)
      2
      iex> Solution.prime_fib(2)
      3
      iex> Solution.prime_fib(3)
      5
      iex> Solution.prime_fib(4)
      13
      iex> Solution.prime_fib(5)
      89

  """
  @spec prime_fib(pos_integer()) :: pos_integer()
  def prime_fib(n) do
    {1, 2}
    |> Stream.unfold(fn {a, b} -> {a, {b, a + b}} end)
    |> Stream.filter(&prime?/1)
    |> Enum.at(n - 1)
  end

  defp prime?(n) when n < 2, do: false
  defp prime?(n) when n in @bases, do: true

  defp prime?(n) do
    if Enum.any?(@bases, &(rem(n, &1) == 0)) do
      false
    else
      {d, s} = split_twos(n - 1, 0)
      Enum.all?(@bases, &probable_prime?(n, &1, d, s))
    end
  end

  # Writes a number as d * 2^s with d odd.
  defp split_twos(d, s) when rem(d, 2) == 0, do: split_twos(div(d, 2), s + 1)
  defp split_twos(d, s), do: {d, s}

  defp probable_prime?(n, base, d, s) do
    x = pow_mod(base, d, n, 1)
    x == 1 or reaches_minus_one?(x, n, s)
  end

  defp reaches_minus_one?(_x, _n, 0), do: false
  defp reaches_minus_one?(x, n, _s) when x == n - 1, do: true
  defp reaches_minus_one?(x, n, s), do: reaches_minus_one?(rem(x * x, n), n, s - 1)

  defp pow_mod(_base, 0, _m, acc), do: acc

  defp pow_mod(base, exp, m, acc) do
    acc = if rem(exp, 2) == 1, do: rem(acc * base, m), else: acc
    pow_mod(rem(base * base, m), div(exp, 2), m, acc)
  end
end
